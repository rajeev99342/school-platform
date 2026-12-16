# How the agents work together

The difference in one line: **implementing** is a relay race where each agent hands work to the next in a fixed order, and **reviewing** is an inspection where everyone checks at the same time and nobody changes code.

All agent definitions are in `.claude/agents/`, and the skills (commands) that drive them are in `.claude/skills/`. Full rules: `CLAUDE.md` and `docs/development/AGENT_WORKFLOW.md`.

## Who's who

| Agent file | Role (simple words) | Can edit? | Owns |
|---|---|---|---|
| *(main session)*: **Team Lead** | Project manager: plans, assigns, passes messages, writes docs | Docs only | `IMPLEMENTATION_STATUS.md`, the plan, ADRs, `OPEN_QUESTIONS.md`, `docs/reviews/*` |
| `architecture-reviewer.md` | Designer: "is this the right shape?" | No | — |
| `database-specialist.md` | Database builder | Yes | `backend/src/main/resources/db/migration/**`, `database/**` |
| `api-contract-auditor.md` | Contract keeper: the API "agreement" between server and app | Yes | `contracts/openapi/**`, plus the generated SDK via scripts |
| `quarkus-implementer.md` | Java backend builder | Yes | `backend/**` |
| `flutter-implementer.md` | App builder | Yes | `frontend/**` except the generated SDK |
| `security-reviewer.md` | Security guard | No | — |
| `build-diagnostics.md` | Mechanic: "does it compile and start?" | No | — |
| `independent-validator.md` | Final inspector who trusts nobody | No | — |

Only 4 agents can edit files, and each owns separate folders, so no two agents ever edit the same file. This is the **single-writer rule**.

## A. `/implement-feature M1` (skill: `.claude/skills/implement-feature/SKILL.md`)

M1 has 7 items (M1-01 … M1-07). The Team Lead does them **one item at a time** and stops for your review between items. The example below uses **M1-05 "GET /me + school switching"**:

```
 You: /implement-feature M1
            │
            ▼
┌──────────────────────────────────────────────────────────────────┐
│ TEAM LEAD (main session)                                         │
│ 0. PREREQUISITE GATE: is every earlier milestone (M0) fully      │
│    ticked AND tagged milestone-m0-complete? No → STOP & tell you │
│ 1. Picks the first unchecked item: M1-01                         │
│ 2. Reads PRD acceptance criteria, ADRs, OPEN_QUESTIONS           │
│ 3. Blocking policy question? (e.g. Q-ID-1 roles) → ASKS YOU      │
│ 4. Decides which layers this item touches → picks agents         │
└──────────────────────────────┬───────────────────────────────────┘
                               │
 ══════ PHASE 1: DESIGN (nobody edits code yet, run in parallel) ═══════
                               │
        ┌──────────────────────┼──────────────────────┐
        ▼                      ▼                      ▼
 architecture-reviewer.md  database-specialist.md  security-reviewer.md
 "module boundaries,       "which tables,          "tenant isolation,
  dependencies"             keys, migration plan"   who may see what"
        └──────────────────────┼──────────────────────┘
                               ▼
                 Team Lead merges the advice → writes an ADR if needed
                               │
 ══════ PHASE 2: BUILD (strict order: each step waits for the previous) ═══
                               │
                               ▼
 ① api-contract-auditor.md ── edits contracts/openapi/school-platform.yaml
                               │   (the API "agreement" comes FIRST)
                               ▼
 ② database-specialist.md ─── writes V1__identity_tenancy.sql (Flyway)
                               │──► build-diagnostics.md: "does the migration
                               │    apply on a fresh DB and as an upgrade?"
                               ▼
 ③ quarkus-implementer.md ─── entities, services, /api/v1/me resource, tests
                               │──► build-diagnostics.md: "compiles? starts?
                               │    mvnw test passes?"
                               ▼
 ④ api-contract-auditor.md ── runs scripts: sync-openapi.sh,
                               │   generate-api-client.sh → new Dart SDK
                               │──► build-diagnostics.md
                               ▼
 ⑤ flutter-implementer.md ─── repository uses the generated SDK, Riverpod
                               │   view model, school-switcher screen, tests
                               ▼
 ══════ PHASE 3: PROVE IT ═══════════════════════════════════════════
                               │
                               ▼
     Team Lead runs all tests + backend against real Docker MySQL
                               │
                               ▼
     build-diagnostics.md ── full pass (backend + app + contract + DB)
                               │
                               ▼
     independent-validator.md ── checks EVERY acceptance criterion itself
                               │
                ┌──────────────┴──────────────┐
             FAIL ✗                         PASS ✓
                │                             │
   back to the owning implementer             ▼
   (max 3 rounds, then ask you)    Team Lead: tick M1-05 in the plan,
                                   update IMPLEMENTATION_STATUS.md
                                              │
                                              ▼
                              STOP → you review → next item (M1-06)
```

**Messages when something breaks:** if build-diagnostics finds that `mvnw test` fails, it says "this is quarkus-implementer's file". The Team Lead passes that on, the implementer fixes it, and build-diagnostics checks again. Agents never fix each other's files.

## B. `/review-milestone M1` (skill: `.claude/skills/review-milestone/SKILL.md`)

A review is **read-only**: even the agents that can normally edit are told "look, don't touch". Only the report file is written.

```
 You: /review-milestone M1
            │
            ▼
┌──────────────────────────────────────────────────────────────────┐
│ TEAM LEAD                                                        │
│ 1. Lists M1-01…M1-07 and their acceptance criteria               │
│ 2. Finds Git checkpoints:                                        │
│      milestone-m0-complete ──► milestone-m1-complete ──► HEAD    │
│      └── what M1 delivered ──┘└─ changes since (regressions?) ┘  │
└──────────────────────────────┬───────────────────────────────────┘
                               │ everyone inspects AT THE SAME TIME
   ┌──────────┬──────────┬─────┴────┬──────────┬──────────┬──────────┐
   ▼          ▼          ▼          ▼          ▼          ▼          ▼
architecture database  api-       security-  quarkus-   flutter-   build-
-reviewer   -special-  contract-  reviewer   implement  implement  diagnostics
            ist        auditor               er         er
(design)    (review    (audit     (tenant    (REVIEW-   (REVIEW-   (actually
            only)      mode)      leaks,     ONLY)      ONLY)      runs it in
                                  IDOR)                            a scratch
                                                                   copy)
   └──────────┴──────────┴─────┬────┴──────────┴──────────┴──────────┘
                               │ each returns: "finding + file:line + proof"
                               ▼
        Team Lead runs tests at HEAD (and at the tag, in a throwaway copy)
                               │
                               ▼
   independent-validator.md ── re-checks every CRITICAL/HIGH/MEDIUM itself
                               │   → CONFIRMED  or  REJECTED (dropped)
                               ▼
   Team Lead writes ONE file:  docs/reviews/milestones/m1/<yyyy-MM-dd>/REVIEW.md
                               │
                               ▼
            STOP. No code changed. You decide what happens next.
```

## C. `/remediate-review M1` (skill: `.claude/skills/remediate-review/SKILL.md`)

This only runs if you ask for it. It turns the review into fixes:

```
 REVIEW.md ──► Team Lead sorts the findings
                 │
       ┌─────────┴───────────┐
       ▼                     ▼
  Risky / policy /      Small, safe fixes
  security / CRITICAL   (tests, docs, configs)
       │                     │
  ASKS YOU first        listed, then started
       └─────────┬───────────┘
                 ▼
   same owners as in A: database-specialist → api-contract-auditor
   → quarkus-implementer → flutter-implementer (each only in its own folders)
                 ▼
   build-diagnostics.md → independent-validator.md (FIXED-VERIFIED / FAIL)
                 ▼
   Team Lead writes  docs/reviews/milestones/m1/<yyyy-MM-dd>/REMEDIATION.md
```

## The three commands side by side

| | `/implement-feature` | `/review-milestone` | `/remediate-review` |
|---|---|---|---|
| Changes code? | Yes | **No** | Yes |
| Agent order | Strict chain (contract → DB → backend → SDK → app) | All in parallel | Same chain as implement |
| Asks you | Only for policy, privacy or breaking decisions | Never (just reports) | Before risky fixes |
| Output | Working feature + status update | `REVIEW.md` | Fixes + `REMEDIATION.md` |
| Final judge | `independent-validator.md` | `independent-validator.md` | `independent-validator.md` |

## Review report folders

Each review run gets its own dated folder:

```
docs/reviews/milestones/
└── m0/
    └── 2026-12-16/
        ├── REVIEW.md        ← written by /review-milestone (never edited later)
        └── REMEDIATION.md   ← written by /remediate-review
```

A second run on the same day goes in `<yyyy-MM-dd>-2`. Finding IDs (`M1-R-001`, …) carry forward from one review to the next.

## Where things are recorded

| What | Where |
|---|---|
| Milestones and their items (M0–M5) | `docs/development/IMPLEMENTATION_PLAN.md` (authoritative; the PRD roadmap numbers them differently, see Q-PLAN-1) |
| Item done or not done | Checkbox in `IMPLEMENTATION_PLAN.md` (`- [x]` / `- [ ]`). Only the Team Lead ticks it, after the validator passes. |
| Item evidence | Status table in `docs/development/IMPLEMENTATION_STATUS.md` |
| Milestone complete | All items ticked **and** Git tag `milestone-m<n>-complete` (created only by `/release-readiness`, after your approval) |

## Prerequisite gate

Before `/implement-feature M2` starts, the Team Lead checks M0 and M1. For each one, all items must be ticked, its tag must exist, and no blocker may be recorded. If any check fails, it stops and tells you what's missing. It continues only if you explicitly override in that conversation, and the override is recorded in `IMPLEMENTATION_STATUS.md`.

## ADR rules (`docs/architecture/decisions.md`)

- Only the Team Lead writes ADRs; the architecture-reviewer proposes the text.
- A new decision gets a new ADR with the next number.
- A PROPOSED ADR may be edited.
- An ACCEPTED ADR is never rewritten. A changed decision gets a new ADR marked "Supersedes ADR-0xx".

## A note on communication

Agents can only message each other directly when the "Agent Teams" feature is available. When it isn't, every arrow between two agents passes through the Team Lead, which says so in its reports.

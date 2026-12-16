# Archived M0-era Claude Code agent definitions

These files are verbatim copies of the milestone-specific agent and skill definitions that ran the M0/M0.1 remediation (2026-12-16). They are kept here as history only. Claude Code does **not** load them, because they are outside `.claude/agents/`.

| Archived file | Replaced by (permanent agent) |
|---|---|
| `m0-reviewer.md` | `.claude/agents/architecture-reviewer.md` |
| `architecture-advisor.md` | `.claude/agents/architecture-reviewer.md` (design-options mode) and `.claude/agents/database-specialist.md` (identity, schema and Flyway parts) |
| `m0-implementer.md` | `.claude/agents/quarkus-implementer.md`. Its schema, contract and generated-client duties moved to `database-specialist` and `api-contract-auditor` |
| `independent-validator.m0.md` | `.claude/agents/independent-validator.md` (generalized) |
| `m0-remediate.SKILL.original.md` | `.claude/skills/m0-remediate/SKILL.md` (still runnable; teammates remapped to the permanent agents) |

The M0 findings and their outcomes are in `docs/reviews/M0-FINDINGS-TRACKER.md`. Do not restore these files into `.claude/agents/`. See `docs/development/AGENT_WORKFLOW.md`.

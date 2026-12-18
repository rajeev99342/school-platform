# Flutter Project Structure — Role-aware Multi-platform Client

The initial release uses one Flutter app with role-aware route groups and shared domain features. Do not fork teacher, student, parent and admin clients into separate repositories until distribution, branding or release cadence requires it.

```text
school-platform/
└── frontend/
    ├── pubspec.yaml
    ├── analysis_options.yaml
    ├── assets/
    │   ├── images/
    │   ├── icons/
    │   └── l10n/
    ├── lib/
    │   ├── main.dart
    │   ├── bootstrap.dart
    │   ├── app/
    │   │   ├── school_platform_app.dart
    │   │   ├── app_router.dart
    │   │   ├── app_theme.dart
    │   │   ├── app_localizations.dart
    │   │   └── route_guards.dart
    │   ├── core/
    │   │   ├── config/          # environment and feature flags
    │   │   ├── network/         # Dio client, interceptors, error mapper
    │   │   ├── auth/            # OIDC PKCE, secure token store, session manager
    │   │   ├── tenancy/         # active school context and membership switcher
    │   │   ├── database/        # Drift/SQLite database and migrations
    │   │   ├── sync/            # offline queue, conflict handling, sync status
    │   │   ├── files/           # upload/download, cache, file validation
    │   │   ├── notifications/   # FCM registration and deep-link routing
    │   │   ├── permissions/     # runtime permissions
    │   │   ├── analytics/       # privacy-aware event instrumentation
    │   │   ├── errors/
    │   │   └── utils/
    │   ├── shared/
    │   │   ├── design_system/   # buttons, fields, cards, tables, empty states
    │   │   ├── widgets/         # reusable non-domain widgets
    │   │   ├── models/          # cross-feature value objects only
    │   │   └── formatting/
    │   └── features/
    │       ├── sign_in/
    │       ├── school_switcher/
    │       ├── dashboard/
    │       ├── students/
    │       ├── guardians/
    │       ├── staff/
    │       ├── academics/       # academic year, classes, sections, subjects
    │       ├── timetable/
    │       ├── attendance/
    │       ├── learning_resources/
    │       ├── assignments/
    │       ├── question_bank/
    │       ├── assessments/
    │       ├── ai_question_generator/
    │       ├── student_progress/
    │       ├── announcements/
    │       ├── notifications/
    │       ├── profile_settings/
    │       └── admin_reports/
    ├── test/
    │   ├── unit/
    │   ├── widget/
    │   └── integration/
    └── integration_test/
```

## Feature folder convention

```text
features/attendance/
├── data/
│   ├── datasources/       # remote API + local SQLite datasource
│   ├── models/            # JSON DTOs; generated serializers
│   └── repositories/      # repository implementations
├── domain/
│   ├── entities/
│   ├── repositories/      # abstract repository contracts
│   └── use_cases/         # only for multi-step/domain-heavy operations
└── presentation/
    ├── view_models/       # Riverpod Notifiers / state controllers
    ├── screens/
    └── widgets/
```

Use immutable view state and unidirectional data flow. The Flutter documentation recommends clear UI/data layers, repository abstractions, views/view models, dependency injection, and `go_router`; use these as guidelines, not dogma. Keep simple CRUD features lightweight; add use cases only where business rules or orchestration justify them.

## Role-aware navigation

- `/teacher/*`: dashboard, my classes, attendance, resources, assignments, question bank, assessments, analytics.
- `/student/*`: dashboard, timetable, resources, assignments, assessments, results, progress.
- `/parent/*`: linked children, attendance, homework, announcements, results, leave requests.
- `/admin/*`: school setup, users, students, staff, academics, reports, configuration.
- `/principal/*`: attendance overview, academic progress, school announcements, teacher/class dashboards.

- `/staff/*`: non-teaching staff (`NON_TEACHING_STAFF`): school profile and own notifications only (Q-ROLE-3).
- `/platform`: platform admin only. Since M2-01a (ADR-028) it is the school list with create, edit and suspend/reactivate dialogs; it shows school and campus profile data only, never user, member, student or guardian data, and never sends `X-School-Id`.

Each role shell has `/<role>/account`. Gate routes (M1-06, ADR-022): `/splash`, `/sign-in`, `/auth/callback` (web), `/account-blocked`, `/no-school-access`, `/not-available`, `/error`, `/select-school` (optional `?schoolId=`, applied only through `ActiveSchoolController.select()`). The redirect order is in `app/route_guards.dart` (`redirectFor`).

A user with multiple roles can select a role/context. Hiding a route in Flutter is for usability only; Quarkus enforces authorization independently.

Core modules added in M1-06: `core/auth` (OIDC port, session state, token stores; ADR-021/023), `core/storage`, `core/platform`, `core/l10n`, `core/errors/error_messages.dart`; feature folders `shell` and `platform_admin`.

Shared code added in M2-01a: `shared/forms` (edit form state, form dialog, current year) and `shared/school_config` (school and address field rules, reference data, profile and address form sections). `shared/school_config` is school-configuration domain logic used by both `school_profile` and `platform_admin`; it is an accepted exception to `shared/` being non-domain. `core/network/api_call.dart` wraps SDK calls into `ApiFailure`.

## Offline behavior

- Cache read-mostly information: timetable, published notes, assignment instructions, recent results and announcement history.
- Teacher attendance can be drafted offline only for a previously downloaded class roster and a valid date/session window.
- Pending changes remain visibly `Pending sync`; do not show them as finalized.
- Every queued write gets a client-generated operation UUID and idempotency key.
- Server returns authoritative state and a conflict response if the attendance session was finalized or the roster changed.
- Never cache long-lived bearer tokens in ordinary preferences. Use platform-secure storage.
- Avoid offline grade publication, role changes, fee settlement and other high-impact state changes in MVP.

## Web admin UX constraints

Flutter Web is acceptable for the first admin portal, but prove the high-friction screens before committing: 1,000-row searchable server-side tables, keyboard navigation, bulk import, marks entry, printing and accessible focus behavior. Use pagination/filtering on the server; never fetch a full school's roster to render a table. A separate React admin client is a contingency, not an initial requirement.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/errors/api_failure.dart';
import '../../../../core/errors/error_messages.dart';
import '../../../../core/l10n/strings.dart';
import '../../../../core/tenancy/active_school_controller.dart';
import '../../../school_profile/presentation/view_models/school_profile_view_model.dart';
import '../view_models/academic_structure_view_model.dart';
import '../widgets/academic_dialogs.dart';
import '../widgets/list_parts.dart';

enum _Row { edit, setCurrent, archive, activate, deactivate }

String _rowLabel(_Row r) => switch (r) {
  _Row.edit => Strings.edit,
  _Row.setCurrent => Strings.setCurrent,
  _Row.archive => Strings.archive,
  _Row.activate => Strings.reactivate,
  _Row.deactivate => Strings.deactivate,
};

/// The Academic structure page: years, grades, sections and subjects in
/// tabs. Write controls follow a UX-only role map (School Admin); the
/// backend authorizes every request.
class AcademicStructureScreen extends ConsumerWidget {
  const AcademicStructureScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AcademicActionState>(academicActionsProvider, (
      AcademicActionState? previous,
      AcademicActionState next,
    ) {
      final ApiFailure? failure = next.failure;
      if (failure == null || identical(failure, previous?.failure)) {
        return;
      }
      final AcademicActionsController actions = ref.read(
        academicActionsProvider.notifier,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const Key('academic-action-message'),
          content: Text(next.message ?? apiFailureMessage(failure)),
          action: next.offerReload
              ? SnackBarAction(
                  label: Strings.reload,
                  onPressed: actions.reloadAll,
                )
              : null,
        ),
      );
      actions.dismiss();
    });
    final int? schoolId = ref.watch(activeSchoolControllerProvider);
    return DefaultTabController(
      key: ValueKey<int?>(schoolId),
      length: 4,
      child: const Column(
        children: <Widget>[
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: <Widget>[
              Tab(key: Key('tab-years'), text: Strings.tabYears),
              Tab(key: Key('tab-grades'), text: Strings.tabGrades),
              Tab(key: Key('tab-sections'), text: Strings.tabSections),
              Tab(key: Key('tab-subjects'), text: Strings.tabSubjects),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: <Widget>[
                YearsTab(),
                GradesTab(),
                SectionsTab(),
                SubjectsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

OutlinedButton _addButton(Key key, String label, VoidCallback onPressed) =>
    OutlinedButton.icon(
      key: key,
      onPressed: onPressed,
      icon: const Icon(Icons.add),
      label: Text(label),
    );

class YearsTab extends ConsumerWidget {
  const YearsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool canManage = ref.watch(canManageAcademicStructureProvider);
    return AsyncListTab<AcademicYear>(
      keyPrefix: 'years',
      value: ref.watch(academicYearListProvider),
      emptyText: Strings.yearsEmpty,
      onRetry: () => ref.read(academicYearListProvider.notifier).reload(),
      action: canManage
          ? _addButton(
              const Key('add-year'),
              Strings.addYear,
              () => showYearDialog(context),
            )
          : null,
      itemBuilder: (BuildContext context, AcademicYear year) =>
          _YearTile(year: year, canManage: canManage),
    );
  }
}

class _YearTile extends ConsumerWidget {
  const _YearTile({required this.year, required this.canManage});

  final AcademicYear year;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AcademicActionState actions = ref.watch(academicActionsProvider);
    final AcademicActionsController controller = ref.read(
      academicActionsProvider.notifier,
    );
    final List<AcademicAction> available = yearActions(year);
    return ListTile(
      key: Key('year-tile-${year.id}'),
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.event_outlined),
      title: Text(year.name),
      subtitle: Text(
        Strings.yearDates(
          Strings.formatDate(year.startsOn.toDateTime()),
          Strings.formatDate(year.endsOn.toDateTime()),
        ),
      ),
      trailing: Wrap(
        spacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          if (year.isCurrent)
            StatusChip(
              Strings.currentBadge,
              key: Key('year-current-${year.id}'),
            ),
          StatusChip(switch (year.status) {
            AcademicYearStatus.PLANNED => Strings.statusPlanned,
            AcademicYearStatus.ARCHIVED => Strings.statusArchived,
            _ => Strings.statusActive,
          }),
          if (canManage && (yearEditable(year) || available.isNotEmpty))
            RowMenu<_Row>(
              key: Key('year-menu-${year.id}'),
              busy: actions.busyKey == 'year-${year.id}',
              enabled: !actions.busy,
              tooltip: Strings.yearActions,
              actions: <(_Row, String)>[
                if (yearEditable(year)) (_Row.edit, _rowLabel(_Row.edit)),
                if (available.contains(AcademicAction.setCurrentYear))
                  (_Row.setCurrent, _rowLabel(_Row.setCurrent)),
                if (available.contains(AcademicAction.archiveYear))
                  (_Row.archive, _rowLabel(_Row.archive)),
              ],
              onSelected: (_Row r) async {
                switch (r) {
                  case _Row.edit:
                    await showYearDialog(context, year: year);
                  case _Row.setCurrent:
                    await controller.setCurrentYear(year);
                  case _Row.archive:
                    final bool ok = await confirmArchive(
                      context,
                      title: Strings.archiveYearTitle,
                      body: Strings.archiveYearBody(year.name),
                    );
                    if (ok) {
                      await controller.archiveYear(year);
                    }
                  case _Row.activate:
                  case _Row.deactivate:
                    break;
                }
              },
            ),
        ],
      ),
    );
  }
}

class GradesTab extends ConsumerWidget {
  const GradesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool canManage = ref.watch(canManageAcademicStructureProvider);
    final AcademicActionState actions = ref.watch(academicActionsProvider);
    final AcademicActionsController controller = ref.read(
      academicActionsProvider.notifier,
    );
    return AsyncListTab<GradeLevel>(
      keyPrefix: 'grades',
      value: ref.watch(gradeListProvider),
      emptyText: Strings.gradesEmpty,
      onRetry: () => ref.read(gradeListProvider.notifier).reload(),
      action: canManage
          ? _addButton(
              const Key('add-grade'),
              Strings.addGrade,
              () => showGradeDialog(context),
            )
          : null,
      itemBuilder: (BuildContext context, GradeLevel grade) {
        final bool active = grade.status == GradeLevelStatus.ACTIVE;
        return ListTile(
          key: Key('grade-tile-${grade.id}'),
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.stairs_outlined),
          title: Text(grade.name),
          subtitle: Text(Strings.gradeSubtitle(grade.code, grade.displayOrder)),
          trailing: Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              StatusChip(
                active ? Strings.statusActive : Strings.statusInactive,
              ),
              if (canManage)
                RowMenu<_Row>(
                  key: Key('grade-menu-${grade.id}'),
                  busy: actions.busyKey == 'grade-${grade.id}',
                  enabled: !actions.busy,
                  tooltip: Strings.gradeActions,
                  actions: <(_Row, String)>[
                    (_Row.edit, _rowLabel(_Row.edit)),
                    active
                        ? (_Row.deactivate, _rowLabel(_Row.deactivate))
                        : (_Row.activate, _rowLabel(_Row.activate)),
                  ],
                  onSelected: (_Row r) async {
                    switch (r) {
                      case _Row.edit:
                        await showGradeDialog(context, grade: grade);
                      case _Row.activate:
                        await controller.setGradeStatus(
                          grade,
                          GradeLevelStatus.ACTIVE,
                        );
                      case _Row.deactivate:
                        await controller.setGradeStatus(
                          grade,
                          GradeLevelStatus.INACTIVE,
                        );
                      case _Row.setCurrent:
                      case _Row.archive:
                        break;
                    }
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}

class SubjectsTab extends ConsumerWidget {
  const SubjectsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool canManage = ref.watch(canManageAcademicStructureProvider);
    final AcademicActionState actions = ref.watch(academicActionsProvider);
    final AcademicActionsController controller = ref.read(
      academicActionsProvider.notifier,
    );
    return AsyncListTab<Subject>(
      keyPrefix: 'subjects',
      value: ref.watch(subjectListProvider),
      emptyText: Strings.subjectsEmpty,
      onRetry: () => ref.read(subjectListProvider.notifier).reload(),
      action: canManage
          ? _addButton(
              const Key('add-subject'),
              Strings.addSubject,
              () => showSubjectDialog(context),
            )
          : null,
      itemBuilder: (BuildContext context, Subject subject) {
        final bool active = subject.status == SubjectStatus.ACTIVE;
        final String? description = subject.description;
        return ListTile(
          key: Key('subject-tile-${subject.id}'),
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.book_outlined),
          title: Text(subject.name),
          subtitle: Text(
            description == null || description.isEmpty
                ? subject.code
                : '${subject.code} · $description',
          ),
          trailing: Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              StatusChip(
                active ? Strings.statusActive : Strings.statusInactive,
              ),
              if (canManage)
                RowMenu<_Row>(
                  key: Key('subject-menu-${subject.id}'),
                  busy: actions.busyKey == 'subject-${subject.id}',
                  enabled: !actions.busy,
                  tooltip: Strings.subjectActions,
                  actions: <(_Row, String)>[
                    (_Row.edit, _rowLabel(_Row.edit)),
                    active
                        ? (_Row.deactivate, _rowLabel(_Row.deactivate))
                        : (_Row.activate, _rowLabel(_Row.activate)),
                  ],
                  onSelected: (_Row r) async {
                    switch (r) {
                      case _Row.edit:
                        await showSubjectDialog(context, subject: subject);
                      case _Row.activate:
                        await controller.setSubjectStatus(
                          subject,
                          SubjectStatus.ACTIVE,
                        );
                      case _Row.deactivate:
                        await controller.setSubjectStatus(
                          subject,
                          SubjectStatus.INACTIVE,
                        );
                      case _Row.setCurrent:
                      case _Row.archive:
                        break;
                    }
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}

class SectionsTab extends ConsumerWidget {
  const SectionsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool canManage = ref.watch(canManageAcademicStructureProvider);
    final AcademicActionState actions = ref.watch(academicActionsProvider);
    final AcademicActionsController controller = ref.read(
      academicActionsProvider.notifier,
    );
    final List<AcademicYear> years =
        ref.watch(academicYearListProvider).value ?? const <AcademicYear>[];
    final List<GradeLevel> grades =
        ref.watch(gradeListProvider).value ?? const <GradeLevel>[];
    final List<Campus> campuses =
        ref.watch(campusListControllerProvider).value ?? const <Campus>[];
    final SectionFilter filter = ref.watch(sectionFilterProvider);
    final int? yearId = ref.watch(sectionYearIdProvider);
    final SectionFilterController filters = ref.read(
      sectionFilterProvider.notifier,
    );
    String gradeName(int id) =>
        grades.where((GradeLevel g) => g.id == id).firstOrNull?.name ?? '#$id';
    String campusName(int id) =>
        campuses.where((Campus c) => c.id == id).firstOrNull?.name ?? '#$id';
    return AsyncListTab<Section>(
      keyPrefix: 'sections',
      keepStaleWhileLoading: false,
      value: ref.watch(sectionListProvider),
      emptyText: Strings.sectionsEmpty,
      onRetry: () => ref.read(sectionListProvider.notifier).reload(),
      action: canManage
          ? _addButton(
              const Key('add-section'),
              Strings.addSection,
              () => showSectionDialog(context),
            )
          : null,
      filters: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Wrap(
          spacing: 16,
          runSpacing: 12,
          children: <Widget>[
            SizedBox(
              key: const Key('section-filter-year'),
              width: 260,
              child: DropdownButtonFormField<int>(
                key: ValueKey<String>('year-$yearId-${years.length}'),
                initialValue: years.any((AcademicYear y) => y.id == yearId)
                    ? yearId
                    : null,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: Strings.fieldAcademicYear,
                  border: OutlineInputBorder(),
                ),
                items: <DropdownMenuItem<int>>[
                  for (final AcademicYear y in years)
                    DropdownMenuItem<int>(
                      key: Key('section-year-option-${y.id}'),
                      value: y.id,
                      child: Text(y.name),
                    ),
                ],
                onChanged: (int? v) => filters.selectYear(v),
              ),
            ),
            SizedBox(
              key: const Key('section-filter-grade'),
              width: 260,
              child: DropdownButtonFormField<int?>(
                key: ValueKey<String>('grade-${filter.gradeId}'),
                initialValue: filter.gradeId,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: Strings.fieldGrade,
                  border: OutlineInputBorder(),
                ),
                items: <DropdownMenuItem<int?>>[
                  const DropdownMenuItem<int?>(
                    key: Key('section-grade-option-all'),
                    child: Text(Strings.filterAllGrades),
                  ),
                  for (final GradeLevel g in grades)
                    DropdownMenuItem<int?>(
                      key: Key('section-grade-option-${g.id}'),
                      value: g.id,
                      child: Text(g.name),
                    ),
                ],
                onChanged: (int? v) => filters.selectGrade(v),
              ),
            ),
          ],
        ),
      ),
      itemBuilder: (BuildContext context, Section section) {
        final bool archived = !sectionEditable(section);
        return ListTile(
          key: Key('section-tile-${section.id}'),
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.groups_outlined),
          title: Text('${gradeName(section.gradeLevelId)} · ${section.name}'),
          subtitle: Text(
            Strings.sectionSubtitle(
              campusName(section.campusId),
              section.capacity,
            ),
          ),
          trailing: Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              StatusChip(
                archived ? Strings.statusArchived : Strings.statusActive,
              ),
              if (canManage && !archived)
                RowMenu<_Row>(
                  key: Key('section-menu-${section.id}'),
                  busy: actions.busyKey == 'section-${section.id}',
                  enabled: !actions.busy,
                  tooltip: Strings.sectionActions,
                  actions: <(_Row, String)>[
                    (_Row.edit, _rowLabel(_Row.edit)),
                    (_Row.archive, _rowLabel(_Row.archive)),
                  ],
                  onSelected: (_Row r) async {
                    switch (r) {
                      case _Row.edit:
                        await showSectionDialog(context, section: section);
                      case _Row.archive:
                        final bool ok = await confirmArchive(
                          context,
                          title: Strings.archiveSectionTitle,
                          body: Strings.archiveSectionBody(section.name),
                        );
                        if (ok) {
                          await controller.archiveSection(section);
                        }
                      case _Row.setCurrent:
                      case _Row.activate:
                      case _Row.deactivate:
                        break;
                    }
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}

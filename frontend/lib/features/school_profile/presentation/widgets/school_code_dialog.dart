import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:school_api_client/school_api_client.dart';

import '../../../../core/l10n/strings.dart';
import '../../../../shared/forms/form_dialog.dart';
import '../view_models/school_code_view_model.dart';

/// Opens the set-school-code dialog for [profile].
Future<void> showSchoolCodeDialog(
  BuildContext context,
  SchoolProfile profile,
) => showFormDialog<void>(context, SchoolCodeDialog(profile: profile));

/// The Principal's one-time permanent school code (ADR-029): the code with
/// client-side rule checks, then a permanence and personal-data warning
/// that must be confirmed before anything is sent.
class SchoolCodeDialog extends ConsumerWidget {
  const SchoolCodeDialog({super.key, required this.profile});

  final SchoolProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = schoolCodeViewModelProvider(profile);
    final SchoolCodeState state = ref.watch(provider);
    final SchoolCodeViewModel vm = ref.read(provider.notifier);
    ref.listen<bool>(provider.select((SchoolCodeState s) => s.form.done), (
      bool? _,
      bool done,
    ) {
      if (done) {
        final ScaffoldMessengerState? messenger = ScaffoldMessenger.maybeOf(
          context,
        );
        Navigator.of(context).pop();
        messenger?.showSnackBar(
          const SnackBar(content: Text(Strings.schoolCodeSet)),
        );
      }
    });
    final bool confirming =
        state.step == SchoolCodeStep.confirm && !state.alreadySet;
    if (confirming) {
      return FormDialogFrame(
        title: Strings.confirmSchoolCodeTitle,
        canSave: state.canConfirm,
        saving: state.form.saving,
        onSave: vm.confirm,
        message: state.message,
        onReload: state.offerReload ? vm.reload : null,
        saveKey: const Key('school-code-confirm'),
        saveLabel: Strings.setCodePermanently,
        cancelLabel: Strings.goBack,
        onCancel: vm.back,
        body: Text(
          Strings.confirmSchoolCodeBody(state.code),
          key: const Key('school-code-warning'),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      );
    }
    return FormDialogFrame(
      title: Strings.setSchoolCode,
      canSave: state.canReview,
      saving: state.form.saving,
      onSave: vm.review,
      message: state.message,
      onReload: state.offerReload ? vm.reload : null,
      saveKey: const Key('school-code-continue'),
      saveLabel: Strings.continueAction,
      body: _CodeField(state: state, onChanged: vm.change),
    );
  }
}

class _CodeField extends StatefulWidget {
  const _CodeField({required this.state, required this.onChanged});

  final SchoolCodeState state;
  final ValueChanged<String> onChanged;

  @override
  State<_CodeField> createState() => _CodeFieldState();
}

class _CodeFieldState extends State<_CodeField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.state.code,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final SchoolCodeState state = widget.state;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          Strings.currentSchoolCode(state.original.code),
          key: const Key('school-code-current'),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        TextField(
          key: const Key('school-code-field'),
          controller: _controller,
          enabled: !state.alreadySet && !state.form.saving,
          autofocus: true,
          maxLength: 20,
          autocorrect: false,
          enableSuggestions: false,
          textCapitalization: TextCapitalization.characters,
          inputFormatters: const <TextInputFormatter>[UpperCaseTextFormatter()],
          decoration: InputDecoration(
            labelText: Strings.fieldNewSchoolCode,
            helperText: Strings.schoolCodeHelper,
            helperMaxLines: 2,
            errorText: state.codeError,
            errorMaxLines: 3,
          ),
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}

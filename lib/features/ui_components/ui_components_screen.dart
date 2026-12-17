import 'package:material_ui/material_ui.dart';

import '../../widgets/app_text_field.dart';
import '../../widgets/centered_content.dart';
import '../../widgets/confirm_sheet.dart';
import '../../widgets/show_message.dart';
import '../../widgets/state_view.dart';

class UiComponentsScreen extends StatefulWidget {
  const UiComponentsScreen({super.key});

  @override
  State<UiComponentsScreen> createState() => _UiComponentsScreenState();
}

class _UiComponentsScreenState extends State<UiComponentsScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _requireEmail(String? value) {
    final bool isEmail =
        value != null && value.contains("@") && value.contains(".");
    return isEmail ? null : "Enter a valid email";
  }

  Future<void> _confirmDelete() async {
    final bool confirmed = await showConfirmSheet(
      context,
      title: "Delete item?",
      message: "This cannot be undone.",
      confirmLabel: "Delete",
    );
    if (confirmed && mounted) showMessage(context, "Deleted");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("UI components")),
      body: CenteredContent(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildForm(),
            const SizedBox(height: 16),
            _buildActions(),
            const SizedBox(height: 16),
            _buildStates(),
          ],
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        spacing: 12,
        children: [
          AppTextField(
            label: "Email",
            keyboardType: TextInputType.emailAddress,
            validator: _requireEmail,
          ),
          const AppTextField(label: "Password", obscureText: true),
          Semantics(
            button: true,
            label: "Validate form",
            child: FilledButton(
              onPressed: () => _formKey.currentState!.validate(),
              child: const Text("Validate"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        Semantics(
          button: true,
          label: "Show confirm sheet",
          child: OutlinedButton(
            onPressed: _confirmDelete,
            child: const Text("Confirm sheet"),
          ),
        ),
        Semantics(
          button: true,
          label: "Show snackbar",
          child: OutlinedButton(
            onPressed: () => showMessage(context, "Saved"),
            child: const Text("Snackbar"),
          ),
        ),
      ],
    );
  }

  Widget _buildStates() {
    return Column(
      children: [
        const SizedBox(height: 120, child: StateView.loading()),
        const SizedBox(
          height: 160,
          child: StateView.empty(message: "No results"),
        ),
        SizedBox(
          height: 200,
          child: StateView.error(message: "Could not load.", onRetry: () {}),
        ),
      ],
    );
  }
}

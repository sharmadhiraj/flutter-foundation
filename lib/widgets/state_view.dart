import 'package:material_ui/material_ui.dart';

class StateView extends StatelessWidget {
  const StateView.loading({super.key})
    : icon = null,
      message = null,
      onRetry = null;

  const StateView.empty({required String this.message, super.key})
    : icon = Icons.inbox_outlined,
      onRetry = null;

  const StateView.error({
    required String this.message,
    required VoidCallback this.onRetry,
    super.key,
  }) : icon = Icons.error_outline;

  final IconData? icon;
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    if (message == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(icon, size: 48, color: Theme.of(context).colorScheme.outline),
            Text(message!, textAlign: TextAlign.center),
            if (onRetry != null)
              Semantics(
                button: true,
                label: "Retry",
                child: FilledButton(
                  onPressed: onRetry,
                  child: const Text("Retry"),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

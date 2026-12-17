import 'package:material_ui/material_ui.dart';

import '../../widgets/centered_content.dart';
import 'onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    required this.pages,
    required this.onFinished,
    super.key,
  });

  final List<OnboardingPage> pages;
  final VoidCallback onFinished;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == widget.pages.length - 1;

  void _next() {
    if (_isLast) return widget.onFinished();
    _controller.nextPage(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(onPressed: widget.onFinished, child: const Text("Skip")),
        ],
      ),
      body: SafeArea(
        child: CenteredContent(
          child: Column(
            children: [
              Expanded(child: _buildPages()),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPages() {
    return PageView(
      controller: _controller,
      onPageChanged: (index) => setState(() => _index = index),
      children: [
        for (final page in widget.pages)
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 12,
              children: [
                Text(
                  page.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                Text(page.description, textAlign: TextAlign.center),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Semantics(
        button: true,
        label: _isLast ? "Get started" : "Next page",
        child: FilledButton(
          onPressed: _next,
          child: Text(_isLast ? "Get started" : "Next"),
        ),
      ),
    );
  }
}

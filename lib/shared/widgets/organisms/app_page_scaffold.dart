import 'package:flutter/material.dart';

/// Constrained reading width and a scrollable fallback for short screens,
/// keyboard overlays, landscape, and larger accessibility text sizes.
class AppPageScaffold extends StatelessWidget {
  const AppPageScaffold({super.key, required this.body, this.footer, this.title,
    this.onBack, this.action});
  final Widget body;
  final Widget? footer, action;
  final String? title;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final bodyContent = Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      child: SizedBox(width: double.infinity, child: body),
    );
    final footerContent = footer == null ? const SizedBox.shrink() : Padding(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 16),
      child: SizedBox(width: double.infinity, child: footer),
    );
    return Scaffold(
      appBar: title == null && onBack == null && action == null ? null : AppBar(
        automaticallyImplyLeading: false,
        leading: onBack == null ? null : IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back), tooltip: 'Back'),
        title: title == null ? null : Text(title!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        actions: action == null ? null : [action!]),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 480),
            child: LayoutBuilder(builder: (context, constraints) {
              final compact = constraints.maxHeight < 480 ||
                MediaQuery.textScalerOf(context).scale(14) > 19;
              if (compact) {
                return SingleChildScrollView(
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(children: [bodyContent, footerContent]));
              }
              return Column(children: [
                Expanded(child: SingleChildScrollView(
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  child: bodyContent)),
                footerContent,
              ]);
            }),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
class TermsNotice extends StatelessWidget {
  const TermsNotice({super.key});
  void _show(BuildContext context, String name) => showDialog<void>(context: context, builder: (ctx) =>
    AlertDialog(title: Text(name), content: const Text('Placeholder only. Add your approved legal policy before a public release.'),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close'))]));
  @override
  Widget build(BuildContext context) => Column(children: [
    Text('By continuing, you agree to our', style: Theme.of(context).textTheme.bodySmall),
    Wrap(alignment: WrapAlignment.center, children: [
      TextButton(onPressed: () => _show(context, 'Terms of Service'), child: const Text('Terms of Service')),
      TextButton(onPressed: () => _show(context, 'Privacy Policy'), child: const Text('Privacy Policy')),
    ]),
  ]);
}

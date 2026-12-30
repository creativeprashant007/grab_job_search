import 'package:flutter/material.dart';
import '../../../../shared/widgets/molecules/page_heading.dart';
class WelcomeStep extends StatelessWidget {
  const WelcomeStep({super.key, required this.name});
  final String name;
  @override
  Widget build(BuildContext context) => Column(children: [
    const SizedBox(height: 32),
    Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).colorScheme.primaryContainer),
      child: Icon(Icons.waving_hand_rounded, color: Theme.of(context).colorScheme.primary, size: 65)),
    const SizedBox(height: 30),
    PageHeading(title: name.trim().isEmpty ? 'Welcome to Grab Job Search!' : 'Welcome, ${name.split(" ").first}!',
      subtitle: 'Let’s help you find the right opportunity.'),
    const SizedBox(height: 26),
    ListTile(leading: Icon(Icons.search, color: Theme.of(context).colorScheme.primary), title: Text('Find the right job faster')),
    ListTile(leading: Icon(Icons.handshake_outlined, color: Theme.of(context).colorScheme.primary), title: Text('Get matched with opportunities')),
    ListTile(leading: Icon(Icons.verified_user_outlined, color: Theme.of(context).colorScheme.primary), title: Text('Apply easily and securely')),
  ]);
}

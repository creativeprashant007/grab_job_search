import 'package:flutter/material.dart';
import '../../../../shared/widgets/molecules/page_heading.dart';
class PermissionStep extends StatelessWidget {
  const PermissionStep({super.key, required this.notifications});
  final bool notifications;
  @override
  Widget build(BuildContext context) => Column(children: [
    const SizedBox(height: 36),
    Container(width: 112, height: 112, decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).colorScheme.primaryContainer),
      child: Icon(notifications ? Icons.notifications_active_outlined : Icons.location_on_outlined, size: 60, color: Theme.of(context).colorScheme.primary)),
    const SizedBox(height: 30),
    PageHeading(title: notifications ? 'Never miss an opportunity' : 'Find jobs near you',
      subtitle: notifications ? 'Stay updated about jobs, interviews and applications.' : 'Allow location access to discover nearby opportunities.'),
    const SizedBox(height: 26),
    Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(14)),
      child: Column(children: [for (final item in notifications ?
        ['New job recommendations','Employer responses','Application updates','Interview invitations'] :
        ['Better job recommendations','See nearby opportunities','Save time commuting'])
        ListTile(dense: true, leading: Icon(Icons.check_circle_outline, color: Theme.of(context).colorScheme.primary), title: Text(item))])),
    const SizedBox(height: 12),
    Text('You can change your choice later in device settings.', textAlign: TextAlign.center),
  ]);
}

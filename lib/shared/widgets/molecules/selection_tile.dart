import 'package:flutter/material.dart';
class SelectionTile extends StatelessWidget {
  const SelectionTile({super.key, required this.label, required this.selected,
    required this.onTap, this.icon, this.subtitle});
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;
  final String? subtitle;
  @override
  Widget build(BuildContext context) => Semantics(selected: selected, button: true,
    child: Material(color: selected ? Theme.of(context).colorScheme.primaryContainer : Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: selected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outlineVariant)),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        leading: icon == null ? null : Icon(icon, color: selected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurfaceVariant),
        title: Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: Icon(selected ? Icons.check_circle : Icons.radio_button_unchecked,
          color: selected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurfaceVariant))));
}

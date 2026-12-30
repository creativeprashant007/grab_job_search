import 'package:flutter/material.dart';
class StatusPill extends StatelessWidget {
  const StatusPill(this.label,{super.key});
  final String label;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final key = label.toLowerCase();
    final color = switch(key) {
      'confirmed' || 'accepted' || 'completed' || 'working' || 'paid' => dark ? const Color(0xFF79E2B1) : const Color(0xFF087B50),
      'pending' || 'on break' => dark ? const Color(0xFFFFD58A) : const Color(0xFF936000),
      'rejected' || 'cancelled' => scheme.error,
      _ => scheme.primary,
    };
    return Container(padding: const EdgeInsets.symmetric(horizontal: 9,vertical: 5),
      decoration: BoxDecoration(color: color.withValues(alpha: .12),borderRadius: BorderRadius.circular(7)),
      child: Text(label,style: TextStyle(color: color,fontSize: 10,fontWeight: FontWeight.w700)));
  }
}

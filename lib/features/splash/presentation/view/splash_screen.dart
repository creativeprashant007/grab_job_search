import 'package:flutter/material.dart';
import '../../../../shared/widgets/molecules/brand_lockup.dart';
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SafeArea(child: Center(child: Column(
    mainAxisSize: MainAxisSize.min, children: [BrandLockup(), SizedBox(height: 24), CircularProgressIndicator()]))));
}

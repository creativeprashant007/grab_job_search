import 'package:flutter/material.dart';
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 72});
  final double size;
  @override
  Widget build(BuildContext context) => Image.asset('assets/branding/mark.png',
      width: size, height: size, semanticLabel: 'Grab Job Search logo');
}

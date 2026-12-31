import 'package:flutter/material.dart';

/// 与应用名称一起显示，避免读屏时重复播报。
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(size * 0.22),
    child: Image.asset(
      'assets/app_logo.png',
      width: size,
      height: size,
      excludeFromSemantics: true,
    ),
  );
}

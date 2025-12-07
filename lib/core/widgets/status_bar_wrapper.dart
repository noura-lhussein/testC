import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A reusable wrapper widget for consistent status bar styling across screens
/// 
/// This widget provides a professional implementation of status bar styling
/// using AnnotatedRegion for better control over system UI elements.
class StatusBarWrapper extends StatelessWidget {
  final Widget child;
  final Color statusBarColor;
  final Color navigationBarColor;
  final Brightness statusBarIconBrightness;
  final Brightness navigationBarIconBrightness;

  const StatusBarWrapper({
    super.key,
    required this.child,
    this.statusBarColor = Colors.white,
    this.navigationBarColor = Colors.white,
    this.statusBarIconBrightness = Brightness.dark,
    this.navigationBarIconBrightness = Brightness.dark,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: statusBarColor,
        statusBarIconBrightness: statusBarIconBrightness,
        systemNavigationBarColor: navigationBarColor,
        systemNavigationBarIconBrightness: navigationBarIconBrightness,
      ),
      child: child,
    );
  }
}
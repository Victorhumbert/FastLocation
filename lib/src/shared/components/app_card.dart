import 'package:flutter/material.dart';

import '../metrics/app_metrics.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final double? elevation;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.all(AppMetrics.small),
      child: Card(
        elevation: elevation ?? AppMetrics.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppMetrics.cardBorderRadius),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppMetrics.cardBorderRadius),
          child: Padding(
            padding: padding ?? const EdgeInsets.all(AppMetrics.medium),
            child: child,
          ),
        ),
      ),
    );
  }
}
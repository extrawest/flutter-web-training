import 'package:flutter/material.dart';

List<Color> seedGradientColors(ColorScheme scheme, String seed) {
  final palette = <List<Color>>[
    [scheme.primary, scheme.secondary],
    [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
    [const Color(0xFF0EA5E9), const Color(0xFF6366F1)],
    [const Color(0xFF14B8A6), const Color(0xFF3B82F6)],
  ];

  return palette[seed.hashCode.abs() % palette.length];
}

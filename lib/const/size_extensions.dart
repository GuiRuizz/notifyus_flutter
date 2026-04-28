import 'package:flutter/material.dart';

extension SizeExtension on num {
  /// Altura como SizedBox
  Widget get h => SizedBox(height: toDouble());

  /// Largura como SizedBox
  Widget get w => SizedBox(width: toDouble());
}
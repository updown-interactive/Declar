// ------------------------------------------------------------ //
//  icon.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

import 'package:declar_ui/declar_ui.dart';
import 'package:flutter/material.dart' as material;

// MARK: - Icon

/// A declarative wrapper around Flutter’s [Icon] widget that supports
/// **fluent-style extensions** for easy customization.
///
/// It enables expressive, chainable syntax for icon styling — similar
/// to SwiftUI or Jetpack Compose.
///
/// Example:
/// ```dart
/// Icon(Icons.favorite)
///   .color(material.Colors.red)
///   .size(32)
///   .semantic('Favorite icon');
/// ```
class Icon extends material.StatelessWidget {
  final material.IconData _icon;
  final material.Color? _color;
  final double? _size;
  final String? _semanticLabel;
  final material.TextDirection? _textDirection;
  final List<material.Shadow>? _shadows;
  final material.AlignmentGeometry? _alignment;

  /// Creates a declarative [Icon] widget.
  ///
  /// Parameters:
  /// - [icon]: The icon data to display.
  /// - [color]: The color of the icon.
  /// - [size]: The size of the icon in logical pixels.
  /// - [semanticLabel]: Descriptive text for accessibility.
  ///
  /// Example:
  /// ```dart
  /// Icon(material.Icons.star, color: material.Colors.amber, size: 24);
  /// ```
  const Icon(
    this._icon, {
    super.key,
    material.Color? color,
    double? size,
    String? semanticLabel,
    material.TextDirection? textDirection,
    List<material.Shadow>? shadows,
    material.AlignmentGeometry? alignment,
  }) : _color = color,
       _size = size,
       _semanticLabel = semanticLabel,
       _textDirection = textDirection,
       _shadows = shadows,
       _alignment = alignment;

  @override
  material.Widget build(material.BuildContext context) {
    final iconWidget = material.Icon(
      _icon,
      key: key,
      color: _color,
      size: _size,
      semanticLabel: _semanticLabel,
      textDirection: _textDirection,
      shadows: _shadows,
    );

    // Apply alignment if specified
    if (_alignment != null) {
      return material.Align(alignment: _alignment ?? Alignment.center, child: iconWidget);
    }

    return iconWidget;
  }
}

// MARK: - Extension

/// Provides **chainable style modifiers** for the declarative [Icon] widget.
///
/// These modifiers allow adjusting size, color, alignment, shadows,
/// and accessibility labels fluently.
///
/// Example:
/// ```dart
/// Icon(Icons.home)
///   .color(Colors.blue)
///   .size(28)
///   .align(Alignment.centerRight);
/// ```
extension IconExtension on Icon {
  /// Sets the icon color.
  Icon color(Color color) {
    return Icon(
      _icon,
      key: key,
      color: color,
      size: _size,
      semanticLabel: _semanticLabel,
      textDirection: _textDirection,
      shadows: _shadows,
      alignment: _alignment,
    );
  }

  /// Sets the icon size.
  Icon size(double size) {
    return Icon(
      _icon,
      key: key,
      color: _color,
      size: size,
      semanticLabel: _semanticLabel,
      textDirection: _textDirection,
      shadows: _shadows,
      alignment: _alignment,
    );
  }

  /// Adds a semantic label for accessibility.
  Icon semantic(String label) {
    return Icon(
      _icon,
      key: key,
      color: _color,
      size: _size,
      semanticLabel: label,
      textDirection: _textDirection,
      shadows: _shadows,
      alignment: _alignment,
    );
  }

  /// Adds drop shadows to the icon.
  ///
  /// Example:
  /// ```dart
  /// Icon(Icons.favorite).shadow([
  ///   Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black26)
  /// ]);
  /// ```
  Icon shadow(List<Shadow> shadows) {
    return Icon(
      _icon,
      key: key,
      color: _color,
      size: _size,
      semanticLabel: _semanticLabel,
      textDirection: _textDirection,
      shadows: shadows,
      alignment: _alignment,
    );
  }

  /// Aligns the icon within a parent container.
  ///
  /// Example:
  /// ```dart
  /// Icon(Icons.star).align(Alignment.bottomCenter);
  /// ```
  Icon align(AlignmentGeometry alignment) {
    return Icon(
      _icon,
      key: key,
      color: _color,
      size: _size,
      semanticLabel: _semanticLabel,
      textDirection: _textDirection,
      shadows: _shadows,
      alignment: alignment,
    );
  }

  /// Sets the [TextDirection] for the icon (useful for RTL layouts).
  Icon direction(TextDirection direction) {
    return Icon(
      _icon,
      key: key,
      color: _color,
      size: _size,
      semanticLabel: _semanticLabel,
      textDirection: direction,
      shadows: _shadows,
      alignment: _alignment,
    );
  }
}

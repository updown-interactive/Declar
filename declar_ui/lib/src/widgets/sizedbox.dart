// ------------------------------------------------------------ //
//  sizedbox.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

import 'package:flutter/material.dart' as material;

// MARK: - SizedBox

/// A declarative wrapper around Flutter’s [SizedBox] widget that supports
/// **fluent-style extensions** for expressive UI layout.
///
/// This version is identical in functionality to [material.SizedBox],
/// but it works seamlessly with declarative extensions like `.width()`,
/// `.height()`, and `.expanded()`.
///
/// Example:
/// ```dart
/// SizedBox(Text('Hello')).size(width: 100, height: 50);
/// ```
class SizedBox extends material.StatelessWidget {
  final material.Widget? child;
  final double? _width;
  final double? _height;

  /// Creates a box with the given [width], [height], and optional [child].
  ///
  /// Example:
  /// ```dart
  /// SizedBox(Text('Content'), width: 200, height: 100);
  /// ```
  const SizedBox(
     {
    super.key,
    this.child,
    double? width,
    double? height,
  })  : _width = width,
        _height = height;

  /// Creates a box that expands to fill all available space.
  ///
  /// Equivalent to:
  /// ```dart
  /// SizedBox(width: double.infinity, height: double.infinity);
  /// ```
  const SizedBox.expand({super.key, this.child})
      : _width = double.infinity,
        _height = double.infinity;

  /// Creates a box that shrinks to zero size.
  ///
  /// Equivalent to:
  /// ```dart
  /// SizedBox(width: 0, height: 0);
  /// ```
  const SizedBox.shrink({super.key, this.child})
      : _width = 0.0,
        _height = 0.0;

  /// Creates a box where both width and height are the same.
  ///
  /// Example:
  /// ```dart
  /// SizedBox.square(dimension: 100, child: Icon(Icons.star));
  /// ```
  const SizedBox.square({
    super.key,
    double? dimension,
    this.child,
  })  : _width = dimension,
        _height = dimension;

  @override
  material.Widget build(material.BuildContext context) {
    return material.SizedBox(
      key: key,
      width: _width,
      height: _height,
      child: child,
    );
  }
}

// MARK: - Extension

/// Provides **chainable extensions** for the declarative [SizedBox].
///
/// These extensions let you adjust width, height, or expansion behavior
/// fluently — ideal for composing layouts cleanly and readably.
///
/// Example:
/// ```dart
/// SizedBox(Text('Hello'))
///   .width(200)
///   .height(50)
///   .expanded(expandWidth: true);
/// ```
extension SizedBoxExtension on SizedBox {
  /// Updates both [width] and [height] values.
  ///
  /// Example:
  /// ```dart
  /// SizedBox(Text('Box')).size(width: 150, height: 80);
  /// ```
  SizedBox size({double? width, double? height}) {
    return SizedBox(
      key: key,
      width: width ?? _width,
      height: height ?? _height,
      child: child,
    );
  }

  /// Updates only the width of the box.
  ///
  /// Example:
  /// ```dart
  /// SizedBox(Text('Box')).width(120);
  /// ```
  SizedBox width(double? width) {
    return SizedBox(
      key: key,
      width: width ?? _width,
      height: _height,
      child: child,
    );
  }

  /// Updates only the height of the box.
  ///
  /// Example:
  /// ```dart
  /// SizedBox(Text('Box')).height(60);
  /// ```
  SizedBox height(double? height) {
    return SizedBox(
      key: key,
      width: _width,
      height: height ?? _height,
      child: child,
    );
  }

  /// Expands the box horizontally, vertically, or both.
  ///
  /// Parameters:
  /// - [expandWidth]: If `true`, width becomes infinite.
  /// - [expandHeight]: If `true`, height becomes infinite.
  ///
  /// Example:
  /// ```dart
  /// SizedBox(Text('Full Width')).expanded(expandWidth: true);
  /// ```
  SizedBox expanded({bool expandWidth = false, bool expandHeight = false}) {
    return SizedBox(
      key: key,
      width: expandWidth ? double.infinity : _width,
      height: expandHeight ? double.infinity : _height,
      child: child,
    );
  }

  /// Expands the box to take up all available horizontal space.
  ///
  /// Example:
  /// ```dart
  /// SizedBox(Text('Max Width')).maxWidth();
  /// ```
  SizedBox maxWidth() {
    return SizedBox(
      key: key,
      width: double.infinity,
      height: _height,
      child: child,
    );
  }

  /// Expands the box to take up all available vertical space.
  ///
  /// Example:
  /// ```dart
  /// SizedBox(Text('Max Height')).maxHeight();
  /// ```
  SizedBox maxHeight() {
    return SizedBox(
      key: key,
      width: _width,
      height: double.infinity,
      child: child,
    );
  }
}

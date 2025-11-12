// ------------------------------------------------------------ //
//  column.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

import 'package:declar_ui/declar_ui.dart';
import 'package:flutter/material.dart' as material;

/// A declarative wrapper around Flutter’s [Column] widget that supports
/// composable syntax—similar to SwiftUI 
///
/// It allows you to express layout logic in a more **readable, SwiftUI-like** way.
///
/// Example:
/// ```dart
/// Column([
///   Text('Hello'),
///   Text('World'),
/// ])
///   .align(main: MainAxisAlignment.center, cross: CrossAxisAlignment.start)
///   .spacing(12)
///   .expandedAll();
/// ```
class Column extends material.StatelessWidget {
  final List<material.Widget> _children;
  final material.MainAxisAlignment _mainAxisAlignment;
  final material.CrossAxisAlignment _crossAxisAlignment;
  final material.MainAxisSize _mainAxisSize;
  final material.TextDirection? _textDirection;
  final material.VerticalDirection _verticalDirection;
  final material.TextBaseline? _textBaseline;
  final double _spacing;

  /// Creates a customizable [Column] widget.
  ///
  /// Parameters:
  /// - [mainAxisAlignment]: Defines how children are aligned vertically.
  /// - [crossAxisAlignment]: Defines horizontal alignment.
  /// - [mainAxisSize]: Controls whether the column takes minimum or maximum height.
  /// - [spacing]: Adds consistent spacing between children (requires Flutter 3.24+).
  ///
  /// Example:
  /// ```dart
  /// Column([
  ///   Text('Item 1'),
  ///   Text('Item 2'),
  /// ], spacing: 8);
  /// ```
  const Column(
    this._children, {
    super.key,
    material.MainAxisAlignment mainAxisAlignment =
        material.MainAxisAlignment.start,
    material.CrossAxisAlignment crossAxisAlignment =
        material.CrossAxisAlignment.center,
    material.MainAxisSize mainAxisSize = material.MainAxisSize.max,
    material.TextDirection? textDirection,
    material.VerticalDirection verticalDirection =
        material.VerticalDirection.down,
    material.TextBaseline? textBaseline,
    double spacing = 0.0,
  }) : _mainAxisAlignment = mainAxisAlignment,
       _crossAxisAlignment = crossAxisAlignment,
       _mainAxisSize = mainAxisSize,
       _textDirection = textDirection,
       _verticalDirection = verticalDirection,
       _textBaseline = textBaseline,
       _spacing = spacing;

  @override
  material.Widget build(material.BuildContext context) {
    return material.Column(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      textDirection: _textDirection,
      verticalDirection: _verticalDirection,
      textBaseline: _textBaseline,
      spacing: _spacing,
      children: _children,
    );
  }
}

// MARK: - Extension

/// Provides expressive and chainable layout modifiers for [Column].
///
/// These extension methods mirror Flutter layout APIs like alignment,
/// spacing, and sizing — but in a declarative, composable way.
///
/// Example:
/// ```dart
/// Column([Text('A'), Text('B')])
///   .spacing(8)
///   .align(main: MainAxisAlignment.center)
///   .expandedAll();
/// ```
extension ColumnExtension on Column {
  /// Updates both [MainAxisAlignment] and [CrossAxisAlignment] values.
  ///
  /// Example:
  /// ```dart
  /// Column([...]).align(main: MainAxisAlignment.center, cross: CrossAxisAlignment.start);
  /// ```
  Column align({MainAxisAlignment? main, CrossAxisAlignment? cross}) {
    return Column(
      key: key,
      mainAxisAlignment: main ?? _mainAxisAlignment,
      crossAxisAlignment: cross ?? _crossAxisAlignment,
      _children,
    );
  }

  /// Sets the vertical spacing between children.
  ///
  /// Works in Flutter 3.24 and later using the `spacing` parameter.
  ///
  /// Example:
  /// ```dart
  /// Column([...]).spacing(12);
  /// ```
  Column spacing(double? spacing) {
    return Column(_children, spacing: spacing ?? 0.0);
  }

  /// Sets the [MainAxisSize] for the column.
  ///
  /// Use `MainAxisSize.min` to shrink to fit its children,
  /// or `MainAxisSize.max` to fill available space.
  ///
  /// Example:
  /// ```dart
  /// Column([...]).size(MainAxisSize.min);
  /// ```
  Column size(MainAxisSize? size) {
    return Column(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: size ?? _mainAxisSize,
      _children,
    );
  }

  /// Updates only the [CrossAxisAlignment] value.
  ///
  /// Example:
  /// ```dart
  /// Column([...]).crossAlign(CrossAxisAlignment.end);
  /// ```
  Column crossAlign(CrossAxisAlignment? cross) {
    return Column(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: cross ?? _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      _children,
    );
  }

  /// Updates only the [MainAxisAlignment] value.
  ///
  /// Example:
  /// ```dart
  /// Column([...]).mainAlign(MainAxisAlignment.spaceBetween);
  /// ```
  Column mainAlign(MainAxisAlignment? main) {
    return Column(
      key: key,
      mainAxisAlignment: main ?? _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      _children,
    );
  }

  /// Reverses the order of children in the column.
  ///
  /// Example:
  /// ```dart
  /// Column([Text('1'), Text('2'), Text('3')]).reversed();
  /// ```
  Column reversed() {
    return Column(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      _children.reversed.toList(),
    );
  }

  /// Wraps every child in an [Expanded] widget.
  ///
  /// Example:
  /// ```dart
  /// Column([...]).expandedAll();
  /// ```
  Column expandedAll() {
    return Column(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      _children.map((child) => Expanded(child: child)).toList(),
    );
  }

  /// Wraps every child in a [Flexible] widget with configurable [flex] and [fit].
  ///
  /// Example:
  /// ```dart
  /// Column([...]).flexibleAll(flex: 2, fit: FlexFit.tight);
  /// ```
  Column flexibleAll({int flex = 1, FlexFit fit = FlexFit.loose}) {
    return Column(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      _children
          .map((child) => Flexible(flex: flex, fit: fit, child: child))
          .toList(),
    );
  }

  /// Keeps only the first [count] children of the column.
  ///
  /// Example:
  /// ```dart
  /// Column([...]).take(2); // keeps only the first two widgets
  /// ```
  Column take(int count) {
    return Column(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      _children.take(count).toList(),
    );
  }

}

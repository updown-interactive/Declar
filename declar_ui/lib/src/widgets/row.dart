// ------------------------------------------------------------ //
//  row.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

import 'package:declar_ui/declar_ui.dart';
import 'package:flutter/material.dart' as material;

/// A declarative wrapper around Flutter’s [Row] widget that supports
/// **fluent-style chaining** through extension methods.
///
/// It mirrors Flutter’s [Row] API but enables a more expressive,
/// composable syntax—similar to SwiftUI 
///
/// Example:
/// ```dart
/// Row([
///   Icon(Icons.star),
///   Text('Rating'),
/// ])
///   .align(main: MainAxisAlignment.center)
///   .spacing(12)
///   .crossAlign(CrossAxisAlignment.start);
/// ```
class Row extends material.StatelessWidget {
  final List<material.Widget> _children;
  final material.MainAxisAlignment _mainAxisAlignment;
  final material.CrossAxisAlignment _crossAxisAlignment;
  final material.MainAxisSize _mainAxisSize;
  final material.TextDirection? _textDirection;
  final material.VerticalDirection _verticalDirection;
  final material.TextBaseline? _textBaseline;
  final double _spacing;

  /// Creates a customizable [Row] widget.
  ///
  /// Parameters:
  /// - [mainAxisAlignment]: Defines how children are aligned horizontally.
  /// - [crossAxisAlignment]: Defines vertical alignment.
  /// - [mainAxisSize]: Controls whether the row takes minimum or maximum width.
  /// - [spacing]: Adds consistent spacing between children (requires Flutter 3.24+).
  ///
  /// Example:
  /// ```dart
  /// Row([
  ///   Text('Item 1'),
  ///   Text('Item 2'),
  /// ], spacing: 8);
  /// ```
  const Row(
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
  })  : _mainAxisAlignment = mainAxisAlignment,
        _crossAxisAlignment = crossAxisAlignment,
        _mainAxisSize = mainAxisSize,
        _textDirection = textDirection,
        _verticalDirection = verticalDirection,
        _textBaseline = textBaseline,
        _spacing = spacing;

  @override
  material.Widget build(material.BuildContext context) {
    return material.Row(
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

/// Provides expressive, **chainable layout modifiers** for [Row].
///
/// These modifiers allow you to control alignment, spacing, order,
/// and sizing without creating boilerplate layout code.
///
/// Example:
/// ```dart
/// Row([Text('A'), Text('B')])
///   .mainAlign(MainAxisAlignment.spaceBetween)
///   .crossAlign(CrossAxisAlignment.center)
///   .expandedAll();
/// ```
extension RowExtension on Row {
  /// Updates both [MainAxisAlignment] and [CrossAxisAlignment] values.
  ///
  /// Example:
  /// ```dart
  /// Row([...]).align(main: MainAxisAlignment.center, cross: CrossAxisAlignment.start);
  /// ```
  Row align({MainAxisAlignment? main, CrossAxisAlignment? cross}) {
    return Row(
      _children,
      key: key,
      mainAxisAlignment: main ?? _mainAxisAlignment,
      crossAxisAlignment: cross ?? _crossAxisAlignment,
    );
  }

  /// Adds consistent horizontal spacing between children.
  ///
  /// Works in Flutter 3.24 and above using the new `spacing` parameter.
  ///
  /// Example:
  /// ```dart
  /// Row([...]).spacing(16);
  /// ```
  Row spacing(double? spacing) {
    return Row(_children, spacing: spacing ?? 0.0);
  }

  /// Updates the [MainAxisSize] of the row.
  ///
  /// Use `MainAxisSize.min` to shrink to children’s width or
  /// `MainAxisSize.max` to fill available horizontal space.
  ///
  /// Example:
  /// ```dart
  /// Row([...]).size(MainAxisSize.min);
  /// ```
  Row size(MainAxisSize? size) {
    return Row(mainAxisSize: size ?? _mainAxisSize, _children);
  }

  /// Updates the [CrossAxisAlignment] value.
  ///
  /// Example:
  /// ```dart
  /// Row([...]).crossAlign(CrossAxisAlignment.end);
  /// ```
  Row crossAlign(CrossAxisAlignment? cross) {
    return Row(crossAxisAlignment: cross ?? _crossAxisAlignment, _children);
  }

  /// Updates the [MainAxisAlignment] value.
  ///
  /// Example:
  /// ```dart
  /// Row([...]).mainAlign(MainAxisAlignment.spaceAround);
  /// ```
  Row mainAlign(MainAxisAlignment? main) {
    return Row(mainAxisAlignment: main ?? _mainAxisAlignment, _children);
  }

  /// Reverses the order of the children in the row.
  ///
  /// Example:
  /// ```dart
  /// Row([Text('1'), Text('2'), Text('3')]).reversed();
  /// ```
  Row reversed() {
    return Row(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      _children.reversed.toList(),
    );
  }

  /// Wraps every child inside an [Expanded] widget.
  ///
  /// Example:
  /// ```dart
  /// Row([...]).expandedAll();
  /// ```
  Row expandedAll() {
    return Row(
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
  /// Row([...]).flexibleAll(flex: 2, fit: FlexFit.tight);
  /// ```
  Row flexibleAll({int flex = 1, FlexFit fit = FlexFit.loose}) {
    return Row(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      _children
          .map((child) => Flexible(flex: flex, fit: fit, child: child))
          .toList(),
    );
  }

  /// Retains only the first [count] children of the row.
  ///
  /// Example:
  /// ```dart
  /// Row([Text('A'), Text('B'), Text('C')]).take(2);
  /// ```
  Row take(int count) {
    return Row(
      key: key,
      mainAxisAlignment: _mainAxisAlignment,
      crossAxisAlignment: _crossAxisAlignment,
      mainAxisSize: _mainAxisSize,
      _children.take(count).toList(),
    );
  }
}

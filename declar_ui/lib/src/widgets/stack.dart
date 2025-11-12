// ------------------------------------------------------------ //
//  stack.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

import 'package:declar_ui/declar_ui.dart';
import 'package:flutter/material.dart' as material;

/// A declarative wrapper around Flutter’s [Stack] widget that supports
/// **fluent-style extensions** for easy positioning and layout.
///
/// It mirrors Flutter’s [Stack] API but enables a more expressive,
/// composable syntax—similar to SwiftUI.
///
/// Example:
/// ```dart
/// Stack([
///   Container().size(width: 100, height: 100).backgroundColor(Colors.red),
///   Text('Top Left').topLeft(),
///   Text('Bottom Right').bottomRight(),
/// ])
///   .alignment(Alignment.center)
///   .fit(StackFit.expand);
/// ```
class Stack extends material.StatelessWidget {
  final List<material.Widget> _children;
  final material.AlignmentGeometry _alignment;
  final material.TextDirection? _textDirection;
  final material.StackFit _fit;
  final material.Clip _clipBehavior;

  /// Creates a customizable [Stack] widget.
  ///
  /// Parameters:
  /// - [children]: The list of widgets to stack.
  /// - [alignment]: How to align the non-positioned children.
  /// - [fit]: How to size the non-positioned children.
  /// - [clipBehavior]: How to clip the children.
  ///
  /// Example:
  /// ```dart
  /// Stack([
  ///   Image.network('url'),
  ///   Text('Overlay').align(Alignment.bottomCenter),
  /// ], alignment: Alignment.center);
  const Stack(
    this._children, {
    super.key,
    material.AlignmentGeometry alignment = material.AlignmentDirectional.topStart,
    material.TextDirection? textDirection,
    material.StackFit fit = material.StackFit.loose,
    material.Clip clipBehavior = material.Clip.hardEdge,
  })  : _alignment = alignment,
        _textDirection = textDirection,
        _fit = fit,
        _clipBehavior = clipBehavior;

  @override
  material.Widget build(material.BuildContext context) {
    return material.Stack(
      key: key,
      alignment: _alignment,
      textDirection: _textDirection,
      fit: _fit,
      clipBehavior: _clipBehavior,
      children: _children,
    );
  }
}

// MARK: - Extension

/// Provides expressive, **chainable layout modifiers** for [Stack].
///
/// These modifiers allow you to control alignment, fitting, and clipping
/// without creating boilerplate layout code.
///
/// Example:
/// ```dart
/// Stack([...])
///   .alignment(Alignment.bottomCenter)
///   .fit(StackFit.expand);
/// ```
extension StackExtension on Stack {
  /// Sets the [AlignmentGeometry] for positioning children within the stack.
  ///
  /// Example:
  /// ```dart
  /// Stack([...]).alignment(Alignment.center);
  /// ```
  Stack alignment(AlignmentGeometry alignment) {
    return Stack(
      _children,
      key: key,
      alignment: alignment,
      textDirection: _textDirection,
      fit: _fit,
      clipBehavior: _clipBehavior,
    );
  }

  /// Sets the [StackFit] for how non-positioned children are sized.
  ///
  /// Example:
  /// ```dart
  /// Stack([...]).fit(StackFit.expand);
  Stack fit(StackFit fit) {
    return Stack(
      _children,
      key: key,
      alignment: _alignment,
      textDirection: _textDirection,
      fit: fit,
      clipBehavior: _clipBehavior,
    );
  }

  /// Sets the [Clip] behavior for the stack.
  ///
  /// Example:
  /// ```dart
  /// Stack([...]).clip(Clip.none);
  /// ```
  Stack clip(Clip clipBehavior) {
    return Stack(
      _children,
      key: key,
      alignment: _alignment,
      textDirection: _textDirection,
      fit: _fit,
      clipBehavior: clipBehavior,
    );
  }

  /// Sets the [TextDirection] for the stack.
  ///
  /// Example:
  /// ```dart
  /// Stack([...]).direction(TextDirection.rtl);
  /// ```
  Stack direction(TextDirection textDirection) {
    return Stack(
      _children,
      key: key,
      alignment: _alignment,
      textDirection: textDirection,
      fit: _fit,
      clipBehavior: _clipBehavior,
    );
  }
}

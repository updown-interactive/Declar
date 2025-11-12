// ------------------------------------------------------------ //
//  text.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

import 'package:declar_ui/declar_ui.dart';
import 'package:flutter/material.dart' as material;

// MARK: - Text

/// A declarative wrapper around Flutter’s [Text] widget that supports
/// **fluent-style extensions** for easy text styling and composition.
///
/// Example:
/// ```dart
/// Text('Hello World')
///   .color(material.Colors.blue)
///   .size(18)
///   .weight(material.FontWeight.bold)
///   .align(material.TextAlign.center);
/// ```
class Text extends material.StatelessWidget {
  final String data;
  final material.TextStyle? _style;
  final material.TextAlign? _textAlign;
  final material.TextDirection? _textDirection;
  final bool? _softWrap;
  final material.TextOverflow? _overflow;
  final TextScaler? _textScaleFactor;
  final int? _maxLines;
  final String? _semanticsLabel;

  /// Creates a declarative [Text] widget.
  ///
  /// Parameters:
  /// - [data]: The string to display.
  /// - [style]: Optional [TextStyle] for font, color, and weight.
  /// - [textAlign]: Alignment of the text horizontally.
  /// - [maxLines]: Limits how many lines of text can appear.
  ///
  /// Example:
  /// ```dart
  /// Text('Welcome!', style: TextStyle(fontSize: 18, color: Colors.black));
  /// ```
  const Text(
    this.data, {
    super.key,
    material.TextStyle? style,
    material.TextAlign? textAlign,
    material.TextDirection? textDirection,
    bool? softWrap,
    material.TextOverflow? overflow,
    TextScaler? textScaleFactor,
    int? maxLines,
    String? semanticsLabel,
  })  : _style = style,
        _textAlign = textAlign,
        _textDirection = textDirection,
        _softWrap = softWrap,
        _overflow = overflow,
        _textScaleFactor = textScaleFactor,
        _maxLines = maxLines,
        _semanticsLabel = semanticsLabel;

  @override
  material.Widget build(material.BuildContext context) {
    return material.Text(
      data,
      key: key,
      style: _style,
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaler: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }
}

// MARK: - Extension

/// Provides **chainable style modifiers** for the declarative [Text] widget.
///
/// These modifiers make text styling composable and expressive.
///
/// Example:
/// ```dart
/// Text('Declarative')
///   .color(material.Colors.red)
///   .size(20)
///   .weight(material.FontWeight.w600)
///   .italic()
///   .align(material.TextAlign.center);
/// ```
extension TextExtension on Text {
  /// Sets the text color.
  Text color(material.Color color) {
    return Text(
      data,
      key: key,
      style: (_style ?? const TextStyle()).copyWith(color: color),
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Sets the font size.
  Text size(double size) {
    return Text(
      data,
      key: key,
      style: (_style ?? const TextStyle()).copyWith(fontSize: size),
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Sets the font weight.
  Text weight(material.FontWeight weight) {
    return Text(
      data,
      key: key,
      style: (_style ?? const TextStyle()).copyWith(fontWeight: weight),
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Applies italic styling to the text.
  Text italic() {
    return Text(
      data,
      key: key,
      style:
          (_style ?? const TextStyle()).copyWith(fontStyle: FontStyle.italic),
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Applies underline decoration to the text.
  Text underline({material.Color? color, double? thickness}) {
    return Text(
      data,
      key: key,
      style: (_style ?? const TextStyle()).copyWith(
        decoration: TextDecoration.underline,
        decorationColor: color,
        decorationThickness: thickness,
      ),
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Applies strikethrough decoration to the text.
  Text lineThrough({material.Color? color, double? thickness}) {
    return Text(
      data,
      key: key,
      style: (_style ?? const TextStyle()).copyWith(
        decoration: TextDecoration.lineThrough,
        decorationColor: color,
        decorationThickness: thickness,
      ),
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Changes text alignment.
  Text align(material.TextAlign alignment) {
    return Text(
      data,
      key: key,
      style: _style,
      textAlign: alignment,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Limits text to a maximum number of lines.
  Text maxLines(int count) {
    return Text(
      data,
      key: key,
      style: _style,
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: count,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Sets how overflowing text is handled.
  ///
  /// Example:
  /// ```dart
  /// Text('Very long text').overflow(material.TextOverflow.ellipsis);
  /// ```
  Text overflow(material.TextOverflow overflow) {
    return Text(
      data,
      key: key,
      style: _style,
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Sets the text scale factor.
  Text scale(TextScaler factor) {
    return Text(
      data,
      key: key,
      style: _style,
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: _softWrap,
      overflow: _overflow,
      textScaleFactor: factor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }

  /// Sets whether text should wrap when reaching the end of a line.
  Text wrap(bool enabled) {
    return Text(
      data,
      key: key,
      style: _style,
      textAlign: _textAlign,
      textDirection: _textDirection,
      softWrap: enabled,
      overflow: _overflow,
      textScaleFactor: _textScaleFactor,
      maxLines: _maxLines,
      semanticsLabel: _semanticsLabel,
    );
  }
}

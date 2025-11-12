// ------------------------------------------------------------ //
//  when.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //


import 'package:flutter/material.dart' as material;

/// A declarative conditional widget that renders its child only when
/// a given [condition] is true — similar to SwiftUI’s `if` view builder.
///
/// This makes conditional rendering more composable and readable:
///
/// Example:
/// ```dart
/// When(condition: isLoggedIn)
///   .then(
///     Container(Text('Welcome back!'))
///       .backgroundColor(Colors.green)
///   )
///   .otherwise(
///     Container(Text('Please log in'))
///       .backgroundColor(Colors.red)
///   );
/// ```
///
/// Works perfectly with other DeclarUI widgets and modifiers.
class When extends material.StatelessWidget {
  final bool _condition;
  final material.Widget? _thenChild;
  final material.Widget? _elseChild;

  /// Creates a conditional [When] widget.
  ///
  /// The [condition] controls whether the `.then()` or `.otherwise()` child
  /// will be displayed.
  const When({
    super.key,
    required bool condition,
    material.Widget? then,
    material.Widget? otherwise,
  })  : _condition = condition,
        _thenChild = then,
        _elseChild = otherwise;

  @override
  material.Widget build(material.BuildContext context) {
    if (_condition) {
      return _thenChild ?? const material.SizedBox.shrink();
    } else {
      return _elseChild ?? const material.SizedBox.shrink();
    }
  }
}

// MARK: - Extension

/// Provides fluent, composable syntax for the [When] widget.
///
/// Example:
/// ```dart
/// When(condition: isDarkMode)
///   .then(Container(Text('Dark Mode')))
///   .otherwise(Container(Text('Light Mode')));
/// ```
extension WhenExtension on When {
  /// Defines the widget to render when the condition is true.
  When then(material.Widget child) {
    return When(
      key: key,
      condition: _condition,
      then: child,
      otherwise: _elseChild,
    );
  }

  /// Defines the widget to render when the condition is false.
  When otherwise(material.Widget child) {
    return When(
      key: key,
      condition: _condition,
      then: _thenChild,
      otherwise: child,
    );
  }
}

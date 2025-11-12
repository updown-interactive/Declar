// ------------------------------------------------------------ //
//  scaffold.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

import 'package:declar_ui/declar_ui.dart';
import 'package:flutter/material.dart' as material;

/// A declarative wrapper around Flutter’s [Scaffold] widget that supports
/// composable, chainable syntax — inspired by SwiftUI.
///
/// It allows you to express app structure more **readably and fluently**, 
/// combining body, app bar, floating buttons, drawers, and more 
/// in a single declarative expression.
///
/// Example:
/// ```dart
/// Scaffold()
///   .body(
///     Center(Text('Hello DeclarUI!'))
///   )
///   .backgroundColor(Colors.grey[100])
///   .floatingAction(
///     FloatingActionButton(onPressed: () {})
///   );
/// ```
class Scaffold extends material.StatelessWidget {
  final material.Widget? _body;
  final material.PreferredSizeWidget? _appBar;
  final material.Widget? _floatingActionButton;
  final material.FloatingActionButtonLocation? _floatingActionButtonLocation;
  final material.FloatingActionButtonAnimator? _floatingActionButtonAnimator;
  final material.Widget? _drawer;
  final material.Widget? _endDrawer;
  final material.Color? _backgroundColor;
  final material.Widget? _bottomNavigationBar;
  final material.Widget? _bottomSheet;
  final bool _resizeToAvoidBottomInset;
  final bool _extendBody;
  final bool _extendBodyBehindAppBar;

  /// Creates a declarative [Scaffold].
  ///
  /// Use the chainable extensions like `.body()`, `.appBar()`, `.floatingAction()`, 
  /// `.backgroundColor()`, etc., to compose a UI structure fluently.
  const Scaffold({
    super.key,
    material.Widget? body,
    material.PreferredSizeWidget? appBar,
    material.Widget? floatingActionButton,
    material.FloatingActionButtonLocation? floatingActionButtonLocation,
    material.FloatingActionButtonAnimator? floatingActionButtonAnimator,
    material.Widget? drawer,
    material.Widget? endDrawer,
    material.Color? backgroundColor,
    material.Widget? bottomNavigationBar,
    material.Widget? bottomSheet,
    material.Clip clipBehavior = material.Clip.none,
    bool resizeToAvoidBottomInset = true,
    bool extendBody = false,
    bool extendBodyBehindAppBar = false,
  })  : _body = body,
        _appBar = appBar,
        _floatingActionButton = floatingActionButton,
        _floatingActionButtonLocation = floatingActionButtonLocation,
        _floatingActionButtonAnimator = floatingActionButtonAnimator,
        _drawer = drawer,
        _endDrawer = endDrawer,
        _backgroundColor = backgroundColor,
        _bottomNavigationBar = bottomNavigationBar,
        _bottomSheet = bottomSheet,
        _resizeToAvoidBottomInset = resizeToAvoidBottomInset,
        _extendBody = extendBody,
        _extendBodyBehindAppBar = extendBodyBehindAppBar;

  @override
  material.Widget build(material.BuildContext context) {
    return material.Scaffold(
      key: key,
      appBar: _appBar,
      body: _body,
      floatingActionButton: _floatingActionButton,
      floatingActionButtonLocation: _floatingActionButtonLocation,
      floatingActionButtonAnimator: _floatingActionButtonAnimator,
      drawer: _drawer,
      endDrawer: _endDrawer,
      backgroundColor: _backgroundColor,
      bottomNavigationBar: _bottomNavigationBar,
      bottomSheet: _bottomSheet,
      resizeToAvoidBottomInset: _resizeToAvoidBottomInset,
      extendBody: _extendBody,
      extendBodyBehindAppBar: _extendBodyBehindAppBar,
    );
  }
}

// MARK: - Extension

/// Provides expressive, chainable modifiers for the [Scaffold] widget.
///
/// These extensions mirror Flutter’s `Scaffold` properties in a declarative,
/// fluent way.
///
/// Example:
/// ```dart
/// Scaffold()
///   .body(Center(Text('Hello')))
///   .appBar(AppBar(title: Text('DeclarUI')))
///   .backgroundColor(Colors.white);
/// ```
extension ScaffoldExtension on Scaffold {
  /// Sets the main [body] of the Scaffold.
  Scaffold body(material.Widget? body) {
    return Scaffold(
      key: key,
      appBar: _appBar,
      floatingActionButton: _floatingActionButton,
      floatingActionButtonLocation: _floatingActionButtonLocation,
      floatingActionButtonAnimator: _floatingActionButtonAnimator,
      drawer: _drawer,
      endDrawer: _endDrawer,
      backgroundColor: _backgroundColor,
      bottomNavigationBar: _bottomNavigationBar,
      bottomSheet: _bottomSheet,
      resizeToAvoidBottomInset: _resizeToAvoidBottomInset,
      extendBody: _extendBody,
      extendBodyBehindAppBar: _extendBodyBehindAppBar,
      body: body,
    );
  }

  /// Sets the [AppBar] of the Scaffold.
  Scaffold appBar(material.PreferredSizeWidget? appBar) {
    return Scaffold(
      key: key,
      appBar: appBar,
      body: _body,
      floatingActionButton: _floatingActionButton,
      floatingActionButtonLocation: _floatingActionButtonLocation,
      floatingActionButtonAnimator: _floatingActionButtonAnimator,
      drawer: _drawer,
      endDrawer: _endDrawer,
      backgroundColor: _backgroundColor,
      bottomNavigationBar: _bottomNavigationBar,
      bottomSheet: _bottomSheet,
      resizeToAvoidBottomInset: _resizeToAvoidBottomInset,
      extendBody: _extendBody,
      extendBodyBehindAppBar: _extendBodyBehindAppBar,
    );
  }

  /// Sets a [FloatingActionButton] for the Scaffold.
  Scaffold floatingAction(material.Widget? button) {
    return Scaffold(
      key: key,
      appBar: _appBar,
      body: _body,
      floatingActionButton: button,
      floatingActionButtonLocation: _floatingActionButtonLocation,
      floatingActionButtonAnimator: _floatingActionButtonAnimator,
      drawer: _drawer,
      endDrawer: _endDrawer,
      backgroundColor: _backgroundColor,
      bottomNavigationBar: _bottomNavigationBar,
      bottomSheet: _bottomSheet,
      resizeToAvoidBottomInset: _resizeToAvoidBottomInset,
      extendBody: _extendBody,
      extendBodyBehindAppBar: _extendBodyBehindAppBar,
    );
  }

  /// Sets the background color of the Scaffold.
  Scaffold backgroundColor(material.Color? color) {
    return Scaffold(
      key: key,
      appBar: _appBar,
      body: _body,
      floatingActionButton: _floatingActionButton,
      floatingActionButtonLocation: _floatingActionButtonLocation,
      floatingActionButtonAnimator: _floatingActionButtonAnimator,
      drawer: _drawer,
      endDrawer: _endDrawer,
      backgroundColor: color,
      bottomNavigationBar: _bottomNavigationBar,
      bottomSheet: _bottomSheet,
      resizeToAvoidBottomInset: _resizeToAvoidBottomInset,
      extendBody: _extendBody,
      extendBodyBehindAppBar: _extendBodyBehindAppBar,
    );
  }

  /// Sets a [Drawer] for the Scaffold.
  Scaffold drawer(material.Widget? drawer) {
    return Scaffold(
      key: key,
      appBar: _appBar,
      body: _body,
      floatingActionButton: _floatingActionButton,
      floatingActionButtonLocation: _floatingActionButtonLocation,
      floatingActionButtonAnimator: _floatingActionButtonAnimator,
      drawer: drawer,
      endDrawer: _endDrawer,
      backgroundColor: _backgroundColor,
      bottomNavigationBar: _bottomNavigationBar,
      bottomSheet: _bottomSheet,
      resizeToAvoidBottomInset: _resizeToAvoidBottomInset,
      extendBody: _extendBody,
      extendBodyBehindAppBar: _extendBodyBehindAppBar,
    );
  }

  /// Sets whether the Scaffold extends its body behind the app bar.
  Scaffold extendBehindAppBar(bool value) {
    return Scaffold(
      key: key,
      appBar: _appBar,
      body: _body,
      floatingActionButton: _floatingActionButton,
      floatingActionButtonLocation: _floatingActionButtonLocation,
      floatingActionButtonAnimator: _floatingActionButtonAnimator,
      drawer: _drawer,
      endDrawer: _endDrawer,
      backgroundColor: _backgroundColor,
      bottomNavigationBar: _bottomNavigationBar,
      bottomSheet: _bottomSheet,
      resizeToAvoidBottomInset: _resizeToAvoidBottomInset,
      extendBody: _extendBody,
      extendBodyBehindAppBar: value,
    );
  }
}

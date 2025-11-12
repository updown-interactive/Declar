// ------------------------------------------------------------ //
//  material_app.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

import 'package:declar_ui/declar_ui.dart';
import 'package:flutter/material.dart' as material;

/// A declarative wrapper around Flutter’s [MaterialApp] widget that supports
/// **fluent-style modifiers** for configuration.
///
/// This allows you to express app-level configuration declaratively,
/// similar to SwiftUI’s `App` or Compose’s `MaterialTheme`.
///
/// Example:
/// ```dart
/// MaterialApp()
///   .title('Declar UI')
///   .theme(ThemeData(primarySwatch: Colors.indigo))
///   .home(const HomePage());
/// ```
class MaterialApp extends material.StatelessWidget {
  final String? _title;
  final material.ThemeData? _theme;
  final material.ThemeData? _darkTheme;
  final material.Widget? _home;
  final Map<String, material.WidgetBuilder>? _routes;
  final material.RouteFactory? _onGenerateRoute;
  final material.RouteFactory? _onUnknownRoute;
  final material.Locale? _locale;
  final Iterable<material.LocalizationsDelegate<dynamic>>?
  _localizationsDelegates;
  final Iterable<material.Locale>? _supportedLocales;
  final material.TransitionBuilder? _builder;
  final bool _debugShowCheckedModeBanner;
  final material.GlobalKey<material.NavigatorState>? _navigatorKey;

  /// Creates a declarative [MaterialApp].
  ///
  /// The constructor sets default Flutter behavior,
  /// but all properties can be modified through extension methods.
  const MaterialApp({
    super.key,
    String? title,
    material.ThemeData? theme,
    material.ThemeData? darkTheme,
    material.Widget? home,
    Map<String, material.WidgetBuilder>? routes,
    material.RouteFactory? onGenerateRoute,
    material.RouteFactory? onUnknownRoute,
    material.Locale? locale,
    Iterable<material.LocalizationsDelegate<dynamic>>? localizationsDelegates,
    Iterable<material.Locale>? supportedLocales,
    material.TransitionBuilder? builder,
    bool debugShowCheckedModeBanner = true,
    material.GlobalKey<material.NavigatorState>? navigatorKey,
  }) : _title = title,
       _theme = theme,
       _darkTheme = darkTheme,
       _home = home,
       _routes = routes,
       _onGenerateRoute = onGenerateRoute,
       _onUnknownRoute = onUnknownRoute,
       _locale = locale,
       _localizationsDelegates = localizationsDelegates,
       _supportedLocales = supportedLocales,
       _builder = builder,
       _debugShowCheckedModeBanner = debugShowCheckedModeBanner,
       _navigatorKey = navigatorKey;

  @override
  material.Widget build(material.BuildContext context) {
    return material.MaterialApp(
      key: key,
      title: _title ?? '',
      theme: _theme,
      darkTheme: _darkTheme,
      home: _home,
      routes: _routes ?? const {},
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: _locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales:
          _supportedLocales ?? const [material.Locale('en', 'US')],
      builder: _builder,
      debugShowCheckedModeBanner: _debugShowCheckedModeBanner,
      navigatorKey: _navigatorKey,
    );
  }
}

// MARK: - Extension

/// Provides **chainable configuration modifiers** for the declarative [MaterialApp].
///
/// Each method returns a new [MaterialApp] with the modified property,
/// enabling a clean, composable syntax.
///
/// Example:
/// ```dart
/// MaterialApp()
///   .title('Declar UI')
///   .theme(ThemeData(primarySwatch: Colors.deepPurple))
///   .home(HomePage());
/// ```
extension MaterialAppExtension on MaterialApp {
  /// Sets the title of the app (used by Android/iOS task switchers).
  MaterialApp title(String title) {
    return MaterialApp(
      key: key,
      title: title,
      theme: _theme,
      darkTheme: _darkTheme,
      home: _home,
      routes: _routes,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: _locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      builder: _builder,
      debugShowCheckedModeBanner: _debugShowCheckedModeBanner,
      navigatorKey: _navigatorKey,
    );
  }

  /// Sets the light theme for the app.
  MaterialApp theme(ThemeData theme) {
    return MaterialApp(
      key: key,
      title: _title,
      theme: theme,
      darkTheme: _darkTheme,
      home: _home,
      routes: _routes,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: _locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      builder: _builder,
      debugShowCheckedModeBanner: _debugShowCheckedModeBanner,
      navigatorKey: _navigatorKey,
    );
  }

  /// Sets the dark theme for the app.
  MaterialApp darkTheme(ThemeData theme) {
    return MaterialApp(
      key: key,
      title: _title,
      theme: _theme,
      darkTheme: theme,
      home: _home,
      routes: _routes,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: _locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      builder: _builder,
      debugShowCheckedModeBanner: _debugShowCheckedModeBanner,
      navigatorKey: _navigatorKey,
    );
  }

  /// Sets the home screen widget.
  MaterialApp home(Widget home) {
    return MaterialApp(
      key: key,
      title: _title,
      theme: _theme,
      darkTheme: _darkTheme,
      home: home,
      routes: _routes,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: _locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      builder: _builder,
      debugShowCheckedModeBanner: _debugShowCheckedModeBanner,
      navigatorKey: _navigatorKey,
    );
  }

  /// Adds named routes to the app.
  MaterialApp routes(Map<String, WidgetBuilder> routes) {
    return MaterialApp(
      key: key,
      title: _title,
      theme: _theme,
      darkTheme: _darkTheme,
      home: _home,
      routes: routes,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: _locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      builder: _builder,
      debugShowCheckedModeBanner: _debugShowCheckedModeBanner,
      navigatorKey: _navigatorKey,
    );
  }

  /// Enables or disables the “debug” banner in the corner.
  MaterialApp debugBanner(bool show) {
    return MaterialApp(
      key: key,
      title: _title,
      theme: _theme,
      darkTheme: _darkTheme,
      home: _home,
      routes: _routes,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: _locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      builder: _builder,
      debugShowCheckedModeBanner: show,
      navigatorKey: _navigatorKey,
    );
  }

  /// Sets the app’s locale.
  MaterialApp locale(Locale locale) {
    return MaterialApp(
      key: key,
      title: _title,
      theme: _theme,
      darkTheme: _darkTheme,
      home: _home,
      routes: _routes,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      builder: _builder,
      debugShowCheckedModeBanner: _debugShowCheckedModeBanner,
      navigatorKey: _navigatorKey,
    );
  }

  /// Defines a builder for custom transitions or wrappers.
  MaterialApp builder(TransitionBuilder builder) {
    return MaterialApp(
      key: key,
      title: _title,
      theme: _theme,
      darkTheme: _darkTheme,
      home: _home,
      routes: _routes,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: _locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      builder: builder,
      debugShowCheckedModeBanner: _debugShowCheckedModeBanner,
      navigatorKey: _navigatorKey,
    );
  }

  /// Sets a custom [NavigatorState] key for advanced navigation control.
  MaterialApp navigator(GlobalKey<NavigatorState> keyValue) {
    return MaterialApp(
      key: key,
      title: _title,
      theme: _theme,
      darkTheme: _darkTheme,
      home: _home,
      routes: _routes,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: _onUnknownRoute,
      locale: _locale,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      builder: _builder,
      debugShowCheckedModeBanner: _debugShowCheckedModeBanner,
      navigatorKey: keyValue,
    );
  }
}



import 'package:declar_ui/declar_ui.dart';
import 'package:example/example_ui.dart';

void main() {
  runApp(MyApp());
}


Widget MyApp() => Declar(
  (context) => MaterialApp(
    home: ExampleUI(),
  ),
);
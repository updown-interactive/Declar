// ------------------------------------------------------------ //
//  example_ui.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //


import 'package:declar_ui/declar_ui.dart';

Widget ExampleUI() => Declar(
  (context) => Scaffold(
    body: Column([
      Text("Hello World")
      .size(50)
      .color(Colors.red)
      .weight(FontWeight.bold)
      .italic()
    ])
    .mainAlign(MainAxisAlignment.center)
    .crossAlign(CrossAxisAlignment.center)
    .frame(
      width: double.infinity
    )
  ) ,
);
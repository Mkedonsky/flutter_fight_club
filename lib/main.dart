import 'package:material_ui/material_ui.dart';
import 'package:flutter_fight_club/pages/main_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: "PressStart2P"),
      home: MainPage(),
    );
  }
}

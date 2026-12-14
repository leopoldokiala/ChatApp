import 'package:flutter/material.dart';

import './screens/loading_screen.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoadingScreen(),
      theme: ThemeData(
        appBarTheme: AppBarThemeData(
          centerTitle: true,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    ),
  );
}

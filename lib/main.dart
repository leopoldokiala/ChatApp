import 'package:flutter/material.dart';

import './screens/auth_screen.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthScreen(),
      theme: ThemeData(
        appBarTheme: AppBarThemeData(
          centerTitle: true,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    ),
  );
}

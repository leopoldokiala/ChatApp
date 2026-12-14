import 'package:flutter/material.dart';

import './screens/chat_screen.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
      theme: ThemeData(
        appBarTheme: AppBarThemeData(
          centerTitle: true,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    ),
  );
}

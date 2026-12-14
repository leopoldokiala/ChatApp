import 'package:flutter/material.dart';

import '../components/auth_form.dart';
import '../theme/app_colors.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.purple,
      body: Center(child: SingleChildScrollView(child: AuthForm())),
    );
  }
}

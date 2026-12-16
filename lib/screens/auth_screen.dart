import 'package:flutter/material.dart';

import '../model/auth_form_data.dart';

import '../components/auth_form.dart';
import '../theme/app_colors.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLoading = false;
  void _handleSubmit(AuthFormData formData) {
    setState(() => isLoading = true);
    debugPrint('AuthScreen...');
    debugPrint(formData.name);
    debugPrint(formData.email);

    //setState(() => isLoading= false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.purple,
      body: Stack(
        children: [
          Center(
            child: SingleChildScrollView(
              child: AuthForm(onSubmit: _handleSubmit),
            ),
          ),

          if (isLoading)
            Container(
              decoration: BoxDecoration(color: Color.fromRGBO(0, 0, 0, 0.5)),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}

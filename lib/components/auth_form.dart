import 'dart:io';

import 'package:flutter/material.dart';

import '../core/model/auth_form_data.dart';
import '../theme/app_colors.dart';
import '../components/user_image_picker.dart';

class AuthForm extends StatefulWidget {
  final void Function(AuthFormData) onSubmit;
  const AuthForm({super.key, required this.onSubmit});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formKey = GlobalKey<FormState>();
  final _formData = AuthFormData();

  void _handleImagePick(File image) {
    _formData.image = image;
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(backgroundColor: AppColors.errorColor, content: Text(msg)),
    );
  }

  void _submit() {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) return;

    if (_formData.image == null && _formData.isSignup) {
      return _showError('Imagem não selecionada!');
    }

    widget.onSubmit(_formData);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              if (_formData.isSignup)
                UserImagePicker(onImagePick: _handleImagePick),
              if (_formData.isSignup)
                TextFormField(
                  key: ValueKey('name'),
                  initialValue: _formData.name,
                  onChanged: (name) => _formData.name = name,
                  decoration: InputDecoration(
                    label: Text('Nome'),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.purple),
                    ),
                  ),
                  validator: (newName) {
                    final name = newName ?? '';
                    if (name.isEmpty) {
                      return 'O nome não pode ser vazio!';
                    }
                    if (name.trim().length < 5) {
                      return 'Nome não pode ter menos de 5 dígitos';
                    }
                    return null;
                  },
                ),
              TextFormField(
                key: ValueKey('email'),
                initialValue: _formData.email,
                onChanged: (email) => _formData.email = email,
                decoration: InputDecoration(
                  label: Text('Email'),

                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.purple),
                  ),
                ),
                validator: (newemail) {
                  final email = newemail ?? '';
                  if (email.isEmpty) {
                    return 'O Email não foi informado';
                  }
                  if (!email.contains('@')) {
                    return 'Email precisa de @';
                  }
                  return null;
                },
              ),
              TextFormField(
                key: ValueKey('password'),
                initialValue: _formData.password,
                onChanged: (password) => _formData.password = password,
                decoration: InputDecoration(
                  label: Text('Senha'),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.purple),
                  ),
                ),
                validator: (newPassword) {
                  final password = newPassword ?? '';
                  if (password.isEmpty) {
                    return 'Informe uma senha';
                  }
                  if (password.length <= 5) {
                    return 'Senha deve ter mais de 5 dígitos';
                  }
                  return null;
                },
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: _submit,
                child: Text(_formData.isLogin ? 'Entrar' : 'Cadastrar-se'),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _formData.toggleAuthModel();
                  });
                },
                child: Text(
                  _formData.isLogin
                      ? 'Criar uma nova conta'
                      : 'Já tem uma conta?',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

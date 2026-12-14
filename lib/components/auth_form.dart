import 'package:flutter/material.dart';

class AuthForm extends StatelessWidget {
  const AuthForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          child: Column(
            children: [
              TextFormField(decoration: InputDecoration(label: Text('Nome'))),
              TextFormField(decoration: InputDecoration(label: Text('Email'))),
              TextFormField(decoration: InputDecoration(label: Text('Senha'))),
              SizedBox(height: 12),
              ElevatedButton(onPressed: () {}, child: Text('Entrar')),
              ElevatedButton(
                onPressed: () {},
                child: Text('Criar uma nova conta?'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

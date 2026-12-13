import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:udomime/providers/auth_provider.dart';

import '../../services/my_validators.dart';
import 'auth_widgets.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const routeName = '/register';
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _repeatPassword = TextEditingController();
  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _repeatPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
    title: 'Napravi nalog',
    subtitle: 'Pridružite se zajednici koja pomaže ljubimcima.',
    footer: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Već imate nalog?'),
        TextButton(
          onPressed: () => Navigator.pushNamed(context, LoginScreen.routeName),
          child: const Text('Prijavite se'),
        ),
      ],
    ),
    form: Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            validator: MyValidators.validateName,
            decoration: const InputDecoration(
              labelText: 'Ime i prezime',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            validator: MyValidators.validateEmail,
            decoration: const InputDecoration(
              labelText: 'Imejl adresa',
              prefixIcon: Icon(Icons.email_outlined),
            ),
          ),
          const SizedBox(height: 14),
          PasswordField(
            controller: _password,
            label: 'Lozinka',
            validator: MyValidators.validatePassword,
          ),
          const SizedBox(height: 14),
          PasswordField(
            controller: _repeatPassword,
            label: 'Ponovite lozinku',
            validator: (value) =>
                MyValidators.validateRepeatPassword(value, _password.text),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              if (!_formKey.currentState!.validate()) return;

              context.read<AuthProvider>().register(
                name: _name.text,
                email: _email.text,
                password: _password.text,
              );

              if (!context.mounted) return;

              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 13),
              child: Text('Registruj se'),
            ),
          ),
        ],
      ),
    ),
  );
}

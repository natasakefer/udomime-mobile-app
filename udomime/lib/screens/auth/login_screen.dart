import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:udomime/providers/auth_provider.dart';

import '../../services/my_validators.dart';
import 'auth_widgets.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const routeName = '/login';
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
    title: 'Dobro došli nazad',
    subtitle: 'Prijavite se na svoj UdomiMe nalog.',
    footer: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Nemate nalog?'),
        TextButton(
          onPressed: () =>
              Navigator.pushNamed(context, RegisterScreen.routeName),
          child: const Text('Registrujte se'),
        ),
      ],
    ),
    form: Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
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
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, ForgotPasswordScreen.routeName),
              child: const Text('Zaboravili ste lozinku?'),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () {
              if (!_formKey.currentState!.validate()) return;

              final success = context.read<AuthProvider>().login(
                email: _email.text,
                password: _password.text,
              );

              if (!context.mounted) return;

              if (success) {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pogrešan imejl ili lozinka.')),
                );
              }
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 13),
              child: Text('Prijavi se'),
            ),
          ),
        ],
      ),
    ),
  );
}

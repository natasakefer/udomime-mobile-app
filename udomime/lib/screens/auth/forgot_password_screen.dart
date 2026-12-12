import 'package:flutter/material.dart';

import '../../services/my_validators.dart';
import 'auth_widgets.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  static const routeName = '/forgot-password';
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
    title: 'Obnova lozinke',
    subtitle: 'Unesite imejl adresu povezanu sa nalogom.',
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
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Nije dostupno.',
                    ),
                  ),
                );
              }
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 13),
              child: Text('Pošalji uputstvo'),
            ),
          ),
        ],
      ),
    ),
  );
}

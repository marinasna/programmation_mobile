import 'package:cours_01/login/bouton_continuer.dart';
import 'package:cours_01/res/colors.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Log In or Sign Up',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: BoutonContinuer(
          onPressed: () {
            // a definir
          },
        ),
      ),
    );
  }
}

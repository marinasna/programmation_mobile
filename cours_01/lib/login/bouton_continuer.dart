import 'package:flutter/material.dart';

class BoutonContinuer extends StatelessWidget {
  final VoidCallback? onPressed;

  const BoutonContinuer({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        textStyle: const TextStyle(fontSize: 16),
        backgroundColor: Colors.teal,
      ),
      child: Text('Continuer', style: TextStyle(color: Colors.white)),
    );
  }
}

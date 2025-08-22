import 'package:flutter/material.dart';
import '../tutor/register_provider_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tuition Hub')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterProviderScreen()));
          },
          child: const Text('Register as Provider'),
        ),
      ),
    );
  }
}

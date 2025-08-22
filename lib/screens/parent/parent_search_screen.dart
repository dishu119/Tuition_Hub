import 'package:flutter/material.dart';
//import 'search_tuition_screen.dart';

class ParentSearchScreen extends StatelessWidget {
  const ParentSearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Parent Home")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/search'),
          child: const Text("Search for Tutors"),
        ),
      ),
    );
  }
}

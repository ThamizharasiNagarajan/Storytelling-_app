import 'package:flutter/material.dart';

class PassPlaySetupPage extends StatelessWidget {
  const PassPlaySetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pass & Play Setup")),
      body: const Center(
        child: Text("This is the Pass & Play setup page."),
      ),
    );
  }
}

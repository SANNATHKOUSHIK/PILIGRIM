
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // App logo and spiritual art
            const Icon(Icons.ac_unit, size: 100, color: Colors.orange), // Placeholder for logo
            const SizedBox(height: 20),
            const Text(
              'Piligrim',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 50),

            // Language selection
            const Text('Select Language'),
            DropdownButton<String>(
              items: <String>['English', 'Hindi', 'Tamil', 'Telugu']
                  .map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (_) {},
            ),
            const SizedBox(height: 30),

            // Quick tour/highlights
            ElevatedButton(
              onPressed: () {
                // TODO: Implement quick tour
              },
              child: const Text('Quick Tour'),
            ),
            const SizedBox(height: 20),

            // Login/Sign-up
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/home');
              },
              child: const Text('Continue as Guest'),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: () {
                    // TODO: Implement Login
                  },
                  child: const Text('Login'),
                ),
                const Text('/'),
                TextButton(
                  onPressed: () {
                    // TODO: Implement Sign-up
                  },
                  child: const Text('Sign Up'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

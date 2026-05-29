import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp()); // Entry point: launches the app
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 2 Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), // Sets the app color theme
      ),
      home: const LoginPage(), // Sets LoginPage as the first screen
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState(); // Links widget to its state class
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _loginController = TextEditingController(); // Reads text from the login name field
  final TextEditingController _passwordController = TextEditingController(); // Reads text from the password field

  String imageSource = 'assets/images/question_mark.png'; // Holds the current image path, starts with question mark

  void _onLoginPressed() {
    String password = _passwordController.text; // Gets whatever the user typed in the password field

    setState(() {
      // setState triggers a UI rebuild after changing imageSource
      if (password == 'ASDF') {
        imageSource = 'assets/images/light_bulb.png'; // Correct password: show light bulb
      } else {
        imageSource = 'assets/images/stop_sign.png'; // Wrong password: show stop sign
      }
    });
  }

  @override
  void dispose() {
    _loginController.dispose(); // Frees memory used by the login controller
    _passwordController.dispose(); // Frees memory used by the password controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary, // Uses theme color for the app bar
        title: const Text('Lab 2 - Login Page'),
      ),
      body: Column(
        children: [

          // Padding wraps the TextField to add spacing around it
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _loginController, // Connects controller so we can read its value
              decoration: const InputDecoration(
                labelText: 'Login name', // Placeholder label shown inside the field
                border: OutlineInputBorder(), // Draws a box border around the field
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _passwordController,
              obscureText: true, // Hides typed characters so the password is not visible
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: _onLoginPressed, // Calls login logic when the button is tapped
              child: const Text('Login'),
            ),
          ),

          // Semantics provides a text description of the image for screen readers
          Semantics(
            label: imageSource == 'assets/images/question_mark.png'
                ? 'Question mark, please enter your password'
                : imageSource == 'assets/images/light_bulb.png'
                ? 'Light bulb, login successful'
                : 'Stop sign, incorrect password',
            child: Image.asset(
              imageSource, // Dynamically loads whichever image path is currently stored
              width: 300,
              height: 300,
            ),
          ),

        ],
      ),
    );
  }
}
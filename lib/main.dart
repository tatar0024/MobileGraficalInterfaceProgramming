// import flutter material widgets
import 'package:flutter/material.dart';
// import our second page so we can navigate to it
import 'profile_page.dart';
// import our repository class so we can load the data on app start
import 'user_repository.dart';

// this is the entry point of the app
void main() {
  runApp(const MyApp());
}

// root widget of the whole app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab06',
      // hide the debug banner to keep things clean
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}

// this is our login page, it is a StatefulWidget because the text fields change
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // controllers let us read what the user typed in the TextFields
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // one repository instance is created here on the first page
  // we load the data here because loading is async and this is
  // the very first page that opens when the app starts
  final UserRepository _userRepository = UserRepository();

  // hardcoded username and password as requested for this lab
  final String _correctUsername = 'admin';
  final String _correctPassword = '1234';

  @override
  void initState() {
    super.initState();
    // load the saved data as soon as the app starts
    // so it is ready by the time we go to the profile page
    _userRepository.loadData();
  }

  // this function checks the username and password
  void _login() {
    if (_usernameController.text == _correctUsername &&
        _passwordController.text == _correctPassword) {
      // password is correct, so go to the second page
      // we pass the repository and the login name to the next page
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfilePage(
            loginName: _usernameController.text,
            userRepository: _userRepository,
          ),
        ),
      );
    } else {
      // password is wrong, show a simple snackbar to tell the user
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Incorrect username or password')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Page')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // username text field
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            // password text field, hides the text with obscureText
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 20),
            // button to trigger the login check
            ElevatedButton(
              onPressed: _login,
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
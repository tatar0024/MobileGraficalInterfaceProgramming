// import flutter material widgets
import 'package:flutter/material.dart';
// import url_launcher so we can open phone, sms and email apps
import 'package:url_launcher/url_launcher.dart';
// import our repository class
import 'user_repository.dart';

// this is the second page of the app, called ProfilePage
class ProfilePage extends StatefulWidget {
  // the login name coming from the first page, used in the welcome message
  final String loginName;
  // the same repository instance from the first page, so the data
  // that was already loaded in initState() of the login page is reused here
  final UserRepository userRepository;

  const ProfilePage({
    super.key,
    required this.loginName,
    required this.userRepository,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // one controller for each of the four text fields
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // fill the text fields with the data that was already loaded
    // in the repository back on the first page
    _firstNameController.text = widget.userRepository.firstName;
    _lastNameController.text = widget.userRepository.lastName;
    _phoneController.text = widget.userRepository.phoneNumber;
    _emailController.text = widget.userRepository.email;

    // addListener calls our save function every time the text changes
    _firstNameController.addListener(_saveAllFields);
    _lastNameController.addListener(_saveAllFields);
    _phoneController.addListener(_saveAllFields);
    _emailController.addListener(_saveAllFields);

    // show the welcome back snackbar as soon as this page opens
    // we use addPostFrameCallback so the page is fully built before
    // we try to show a snackbar on it
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Welcome Back ${widget.loginName}')),
      );
    });
  }

  // this function copies the text field values into the repository
  // and then calls saveData() to write them to encrypted storage
  void _saveAllFields() {
    widget.userRepository.firstName = _firstNameController.text;
    widget.userRepository.lastName = _lastNameController.text;
    widget.userRepository.phoneNumber = _phoneController.text;
    widget.userRepository.email = _emailController.text;
    widget.userRepository.saveData();
  }

  // this function shows an alert dialog when a url type is not supported
  void _showNotSupportedDialog(String urlType) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Not Supported'),
          content: Text('$urlType is not supported on this device.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // generic helper that tries to launch a url, and shows the
  // alert dialog if the device cannot handle that kind of url
  Future<void> _launchUrl(String url, String urlType) async {
    final Uri uri = Uri.parse(url);
    // canLaunchUrl checks if the device has an app that supports this url
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      _showNotSupportedDialog(urlType);
    }
  }

  // opens the phone dialer with the number from the phone text field
  void _callPhone() {
    _launchUrl('tel:${_phoneController.text}', 'Phone calling');
  }

  // opens the sms app with the number from the phone text field
  void _sendSms() {
    _launchUrl('sms:${_phoneController.text}', 'SMS messaging');
  }

  // opens the email app with the address from the email text field
  void _sendEmail() {
    _launchUrl('mailto:${_emailController.text}', 'Email');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Page')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // text widget at the top showing the welcome message
            Text(
              'Welcome Back ${widget.loginName}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // first name field, simple, no buttons beside it
            TextField(
              controller: _firstNameController,
              decoration: const InputDecoration(labelText: 'First Name'),
            ),

            // last name field, simple, no buttons beside it
            TextField(
              controller: _lastNameController,
              decoration: const InputDecoration(labelText: 'Last Name'),
            ),
            const SizedBox(height: 10),

            // phone number field with telephone and sms buttons beside it
            // the TextField is wrapped in Flexible() so it does not crash
            // when placed in a Row together with fixed size buttons
            Row(
              children: [
                Flexible(
                  child: TextField(
                    controller: _phoneController,
                    decoration: const InputDecoration(labelText: 'Phone Number'),
                  ),
                ),
                // telephone button, launches the phone dialer
                ElevatedButton(
                  onPressed: _callPhone,
                  child: const Icon(Icons.phone),
                ),
                // sms button, launches the messaging app
                ElevatedButton(
                  onPressed: _sendSms,
                  child: const Icon(Icons.sms),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // email field with a mail button beside it
            // again the TextField is wrapped in Flexible() for the same reason
            Row(
              children: [
                Flexible(
                  child: TextField(
                    controller: _emailController,
                    decoration: const InputDecoration(labelText: 'Email Address'),
                  ),
                ),
                // mail button, launches the email app with mailto:
                ElevatedButton(
                  onPressed: _sendEmail,
                  child: const Icon(Icons.mail),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
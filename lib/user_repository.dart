// import the encrypted shared preferences package
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';

// this class stores all the user data for the profile page
// we use the repository pattern so the data and storage logic
// is separated from the UI (the pages)
class UserRepository {
  // create one encrypted shared preferences object to use everywhere
  final EncryptedSharedPreferences _prefs = EncryptedSharedPreferences();

  // these are the variables that hold the data for the TextFields
  String firstName = '';
  String lastName = '';
  String phoneNumber = '';
  String email = '';

  // loadData() reads the saved strings from EncryptedSharedPreferences
  // and puts them into our variables above
  // this is async because reading from storage takes time
  Future<void> loadData() async {
    // getString returns an empty string if the key was never saved before
    firstName = await _prefs.getString('firstName');
    lastName = await _prefs.getString('lastName');
    phoneNumber = await _prefs.getString('phoneNumber');
    email = await _prefs.getString('email');
  }

  // saveData() writes our current variables into EncryptedSharedPreferences
  // this is called every time a TextField changes
  Future<void> saveData() async {
    await _prefs.setString('firstName', firstName);
    await _prefs.setString('lastName', lastName);
    await _prefs.setString('phoneNumber', phoneNumber);
    await _prefs.setString('email', email);
  }
}
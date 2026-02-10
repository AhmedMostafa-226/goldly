import 'package:shared_preferences/shared_preferences.dart';

/// A utility class for managing authentication tokens in local storage.
/// This class uses SharedPreferences to persist the auth token across app sessions.
class ApiTokenSharedPreferance {
  /// The key used to store and retrieve the authentication token from SharedPreferences.
  /// Using a constant ensures consistency across all read/write operations.
  static const String _authTokenKey = "authTokenKey";

  /// Saves the authentication token to local storage.
  ///
  /// Parameters:
  ///   - token: The authentication token string to be saved
  ///
  /// This method is asynchronous because SharedPreferences operations involve
  /// reading from/writing to disk, which can take time.
  static Future<void> saveToken(String token) async {
    // Get an instance of SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    // Store the token using the predefined key
    await prefs.setString(_authTokenKey, token);
  }

  /// Retrieves the authentication token from local storage.
  ///
  /// Returns:
  ///   - String? : The stored token if it exists, null if no token is saved
  ///
  /// This is useful for checking if a user is logged in or for adding
  /// the token to API request headers.
  static Future<String?> getToken() async {
    // Get an instance of SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    // Retrieve and return the token (returns null if key doesn't exist)
    return prefs.getString(_authTokenKey);
  }

  /// Removes the authentication token from local storage.
  ///
  /// This is typically called during logout to clear the user's session.
  /// After calling this method, getToken() will return null.
  static Future<void> removeToken() async {
    // Get an instance of SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    // Remove the token entry from storage
    await prefs.remove(_authTokenKey);
  }
}

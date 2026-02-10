import 'package:goldly/core/networks/keys.dart';

/// A model class that represents error responses from the API.
/// This provides a structured way to handle and display errors to users.
class ApiErrorModel {
  /// The error message describing what went wrong.
  /// This is typically a human-readable description of the error.
  final String message;

  /// A brief error identifier or type.
  /// This might be something like "ValidationError", "Unauthorized", etc.
  final String error;

  /// The HTTP status code of the error response.
  /// Common examples: 400 (Bad Request), 401 (Unauthorized), 404 (Not Found), 500 (Server Error)
  final int statusCode;

  /// Constructor requiring all three error properties.
  /// Using 'required' ensures that every ApiErrorModel has complete error information.
  ApiErrorModel({
    required this.message,
    required this.statusCode,
    required this.error,
  });

  /// Factory constructor that creates an ApiErrorModel from JSON data.
  /// This is used to parse error responses from the API.
  ///
  /// Parameters:
  ///   - json: A Map containing the error data from the API response
  ///
  /// Returns:
  ///   - ApiErrorModel: A new instance populated with data from the JSON
  ///
  /// Example JSON structure:
  /// {
  ///   "message": "Invalid credentials",
  ///   "statusCode": 401,
  ///   "error": "Unauthorized"
  /// }
  factory ApiErrorModel.fromJson(Map<String, dynamic> json) {
    return ApiErrorModel(
      /// Extract the message using the key from KeyJson constants
      /// Provide a default value if the field is null or missing
      message: json[KeyJson.message] ?? 'An error occurred',

      /// Extract the status code
      /// Provide a default value of 0 if the field is null or missing
      statusCode: json[KeyJson.statusCode] ?? 0,

      /// Extract the error type/identifier
      /// Provide a default value if the field is null or missing
      error: json[KeyJson.error] ?? 'Unknown error',
    );
  }
}

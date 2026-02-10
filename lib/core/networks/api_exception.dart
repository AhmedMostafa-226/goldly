import 'package:dio/dio.dart';
import 'package:goldly/core/networks/api_error_model.dart';

/// Custom exception class for handling API errors.
/// This class wraps API error responses in a structured format that can be
/// caught and handled throughout the application.
class ApiException implements Exception {
  /// The structured error information from the API.
  /// This contains the message, error type, and status code.
  // ---------------------------------------------------------------------------------------------------------------------------//
  // Here I take an object from the ApiErrorModel to handle the JSON so that the error message is returned to me in JSON format.//
  // ---------------------------------------------------------------------------------------------------------------------------//
  final ApiErrorModel apiErrorModel;

  /// Constructor that requires an ApiErrorModel.
  /// This ensures every ApiException has detailed error information.
  // --------------------------------------------------------------------------------------------------//
  // This ensures that every ApiException contains a copy of the ApiErrorModel to handle the JSON file.//
  // --------------------------------------------------------------------------------------------------//
  ApiException({required this.apiErrorModel});

  /// Static method that converts Dio exceptions into ApiExceptions.
  /// This standardizes error handling across all API calls.
  ///
  /// Parameters:
  ///   - e: The DioException caught from a failed HTTP request
  ///
  /// This method throws an ApiException, so it should be called within a try-catch block.
  // -----------------------------------------------------------------//
  // This is the method that handles exceptions coming from the API.  //
  // -----------------------------------------------------------------//
  static void handleDioExceptions(DioException e) {
    /// Check if the server returned an error response with data
    // -------------------------------------------------------------//
    // Sometimes the server doesn't return a data error response,   //
    // so to avoid errors,                                          //
    // first make sure it returned a data error response.           //
    // -------------------------------------------------------------//
    if (e.response != null && e.response!.data != null) {
      // Server returned structured error data - parse it into our ApiErrorModel
      throw ApiException(
        apiErrorModel: ApiErrorModel.fromJson(e.response!.data),
      );
    } else {
      /// Network error or error without response data (e.g., no internet connection)
      /// Create a fallback error message based on the exception type
      throw ApiException(
        apiErrorModel: ApiErrorModel(
          // Get a user-friendly message based on the type of error
          // ----------------------------------------------------------------------//
          //  Here, if the server does not respond to the data error,              //
          //  it will use the _getErrorMessage function to send an error message.  //
          //  We created this function to prevent errors from occurring.           //
          // ----------------------------------------------------------------------//
          message: _getErrorMessage(e.type),

          /// Use 0 if no status code is available (network errors)
          statusCode: e.response?.statusCode ?? 0,

          // Use the Dio error message or a fallback
          error: e.message ?? 'Unknown error',
        ),
      );
    }
  }

  /// Private helper method that returns user-friendly error messages
  /// based on the type of Dio exception.
  ///
  /// Parameters:
  ///   - type: The DioExceptionType enum value
  ///
  /// Returns:
  ///   - String: A human-readable error message
  ///
  /// This helps provide clear feedback to users when network issues occur.
  static String _getErrorMessage(DioExceptionType type) {
    switch (type) {
      // The connection took too long to establish
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';

      // Sending the request took too long
      case DioExceptionType.sendTimeout:
        return 'Send timeout';

      // Waiting for the server response took too long
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout';

      // Could not connect to the server (no internet, server down, etc.)
      case DioExceptionType.connectionError:
        return 'No internet connection';

      // SSL/TLS certificate validation failed
      case DioExceptionType.badCertificate:
        return 'Bad certificate';

      // The request was manually cancelled
      case DioExceptionType.cancel:
        return 'Request cancelled';

      // An unknown error occurred
      case DioExceptionType.unknown:
        return 'Unknown error';

      // Fallback for any other error type
      default:
        return 'Something went wrong';
    }
  }
}

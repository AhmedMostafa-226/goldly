import 'package:dio/dio.dart';
import 'package:goldly/core/networks/api_exception.dart';
import 'package:goldly/core/networks/dio_consumer.dart';

/// A service class that provides methods for making HTTP requests.
/// This class acts as a wrapper around Dio, providing standardized error handling
/// and a clean interface for GET, POST, PATCH, and DELETE operations.
class ApiServices {
  /// Static instance of DioConsumer that's shared across all ApiServices instances.
  /// This ensures consistent configuration and interceptors for all API calls.
  static DioConsumer dioConsumer = DioConsumer();

  /// Performs a GET request to retrieve data from the server.
  ///
  /// Parameters:
  ///   - endPoint: The API endpoint path (e.g., "/users", "/posts/123")
  ///   - data: Optional request body data (rarely used in GET requests)
  ///   - queryParameters: Optional URL query parameters (e.g., {"page": 1, "limit": 10})
  ///
  /// Returns:
  ///   - dynamic: The response data from the server (usually a Map or List)
  ///
  /// Throws:
  ///   - ApiException: If the request fails for any reason
  ///
  /// Example usage:
  ///   final users = await apiServices.get('/users', queryParameters: {'page': 1});
  Future<dynamic> get(
    String endPoint, {
    Object? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      // Perform the GET request using the configured Dio instance
      final response = await dioConsumer.dio.get(
        endPoint,
        data: data,
        queryParameters: queryParameters,
      );
      // Return the response data on success
      return response.data;
    } on DioException catch (e) {
      // If a Dio error occurs, convert it to our standardized ApiException
      ApiException.handleDioExceptions(e);
    }
  }

  /// Performs a POST request to create new data on the server.
  ///
  /// Parameters:
  ///   - endPoint: The API endpoint path (e.g., "/users", "/login")
  ///   - data: The request body data to send to the server (e.g., user registration data)
  ///   - queryParameters: Optional URL query parameters
  ///
  /// Returns:
  ///   - dynamic: The response data from the server (often includes created resource)
  ///
  /// Throws:
  ///   - ApiException: If the request fails for any reason
  ///
  /// Example usage:
  ///   final newUser = await apiServices.post('/users', data: {'name': 'John', 'email': 'john@example.com'});
  Future<dynamic> post(
    String endPoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = false,
  }) async {
    try {
      // Perform the POST request using the configured Dio instance
      final response = await dioConsumer.dio.post(
        endPoint,
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
      );
      // Return the response data on success
      return response.data;
    } on DioException catch (e) {
      // If a Dio error occurs, convert it to our standardized ApiException
      ApiException.handleDioExceptions(e);
    }
  }

  /// Performs a PATCH request to partially update existing data on the server.
  ///
  /// Parameters:
  ///   - endPoint: The API endpoint path (e.g., "/users/123")
  ///   - data: The fields to update (only include fields that need to change)
  ///   - queryParameters: Optional URL query parameters
  ///
  /// Returns:
  ///   - dynamic: The response data from the server (often the updated resource)
  ///
  /// Throws:
  ///   - ApiException: If the request fails for any reason
  ///
  /// Example usage:
  ///   final updatedUser = await apiServices.patch('/users/123', data: {'name': 'Jane'});
  Future<dynamic> patch(
    String endPoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = false,
  }) async {
    try {
      // Perform the PATCH request using the configured Dio instance
      final response = await dioConsumer.dio.patch(
        endPoint,
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
      );
      // Return the response data on success
      return response.data;
    } on DioException catch (e) {
      // If a Dio error occurs, convert it to our standardized ApiException
      ApiException.handleDioExceptions(e);
    }
  }

  /// Performs a DELETE request to remove data from the server.
  ///
  /// Parameters:
  ///   - endPoint: The API endpoint path (e.g., "/users/123")
  ///   - data: Optional request body data (rarely used in DELETE requests)
  ///   - queryParameters: Optional URL query parameters
  ///
  /// Returns:
  ///   - dynamic: The response data from the server (often a success message)
  ///
  /// Throws:
  ///   - ApiException: If the request fails for any reason
  ///
  /// Example usage:
  ///   await apiServices.delete('/users/123');
  Future<dynamic> delete(
    String endPoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = false,
  }) async {
    try {
      // Perform the DELETE request using the configured Dio instance
      final response = await dioConsumer.dio.delete(
        endPoint,
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters,
      );
      // Return the response data on success
      return response.data;
    } on DioException catch (e) {
      // If a Dio error occurs, convert it to our standardized ApiException
      ApiException.handleDioExceptions(e);
    }
  }
}

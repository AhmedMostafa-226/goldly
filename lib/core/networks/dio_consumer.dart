import 'package:dio/dio.dart';
import 'package:goldly/core/networks/api_token_shared_preferance.dart';
import 'package:goldly/core/networks/keys.dart';

/// A wrapper class for the Dio HTTP client with pre-configured settings.
/// This class sets up the base URL and automatic authentication header injection.
class DioConsumer {
  /// The Dio instance configured with base URL from the EndPoint class.
  /// This is marked as private (_dio) to prevent direct access from outside this class.
  /// All HTTP requests will be made relative to the baseUrl.
  // --------------------------------------------------------------------------------------------- //
  //  to explain (  BaseOptions(baseUrl: EndPoint.baseUrl)  ) :                                    //                 //
  //  Here, I am setting the base URL to perform all HTTP requests (GET, POST, PATCH, DELETE).     //
  //  The purpose of this is that if the backend changes the domain in the future for any reason,  //
  //  I will only change the new base URL from here (EndPoint.baseUrl).                            //
  //  This avoids the need for me to change the base URL everywhere I use it.                      //
  // --------------------------------------------------------------------------------------------- //
  final Dio _dio = Dio(BaseOptions(baseUrl: EndPoint.baseUrl));

  /// Constructor that sets up the Dio client with interceptors.
  /// Interceptors allow us to modify requests/responses automatically before they're sent/received.
  DioConsumer() {
    /// Add an interceptor to the Dio instance
    // ------------------------------------------------------------------------------------------- //
    // This is to automatically send the user's token with each request and also send the headers. //
    // ------------------------------------------------------------------------------------------- //
    _dio.interceptors.add(
      InterceptorsWrapper(
        /// onRequest is called before every HTTP request is sent.
        /// This is where we automatically add the authentication token to request headers.
        ///
        /// Parameters:
        ///   - options: The request configuration that can be modified
        ///   - handler: Used to continue or reject the request
        // ---------------------------------------------------------- //
        // Here, I'll make it send the user's token in every request. //
        // ---------------------------------------------------------- //
        onRequest: (options, handler) async {
          /// Retrieve the stored authentication token
          final token = await ApiTokenSharedPreferance.getToken();

          /// Only add the Authorization header if a token exists and is not empty
          if (token != null && token.isNotEmpty) {
            /// Add the token as a Bearer token in the Authorization header
            /// This is the standard format: "Authorization: Bearer <token>"
            options.headers["Authorization"] = "Bearer $token";
          }

          /// Continue with the request (with or without the token)
          return handler.next(options);
        },
      ),
    );
  }

  /// Getter to access the configured Dio instance.
  /// This allows other classes to use the Dio client for making HTTP requests
  /// while ensuring all requests include the authentication token automatically.
  Dio get dio => _dio;
}

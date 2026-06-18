import 'package:dio/dio.dart';
import '../config/app_config.dart';
import '../storage/local_storage.dart';
import '../errors/exceptions.dart';

class ApiClient {
  late final Dio _dio;
  final LocalStorage _storage;

  ApiClient(this._storage) {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: Duration(milliseconds: AppConfig.connectTimeout),
        receiveTimeout: Duration(milliseconds: AppConfig.receiveTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequest,
        onResponse: _onResponse,
        onError: _onError,
      ),
    );
  }

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.getToken();

    print('================ API REQUEST ================');
    print('METHOD: ${options.method}');
    print('URL: ${options.uri}');
    print('TOKEN FROM STORAGE: $token');

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    print('HEADERS AFTER TOKEN: ${options.headers}');
    print('BODY: ${options.data}');
    print('=============================================');

    handler.next(options);
  }

  void _onResponse(Response response, ResponseInterceptorHandler handler) {
    print('================ API RESPONSE ===============');
    print('STATUS: ${response.statusCode}');
    print('URL: ${response.requestOptions.uri}');
    print('DATA: ${response.data}');
    print('=============================================');

    handler.next(response);
  }

  void _onError(DioException error, ErrorInterceptorHandler handler) {
    print('================ API ERROR ==================');
    print('TYPE: ${error.type}');
    print('URL: ${error.requestOptions.uri}');
    print('STATUS: ${error.response?.statusCode}');
    print('DATA: ${error.response?.data}');
    print('MESSAGE: ${error.message}');
    print('=============================================');

    // مؤقتًا لا نمسح التوكن تلقائيًا أثناء التشخيص
    // if (error.response?.statusCode == 401) {
    //   _storage.clearAuth();
    // }

    handler.next(error);
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> patch(String path, {dynamic data}) async {
    try {
      return await _dio.patch(path, data: data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> delete(String path) async {
    try {
      return await _dio.delete(path);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> upload(String path, {required FormData formData}) async {
    try {
      return await _dio.post(
        path,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  AppException _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException('Connection timeout');

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;

        String message = 'Unknown error';

        if (responseData is Map && responseData['message'] != null) {
          message = responseData['message'].toString();
        } else if (responseData is String) {
          message = responseData;
        }

        if (statusCode == 400) {
          return BadRequestException(message);
        } else if (statusCode == 401) {
          return UnauthorizedException(message);
        } else if (statusCode == 403) {
          return ForbiddenException(message);
        } else if (statusCode == 404) {
          return NotFoundException(message);
        } else if (statusCode != null && statusCode >= 500) {
          return ServerException(message);
        }

        return AppException(message);

      case DioExceptionType.cancel:
        return AppException('Request cancelled');

      default:
        return NetworkException('Network error occurred');
    }
  }
}

import 'package:dio/dio.dart';

Future<T> apiGuard<T>(Future<T> Function() request) async {
  try {
    return await request();
  } on DioException catch (e) {
    throw AppException.fromDioError(e);
  } catch (e) {
    if (e is AppException) rethrow;
    throw const AppException('Something went wrong');
  }
}

class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException(this.message, {this.statusCode});

  factory AppException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const AppException('Connection timed out');
      case DioExceptionType.connectionError:
        return const AppException('No internet connection');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = _parseResponseMessage(error.response) ??
            'Server error ($statusCode)';
        return AppException(message, statusCode: statusCode);
      case DioExceptionType.cancel:
        return const AppException('Request was cancelled');
      default:
        return const AppException('Something went wrong');
    }
  }

  static String? _parseResponseMessage(Response? response) {
    try {
      final data = response?.data;
      if (data is Map<String, dynamic>) {
        return data['hydra:description'] as String? ??
            data['message'] as String? ??
            data['detail'] as String?;
      }
    } catch (_) {}
    return null;
  }

  bool get isConnectionError =>
      message == 'No internet connection' || message == 'Connection timed out';

  @override
  String toString() => message;
}

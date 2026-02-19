import 'package:dio/dio.dart';
import 'package:gallery/core/network/api_constants.dart';

class DioClient {
  late final Dio dio;
  String? _accessToken;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Accept': 'application/ld+json'},
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (_accessToken == null) {
            try {
              await authenticate();
            } catch (_) {}
          }
          if (_accessToken != null) {
            options.headers['Authorization'] = 'Bearer $_accessToken';
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            _accessToken = null;
            try {
              await authenticate();
              final opts = error.requestOptions;
              opts.headers['Authorization'] = 'Bearer $_accessToken';
              final response = await dio.fetch(opts);
              return handler.resolve(response);
            } catch (_) {
              return handler.next(error);
            }
          }
          return handler.next(error);
        },
      ),
    );
  }

  Future<void> authenticate() async {
    final response = await Dio().post(
      '${ApiConstants.baseUrl}${ApiConstants.tokenEndpoint}',
      data: {
        'grant_type': ApiConstants.grantTypePassword,
        'username': ApiConstants.defaultUsername,
        'password': ApiConstants.defaultPassword,
        'client_id': ApiConstants.clientId,
        'client_secret': ApiConstants.clientSecret,
      },
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );

    _accessToken = response.data['access_token'] as String?;
  }
}

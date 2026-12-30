import 'package:dio/dio.dart';
import '../../../shared/failure.dart';

class NetworkService {
  NetworkService(this.dio);
  final Dio dio;

  Future<Map<String, dynamic>> get(String path, {String? token}) =>
      _request(() => dio.get<dynamic>(path, options: _options(token)));

  Future<Map<String, dynamic>> post(String path, {Object? body, String? token,
      bool formEncoded = false}) =>
      _request(() => dio.post<dynamic>(path, data: body,
        options: _options(token, formEncoded: formEncoded)));

  Options _options(String? token, {bool formEncoded = false}) => Options(
    headers: {if (token != null) 'Authorization': 'Bearer $token'},
    contentType: formEncoded ? Headers.formUrlEncodedContentType : null,
  );

  Future<Map<String, dynamic>> _request(Future<Response<dynamic>> Function() request) async {
    try {
      final response = await request();
      final raw = response.data;
      if (raw is! Map) throw const Failure('Unexpected response from server.');
      final json = Map<String, dynamic>.from(raw);
      if (json['status'] == false || json['status'] == 'error') {
        throw Failure(json['message']?.toString() ?? 'Request failed.', statusCode: response.statusCode);
      }
      return json;
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      final body = error.response?.data;
      final message = body is Map ? body['message']?.toString() : null;
      throw Failure(message ?? (status == null ? 'Unable to connect. Please try again.' : 'Request failed ($status).'), statusCode: status);
    }
  }
}

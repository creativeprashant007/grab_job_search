import 'package:dio/dio.dart';
import '../../constants/api_constants.dart';
import '../../../features/auth/domain/entities/login_response.dart';
import '../../../features/onboarding/domain/entities/onboarding_step.dart';
import '../../../features/onboarding/data/data_sources/onboarding_remote_data_source_impl.dart';

/// Offline API simulator. Never forwards a request or retains passwords/files.
class DemoApiInterceptor extends Interceptor {
  final Map<String, OnboardingStep> _progress = {};
  final Map<String, String> _emailToToken = {};
  int _sequence = 0;

  void restore(LoginResponse session) {
    _progress[session.token] = session.nextStep;
    _emailToToken[session.user.email] = session.token;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final path = options.path;
    final raw = options.data;
    final body = raw is Map ? raw : <String, dynamic>{};
    final token = options.headers['Authorization']?.toString().replaceFirst('Bearer ', '') ?? '';
    Map<String, dynamic> result = {'status': true, 'message': 'OK'};
    int status = 200;

    if ([ApiConstants.login, ApiConstants.register, ApiConstants.google, ApiConstants.verifyOtp].contains(path)) {
      final email = path == ApiConstants.google ? 'alex@example.test' : (body['email'] ?? '').toString().trim().toLowerCase();
      if (path == ApiConstants.verifyOtp && body['otp'] != '123456') {
        result = {'status': false, 'message': 'Use demo code 123456.'}; status = 422;
      } else if (path == ApiConstants.register && email.startsWith('otp+')) {
        result = {'status': true, 'requires_otp': true};
      } else {
        final newToken = _emailToToken.putIfAbsent(email, () => 'demo-session-${DateTime.now().microsecondsSinceEpoch}-${++_sequence}');
        final defaultStep = path == ApiConstants.login && !email.startsWith('otp+') ? OnboardingStep.complete : OnboardingStep.welcome;
        final next = _progress.putIfAbsent(newToken, () => defaultStep);
        result = {'status': true, 'message': 'Signed in', 'token': newToken,
          'next_step': next.name, 'data': {'id': newToken, 'email': email,
            'name': path == ApiConstants.google ? 'Alex Johnson' : ''}};
      }
    } else if ([ApiConstants.forgotPassword, ApiConstants.resendOtp, ApiConstants.logout].contains(path)) {
      result = {'status': true, 'message': 'Demo request accepted.'};
    } else if (path == ApiConstants.status) {
      if (!_progress.containsKey(token)) { status = 401; result = {'status': false, 'message': 'Session expired.'}; }
      else { result['next_step'] = _progress[token]!.name; }
    } else if (path == ApiConstants.complete && _progress.containsKey(token)) {
      _progress[token] = OnboardingStep.complete;
      result['next_step'] = OnboardingStep.complete.name;
    } else {
      final matches = OnboardingRemoteDataSourceImpl.paths.entries.where((e) => e.value == path);
      if (matches.isEmpty || !_progress.containsKey(token)) {
        status = 404; result = {'status': false, 'message': 'Unknown demo endpoint or session.'};
      } else {
        final step = matches.first.key;
        final next = step.next;
        // Keep final permission retryable until /complete succeeds.
        _progress[token] = step == OnboardingStep.locationPermission ? step : next;
        result['next_step'] = next.name;
      }
    }
    final response = Response<dynamic>(requestOptions: options, statusCode: status, data: result);
    if (status >= 400) {
      handler.reject(DioException(requestOptions: options, response: response, type: DioExceptionType.badResponse));
    } else {
      handler.resolve(response);
    }
  }
}

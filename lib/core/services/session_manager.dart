import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../features/auth/data/models/login_response_model.dart';
import '../../features/auth/domain/entities/login_response.dart';

abstract interface class SessionStore {
  Future<LoginResponse?> read();
  Future<void> save(LoginResponse session);
  Future<void> clear();
}
class SecureSessionStore implements SessionStore {
  SecureSessionStore(this.storage, {required this.demo});
  final FlutterSecureStorage storage;
  final bool demo;
  String get _key => demo ? 'grabjob.demo.session.v1' : 'grabjob.live.session.v1';

  @override
  Future<LoginResponse?> read() async {
    final raw = await storage.read(key: _key);
    if (raw == null) return null;
    try {
      return LoginResponseModel.fromJson(Map<String, dynamic>.from(jsonDecode(raw) as Map));
    } catch (_) {
      await clear();
      return null;
    }
  }

  @override
  Future<void> save(LoginResponse session) =>
      storage.write(key: _key, value: jsonEncode(LoginResponseModel.toJson(session)));
  @override
  Future<void> clear() => storage.delete(key: _key);
}
class MemorySessionStore implements SessionStore {
  LoginResponse? _value;
  @override
  Future<LoginResponse?> read() async => _value;
  @override
  Future<void> save(LoginResponse session) async { _value = session; }
  @override
  Future<void> clear() async { _value = null; }
}

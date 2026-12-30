abstract final class AppEnvironment {
  static const name = String.fromEnvironment('APP_ENV', defaultValue: 'development');
  static const demo = bool.fromEnvironment('DEMO_MODE', defaultValue: name == 'development');
  static const baseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'https://api.grabjob.example/v1');
  static const googleServerClientId = String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');
  static const googleIosClientId = String.fromEnvironment('GOOGLE_IOS_CLIENT_ID');
  static const previewEnabled = name == 'development' && demo;
  static void validate() {
    if (!['development', 'staging', 'production'].contains(name)) {
      throw StateError('Unknown APP_ENV: $name');
    }
    if (name != 'development' && demo) {
      throw StateError('DEMO_MODE must be false outside development.');
    }
    final url = Uri.tryParse(baseUrl);
    if (!demo && (url == null || url.scheme != 'https' || url.host.isEmpty || url.host.endsWith('.example'))) {
      throw StateError('Set a real HTTPS API_BASE_URL in your environment file.');
    }
  }
}

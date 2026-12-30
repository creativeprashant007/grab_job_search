class RegisterUserParams {
  const RegisterUserParams({required this.email, required this.password,
    required this.passwordConfirmation, required this.acceptedTerms, this.fcmToken});
  final String email;
  final String password;
  final String passwordConfirmation;
  final bool acceptedTerms;
  final String? fcmToken;
  Map<String, dynamic> toJson() => {'email': email, 'password': password,
    'password_confirmation': passwordConfirmation, 'accepted_terms': acceptedTerms,
    if (fcmToken != null) 'fcm_token': fcmToken};
}

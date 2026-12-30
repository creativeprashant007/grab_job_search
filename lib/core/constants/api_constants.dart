import '../configs/environment.dart';
/// All paths are intentionally isolated here. Login/register match the source
/// project's path convention; no HRMaster host or credentials are reused.
abstract final class ApiConstants {
  static const baseUrl = AppEnvironment.baseUrl;
  static const demo = AppEnvironment.demo;
  static const googleServerClientId = AppEnvironment.googleServerClientId;
  static const googleIosClientId = AppEnvironment.googleIosClientId;
  static const login = '/login';
  static const register = '/employee/registration';
  static const google = '/auth/google';
  static const forgotPassword = '/auth/forgot-password';
  static const verifyOtp = '/auth/verify-otp';
  static const resendOtp = '/auth/resend-otp';
  static const logout = '/auth/logout';
  static const status = '/onboarding/status';
  static const welcome = '/onboarding/welcome';
  static const profile = '/onboarding/profile';
  static const jobs = '/onboarding/job-preferences';
  static const location = '/onboarding/location-preferences';
  static const experience = '/onboarding/experience';
  static const tax = '/onboarding/tax-employment';
  static const skills = '/onboarding/skills-documents';
  static const video = '/onboarding/video';
  static const availability = '/onboarding/availability';
  static const notifications = '/onboarding/permissions/notifications';
  static const locationPermission = '/onboarding/permissions/location';
  static const complete = '/onboarding/complete';
}

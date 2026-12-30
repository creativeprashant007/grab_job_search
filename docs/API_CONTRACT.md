# Proposed API contract

Relative paths use configurable HTTPS host. Demo interceptor simulates every route and never forwards requests. API constants are in lib/core/constants/api_constants.dart.

## Authentication endpoints

| Method and path | Body |
|---|---|
| POST /login | email, password, optional fcm_token (form-urlencoded) |
| POST /employee/registration | email, password, password_confirmation, accepted_terms, optional fcm_token (JSON) |
| POST /auth/google | id_token |
| POST /auth/verify-otp | email, otp |
| POST /auth/resend-otp | email |
| POST /auth/forgot-password | email |
| POST /auth/logout | bearer token, no body |
| GET /onboarding/status | bearer token, no body |

Example success response for login/register/google/verify:
    
    {
      "status": true,
      "message": "Signed in",
      "token": "SERVER_SESSION_TOKEN",
      "next_step": "welcome",
      "data": {"id": "42", "email": "alex@example.test", "name": "Alex"}
    }

Returning user: next_step identifies next incomplete step. "complete" routes to IndexScreen.
For email OTP challenge, backend returns {"status":true,"requires_otp":true}; verify returns a full auth response. Resend and password reset return {"status":true,"message":"Request accepted"}. Do not disclose whether an email exists. Google exchange must verify a genuine provider token.

## Onboarding operations

All steps use Authorization: Bearer <token>. POST body is JSON unless attachments exist (multipart/form-data). For multipart, scalar fields become strings, arrays/numbers/booleans are JSON encoded, and file parts use the documented name. All step requests include skipped (boolean); skip omits fields/files apart from permission status.

| Step | POST path | Fields | Next |
|---|---|---|---|
| welcome | /onboarding/welcome | skipped | profile |
| profile | /onboarding/profile | full_name, email, phone_number, current_location, photo (optional file) | jobs |
| jobs | /onboarding/job-preferences | job_categories: string[] | location |
| location | /onboarding/location-preferences | location_preference, city (nullable) | experience |
| experience | /onboarding/experience | experience_level | tax |
| tax | /onboarding/tax-employment | nif, niss, residential_address, home_area (optional) | skills |
| skills | /onboarding/skills-documents | years_experience (nullable int), skills[], languages[], cover_letter, resume, cover_letter_file, documents[] (file parts) | video |
| video | /onboarding/video | video (optional file) | availability |
| availability | /onboarding/availability | days[], preferred_shift, travel_radius_km (int), available_now (bool) | notifications |
| notifications | /onboarding/permissions/notifications | permission_status | locationPermission |
| locationPermission | /onboarding/permissions/location | permission_status | complete* |
| complete | /onboarding/complete | empty object | complete |

*The location-permission operation returns "next_step":"complete" to instruct the client to call the completion endpoint. Server should keep GET status at locationPermission until completion actually succeeds. Both endpoints need to be idempotent so failed completion can be retried. Final completion success is mandatory before IndexScreen opens.

Example request:

    {"job_categories":["Barista","Chef"],"skipped":false}

Example successful response (step or GET status):

    {"status":true,"message":"Saved","next_step":"location"}

Example notification request:

    {"permission_status":"granted","skipped":false}

Permission statuses: granted, denied, permanently_denied, restricted, unavailable, unsupported, skipped. demo_granted is mock-only.

Example error:

    {"status":false,"message":"Please provide a valid phone number."}

Use 401 for expired session, 422 validation, 429 rate limit, 5xx server error. Startup 401/403 clears saved session; other failures display retry or sign out. Errors during onboarding stay on the same step. Server validates/authenticates every request.

## Production security and uploads

Enforce step order, idempotent writes, access authorization, account/OTP/rate limits, Google verification and secure revocation. Use actual file type checks, limits, private storage, malware scanning and retention. The starter loads file selection into memory (100MB max video); for production large uploads prefer streaming/resumable upload and progress. Client validation is not security. Never log sensitive payloads or tokens. Add an actual password reset web/deep-link route and final legal documents before public release.

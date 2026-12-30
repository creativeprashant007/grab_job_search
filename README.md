# Grab Job Search

Flutter mobile workspace for single-day jobs in Portugal. This is an interactive **development skeleton** built on the supplied GrabJobSearch source. Authentication and individual onboarding API contracts are preserved. All post-login services use session-scoped mock repositories and do not contact real employers or payment systems.

## Run on macOS / Android / iOS

Use your current Flutter SDK (project requires Flutter 3.35+; the supplied Android configuration targets your newer 3.52 preview toolchain). Install the platform SDKs and resolve dependencies:

```sh
flutter doctor -v
flutter clean
flutter pub get
flutter run --dart-define-from-file=env/development.json
```

Run the project from VS Code using **Grab Job · Development** (see .vscode/launch.json).
In development, **Get started** opens the demo workspace through the mock login endpoint; **Create account** exercises signup and onboarding; **Sign in** exercises login. Any valid-looking email and password meeting form validation works with demo auth. Registration addresses beginning with otp+ exercise the optional OTP flow (123456). Existing session restoration uses the mock status endpoint. Logout clears session and workspace state.

Android: the uploaded project's Gradle 9.5, AGP 9.3.1 and Kotlin compilerOptions configuration is retained. Use the Flutter SDK's compatible JDK and toolchain. Do not use the skip-validation flag as a permanent fix. For iOS, use ios/Runner.xcworkspace, your selected signing team, and accept any pending Apple Developer agreement; run flutter pub get and pod install if required. Native launcher and splash artwork are preserved. Android release signing remains the original debug-only configuration; configure production signing before release.

## Environment

There are three compile-time configuration JSON files under env/. No dotenv runtime dependency is needed.

| Setting | Development | Staging/production |
|---|---|---|
| APP_ENV | development | staging / production |
| DEMO_MODE | true | false |
| API_BASE_URL | reserved dummy host | replace with real HTTPS API URL |
| GOOGLE_SERVER_CLIENT_ID | empty | your OAuth public client ID |
| GOOGLE_IOS_CLIENT_ID | empty | your iOS OAuth public client ID |

```sh
flutter run --dart-define-from-file=env/development.json
# After configuring your real auth/staging endpoint:
flutter run --dart-define-from-file=env/staging.json
```

Dart defines are compiled into the app: never include API secrets, passwords, private keys or server credentials. The development preview is enabled only when APP_ENV=development and DEMO_MODE=true. Staging/production reject demo authentication and placeholder URLs. Changing define values requires restarting the build, not hot reload. OAuth still requires native client setup. The workspace remains sample data **even with live authentication** until you replace its repositories; the UI labels this clearly. Do not distribute this as a live employment/payments application.

## Architecture

```text
lib/
  main.dart
  app_provider.dart           Global theme and session BLoCs
  app_view.dart               Session gate / theme / onboarding / workspace
  core/
    configs/environment.dart  Compile-time profiles and validation
    constants/api_constants.dart
    locator.dart              Dependency injection
    routes/
      route_names.dart        All route names and SearchArgs
      auth_router.dart        Guest routing and auth BLoC listeners
      app_router.dart         Authenticated route registry
      app_navigation.dart     Push and return-to-tab helper
    services/                 Network, mock auth API, session, permissions
    theme/                    Light, dark, system theme and persistence
  shared/widgets/
    atoms/                    Button, avatar, brand mark, status pill
    molecules/                Card, filter row, detail line, empty state
    organisms/                Reusable page scaffolds
  features/
    auth/                     Existing login, registration, OTP, Google
    onboarding/               Existing step endpoints and progress
    session/                  Session lifecycle
    splash/                   Startup screen
    index/presentation/       IndexBloc, IndexScreen, WorkspaceScope
    home/
    jobs/
    shifts/
    wallet/
    messages/
    profile/
      data/
        data_sources/         Dummy fixture source
        repository/           Repository adapter
      domain/
        entities/             Business data
        repository/           Abstract contract
        usecases/             Feature operations
      presentation/
        bloc/                 Cubit state and actions
        view/                 Screens
        widgets/              Feature-only components where required
```

The IndexBloc controls Home / Shifts / Wallet / Messages / Profile. IndexedStack preserves individual tab UI state while switching. On wider screens a navigation rail is used. The session gate owns separate guest and authenticated navigators, and the authenticated navigator has one route registry. Back returns to the previous page; tab navigation pops to index. Workspace BLoCs and repositories are recreated on sign-out. Theme preference persists across sign-out.

### To integrate your APIs

1. Keep the entities and abstract domain repositories.
2. Add remote data sources and API DTO models in each feature's data layer; map responses to entities.
3. Replace the dummy adapters/factories in core/locator.dart with your actual implementations.
4. Pass the authenticated token through NetworkService and add proper token refresh, cancellation, error/loading states and pagination as needed.
5. Connect live backend actions and enforce server-side permissions, eligibility, geofence checks, employer verification and payment-provider security.

Auth and onboarding endpoints are centralized in api_constants.dart; see docs/ for their original contract. New workspace operations deliberately use dummy repositories rather than pretending to hit real endpoints.

### Screen coverage

- Home, job filters, search form, results, job details, company about/reviews/photos, apply confirmation and submitted, applications, notifications
- Shifts with status filters, shift detail, schematic directions, check-in, running shift, timed break, clock-out confirmation and completion
- Wallet and payment method overview, sample payment method creation, transaction detail
- Inbox with search/history, all/unread/employer/support filters, conversation, conversation detail and demo send/delete/mute
- Profile, edit details/skills/experience, availability, saved jobs/companies, support, settings, theme selector, logout, document and contract placeholders

All employer names, rates, shifts, messages, reviews, route illustrations and financial data are samples. Mock interactions persist for the current app session only, except secure login and saved theme/email settings. Payments and location-based attendance are simulations; no bank details are requested. Company photos, real maps, support delivery, account deletion, policies and verification must be connected later.

## Validation

```sh
python3 tool/audit_source.py
flutter analyze
flutter test
```

Flutter/Dart were not available in the packaging environment. Source and resource integrity were checked; run the analyzer, tests and native build on your Mac to verify compilation and layout.

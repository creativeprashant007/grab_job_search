# Development conventions

## API replacement
1. Set API URL and disable mock via Dart defines.
2. Update ApiConstants paths, data-source body serialization and response model parsing to match the finalized backend.
3. Keep domain repository contracts and use case stable, add typed per-step params when the backend schemas stabilize.
4. SessionBloc controls auth and progress; the SessionGate displays IndexScreen only when nextStep is complete.

## New modules

    features/job_search/
      data/
        data_sources/
        models/
        repository/
      domain/
        entities/
        params/
        repository/
        usecases/
      presentation/
        bloc/
        view/
        widgets/

Implement repository interface in domain, repository implementation in data, data source with NetworkService. Register each dependency in core/locator.dart. View dispatches BLoC events; BLoC invokes use cases; listeners handle UI response. Never call Dio in a widget or pass BuildContext into use case. Promote widgets to shared only when they are reused across features.

## Onboarding additions
Change OnboardingStep enum and endpoint map in OnboardingRemoteDataSourceImpl; add the feature view and payload; update the mock and API contract and verify next_step. File upload values are typed Attachment objects, transformed only in the data layer. Sensitive drafts live only in memory.

## Session
Session store interface has a secure-storage implementation and memory implementation for tests. Local logout clears even if server revocation returns failure; server should enforce revocation robustly. Existing auth and onboarding domain use cases are reused by SessionBloc. No duplicate domain layer for pure UI views.

## Workspace and production integrations
Authenticated features, routes, local mock actions and theme are now included. The index only coordinates tabs; data and business operations live in their own feature layers. Replace each dummy repository with a remote implementation before deployment. Real GPS and map directions, payment settlement, contract signing, photo uploads, account deletion, push delivery, production legal copy and refresh-token handling remain future integrations. See the README for the environment files and entry-point behavior.

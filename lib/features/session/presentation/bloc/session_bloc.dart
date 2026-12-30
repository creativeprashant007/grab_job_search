import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/session_manager.dart';
import '../../../auth/domain/entities/current_user.dart';
import '../../../auth/domain/usecases/logout_usecase.dart';
import '../../../onboarding/domain/usecases/get_onboarding_status_usecase.dart';
import 'session_event.dart';
import 'session_state.dart';

class SessionBloc extends Bloc<SessionEvent, SessionState> {
  SessionBloc(this.store, this.status, this.logout) : super(const SessionLoading()) {
    on<SessionStarted>((event, emit) async {
      emit(const SessionLoading());
      try {
        final saved = await store.read();
        if (saved == null) { emit(const SessionGuest()); return; }
        final result = await status(saved.token);
        await result.fold((failure) async {
          if (failure.statusCode == 401 || failure.statusCode == 403) {
            await store.clear(); emit(const SessionGuest());
          } else { emit(SessionError(failure.message)); }
        }, (next) async {
          final restored = saved.copyWith(nextStep: next);
          await store.save(restored); emit(SessionActive(restored));
        });
      } catch (_) { emit(const SessionError('Could not restore your session.')); }
    });
    on<SessionAuthenticated>((event, emit) async {
      try { await store.save(event.session); emit(SessionActive(event.session)); }
      catch (_) { emit(const SessionError('Could not save your session.')); }
    });
    on<SessionProgressed>((event, emit) async {
      final current = state;
      if (current is! SessionActive) return;
      final session = current.session;
      final user = event.name == null ? session.user : CurrentUser(id: session.user.id, email: session.user.email, name: event.name!);
      final updated = session.copyWith(nextStep: event.nextStep, user: user);
      try { await store.save(updated); emit(SessionActive(updated)); }
      catch (_) { emit(const SessionError('Progress reached the server but could not be saved on this device. Sign in again.')); }
    });
    on<SessionLoggedOut>((event, emit) async {
      final current = state;
      emit(const SessionLoading());
      try {
        if (current is SessionActive) await logout(current.session.token);
        await store.clear(); emit(const SessionGuest());
      } catch (_) { emit(const SessionError('Could not clear your local session. Try again.')); }
    });
  }
  final SessionStore store;
  final GetOnboardingStatusUseCase status;
  final LogoutUseCase logout;
}

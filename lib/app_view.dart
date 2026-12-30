import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/theme.dart';
import 'core/theme/theme_cubit.dart';
import 'core/locator.dart';
import 'features/auth/presentation/view/auth_flow.dart';
import 'features/index/presentation/view/workspace_scope.dart';
import 'features/session/presentation/bloc/session_bloc.dart';
import 'features/session/presentation/bloc/session_event.dart';
import 'features/session/presentation/bloc/session_state.dart';
import 'features/onboarding/domain/entities/onboarding_step.dart';
import 'features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'features/onboarding/presentation/view/onboarding_screen.dart';
import 'features/splash/presentation/view/splash_screen.dart';
class AppView extends StatelessWidget {
  const AppView({super.key});
  @override
  Widget build(BuildContext context) => BlocBuilder<ThemeCubit,ThemeMode>(builder:(context,mode)=>MaterialApp(
    title: 'Grab Job Search', debugShowCheckedModeBanner: false,
    theme: AppTheme.lightTheme, darkTheme: AppTheme.darkTheme, themeMode:mode, home: const _SessionGate()));
}
class _SessionGate extends StatelessWidget {
  const _SessionGate();
  @override
  Widget build(BuildContext context) => BlocBuilder<SessionBloc, SessionState>(builder: (context,state) {
    if (state is SessionGuest) return const AuthFlow();
    if (state is SessionActive) {
      final session = state.session;
      if (session.nextStep == OnboardingStep.complete) return WorkspaceScope(key:ValueKey(session.user.id),session:session);
      return BlocProvider(
        key: ValueKey('${session.user.id}:${session.nextStep.name}'),
        create: (_) => OnboardingBloc(locator()),
        child: OnboardingScreen(session: session));
    }
    if (state is SessionError) return Scaffold(body: SafeArea(child: Center(child: Padding(
      padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(state.message, textAlign: TextAlign.center), const SizedBox(height: 16),
        FilledButton(onPressed: () => context.read<SessionBloc>().add(const SessionStarted()), child: const Text('Retry')),
        TextButton(onPressed: () => context.read<SessionBloc>().add(const SessionLoggedOut()), child: const Text('Clear session')),
      ])))));
    return const SplashScreen();
  });
}

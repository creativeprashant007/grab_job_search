import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/locator.dart';
import 'core/theme/theme_cubit.dart';
import 'features/session/presentation/bloc/session_bloc.dart';
import 'features/session/presentation/bloc/session_event.dart';
import 'app_view.dart';
class AppProviders extends StatelessWidget {
  const AppProviders({super.key});
  @override Widget build(BuildContext context)=>MultiBlocProvider(providers:[
    BlocProvider(create:(_)=>ThemeCubit(locator())),
    BlocProvider(create:(_)=>SessionBloc(locator(),locator(),locator())..add(const SessionStarted())),
  ],child:const AppView());
}

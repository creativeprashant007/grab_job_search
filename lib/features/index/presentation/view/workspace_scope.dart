import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/locator.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/routes/route_names.dart';
import '../../../auth/domain/entities/login_response.dart';
import '../bloc/index_bloc.dart';
import '../../../jobs/presentation/bloc/jobs_cubit.dart';
import '../../../jobs/domain/usecases/jobs_usecases.dart';
import '../../../home/presentation/bloc/home_cubit.dart';
import '../../../home/domain/usecases/home_usecases.dart';
import '../../../shifts/presentation/bloc/shifts_cubit.dart';
import '../../../shifts/domain/usecases/shifts_usecases.dart';
import '../../../wallet/presentation/bloc/wallet_cubit.dart';
import '../../../wallet/domain/usecases/wallet_usecases.dart';
import '../../../messages/presentation/bloc/messages_cubit.dart';
import '../../../messages/domain/usecases/messages_usecases.dart';
import '../../../profile/presentation/bloc/profile_cubit.dart';
import '../../../profile/domain/usecases/profile_usecases.dart';

/// Disposable on sign-out: no mock state is shared across sessions.
class WorkspaceScope extends StatefulWidget{
  const WorkspaceScope({super.key,required this.session});final LoginResponse session;
  @override State<WorkspaceScope> createState()=>_WorkspaceScopeState();
}
class _WorkspaceScopeState extends State<WorkspaceScope>{
  final navigatorKey=GlobalKey<NavigatorState>();
  @override Widget build(BuildContext context)=>MultiBlocProvider(providers:[
    BlocProvider(create:(_)=>IndexBloc()),
    BlocProvider(create:(_)=>JobsCubit(locator<JobsUseCases>())..load()),
    BlocProvider(create:(_)=>HomeCubit(locator<HomeUseCases>())..load()),
    BlocProvider(create:(_)=>ShiftsCubit(locator<ShiftsUseCases>())..load()),
    BlocProvider(create:(_)=>WalletCubit(locator<WalletUseCases>())..load()),
    BlocProvider(create:(_)=>MessagesCubit(locator<MessagesUseCases>())..load()),
    BlocProvider(create:(_)=>ProfileCubit(locator<ProfileUseCases>(param1:widget.session.user))..load()),
  ],child:NavigatorPopHandler(onPopWithResult:(_)=>navigatorKey.currentState?.pop(),child:Navigator(key:navigatorKey,initialRoute:AppRoutes.index,onGenerateInitialRoutes:(_,initial)=>[AppRouter.onGenerateRoute(RouteSettings(name:initial))],onGenerateRoute:AppRouter.onGenerateRoute)));
}

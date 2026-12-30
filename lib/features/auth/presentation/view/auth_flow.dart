import 'package:flutter/material.dart';
import '../../../../core/routes/auth_router.dart';
import '../../../../core/routes/route_names.dart';
class AuthFlow extends StatefulWidget {
  const AuthFlow({super.key});
  @override State<AuthFlow> createState()=>_AuthFlowState();
}
class _AuthFlowState extends State<AuthFlow>{
  final navigatorKey=GlobalKey<NavigatorState>();
  @override Widget build(BuildContext context)=>NavigatorPopHandler(
    onPopWithResult:(_)=>navigatorKey.currentState?.pop(),
    child:Navigator(key:navigatorKey,initialRoute:AppRoutes.landing,
      onGenerateInitialRoutes:(_,name)=>[AuthRouter.onGenerateRoute(RouteSettings(name:name))],
      onGenerateRoute:AuthRouter.onGenerateRoute));
}

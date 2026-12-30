import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../locator.dart';
import '../configs/environment.dart';
import '../../features/session/presentation/bloc/session_bloc.dart';
import '../../features/session/presentation/bloc/session_event.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/bloc/auth_event.dart';
import '../../features/auth/presentation/view/landing_screen.dart';
import '../../features/auth/presentation/view/auth_form_screen.dart';
import '../../features/auth/presentation/view/forgot_password_screen.dart';
import '../../features/auth/presentation/view/verification_screen.dart';
import 'route_names.dart';

abstract final class AuthRouter{
  static Route<dynamic> onGenerateRoute(RouteSettings settings)=>MaterialPageRoute<void>(settings:settings,builder:(_)=>BlocProvider(
    create:(_)=>AuthBloc(login:locator(),register:locator(),google:locator(),verify:locator(),resend:locator(),reset:locator(),preferences:locator()),
    child:BlocListener<AuthBloc,AuthState>(listener:(context,state){
      if(state is AuthSucceeded)context.read<SessionBloc>().add(SessionAuthenticated(state.session));
      if(state is AuthOtpRequired)Navigator.of(context).pushReplacementNamed(AppRoutes.otp,arguments:state.email);
    },child:Builder(builder:(context){
      final nav=Navigator.of(context);
      void go(String name)=>nav.pushNamed(name);
      void replace(String name)=>nav.pushReplacementNamed(name);
      void back()=>nav.popUntil((route)=>route.isFirst);
      return switch(settings.name){
        AppRoutes.login=>AuthFormScreen(register:false,onBack:back,onSwitch:()=>replace(AppRoutes.signup),onForgot:()=>go(AppRoutes.forgot)),
        AppRoutes.signup=>AuthFormScreen(register:true,onBack:back,onSwitch:()=>replace(AppRoutes.login),onForgot:()=>go(AppRoutes.forgot)),
        AppRoutes.forgot=>ForgotPasswordScreen(onBack:()=>nav.pop()),
        AppRoutes.otp=>VerificationScreen(email:settings.arguments is String?settings.arguments as String:'',onBack:()=>replace(AppRoutes.login)),
        AppRoutes.landing=>BlocBuilder<AuthBloc,AuthState>(builder:(context,state)=>LandingScreen(
          onRegister:()=>go(AppRoutes.signup),onLogin:()=>go(AppRoutes.login),
          onPreview:AppEnvironment.previewEnabled?()=>context.read<AuthBloc>().add(const DemoPreviewSubmitted()):null,
          busy:state is AuthLoading||state is AuthSucceeded,error:state is AuthFailed?state.message:null)),
        _=>Scaffold(appBar:AppBar(title:const Text('Page unavailable')),body:Center(child:TextButton(onPressed:back,child:const Text('Return to welcome')))),
      };
    }))));
}

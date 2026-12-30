import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/index/presentation/bloc/index_bloc.dart';
import 'route_names.dart';
abstract final class AppNavigation {
  static Future<T?> push<T>(BuildContext context,String route,{Object? args})=>Navigator.of(context).pushNamed<T>(route,arguments:args);
  static void tab(BuildContext context,IndexTab tab){
    final bloc=context.read<IndexBloc>();
    bloc.add(IndexTabSelected(tab));
    Navigator.of(context).popUntil((route)=>route.settings.name==AppRoutes.index||route.isFirst);
  }
}

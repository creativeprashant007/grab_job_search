import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/home_data.dart';
import '../../domain/usecases/home_usecases.dart';
class HomeCubit extends Cubit<HomeData>{
  HomeCubit(this.useCases):super(const HomeData(categories:[],featuredIds:[],notices:[]));
  final HomeUseCases useCases;
  Future<void> load()async{final v=await useCases.load();if(!isClosed)emit(v);}
  Future<void> markRead(String id)async{final v=await useCases.markRead(id);if(!isClosed)emit(v);}
}

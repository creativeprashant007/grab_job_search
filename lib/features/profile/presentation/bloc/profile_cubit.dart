import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/worker_profile.dart';
import '../../domain/usecases/profile_usecases.dart';
class ProfileCubit extends Cubit<WorkerProfile?>{
  ProfileCubit(this.useCases):super(null);final ProfileUseCases useCases;
  Future<void> load()async{final p=await useCases.load();if(!isClosed)emit(p);}
  Future<void> save(WorkerProfile profile)async{final p=await useCases.save(profile);if(!isClosed)emit(p);}
}

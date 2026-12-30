import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/shift.dart';
import '../../domain/usecases/shifts_usecases.dart';
class ShiftsCubit extends Cubit<List<Shift>> {
  ShiftsCubit(this.useCases):super(const []);final ShiftsUseCases useCases;
  Future<void> load()async{final s=await useCases.load();if(!isClosed)emit(s);}
  Future<String?> action(String id,ShiftStatus status,{double hourlyRate=0})async{
    try{final s=await useCases.action(id,status,hourlyRate:hourlyRate);if(!isClosed)emit(s);return null;}
    catch(e){return e is StateError?e.message.toString():'Unable to update shift.';}
  }
}

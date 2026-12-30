import '../entities/shift.dart';
import '../repository/shifts_repository.dart';
class ShiftsUseCases {
  const ShiftsUseCases(this.repository);final ShiftsRepository repository;
  Future<List<Shift>> load()=>repository.load();
  Future<List<Shift>> action(String id,ShiftStatus status,{double hourlyRate=0})=>repository.action(id,status,hourlyRate:hourlyRate);
}

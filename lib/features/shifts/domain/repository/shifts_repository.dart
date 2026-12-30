import '../entities/shift.dart';
abstract interface class ShiftsRepository {
  Future<List<Shift>> load();
  Future<List<Shift>> action(String id,ShiftStatus next,{double hourlyRate=0});
}

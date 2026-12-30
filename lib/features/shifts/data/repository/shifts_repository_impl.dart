import '../../domain/entities/shift.dart';
import '../../domain/repository/shifts_repository.dart';
import '../data_sources/shifts_dummy_data_source.dart';
class ShiftsRepositoryImpl implements ShiftsRepository {
  ShiftsRepositoryImpl(this.source);final ShiftsDummyDataSource source;
  @override Future<List<Shift>> load()async=>source.load();
  @override Future<List<Shift>> action(String id,ShiftStatus next,{double hourlyRate=0})async=>source.action(id,next,hourlyRate:hourlyRate);
}

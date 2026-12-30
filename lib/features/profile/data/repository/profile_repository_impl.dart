import '../../domain/entities/worker_profile.dart';
import '../../domain/repository/profile_repository.dart';
import '../data_sources/profile_dummy_data_source.dart';
class ProfileRepositoryImpl implements ProfileRepository{
  ProfileRepositoryImpl(this.source);final ProfileDummyDataSource source;
  @override Future<WorkerProfile> load()async=>source.load();
  @override Future<WorkerProfile> save(WorkerProfile profile)async=>source.save(profile);
}

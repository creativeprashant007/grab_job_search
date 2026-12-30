import '../entities/worker_profile.dart';
import '../repository/profile_repository.dart';
class ProfileUseCases {
  const ProfileUseCases(this.repository);final ProfileRepository repository;
  Future<WorkerProfile> load()=>repository.load();
  Future<WorkerProfile> save(WorkerProfile profile)=>repository.save(profile);
}

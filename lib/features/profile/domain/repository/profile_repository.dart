import '../entities/worker_profile.dart';
abstract interface class ProfileRepository{Future<WorkerProfile> load();Future<WorkerProfile> save(WorkerProfile profile);}

import '../entities/job.dart';
abstract interface class JobsRepository {
  Future<JobCatalog> load();
  Future<JobCatalog> toggleBookmark(String id);
  Future<JobCatalog> toggleCompany(String company);
  Future<JobCatalog> apply(String id);
}

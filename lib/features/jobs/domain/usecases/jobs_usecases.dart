import '../entities/job.dart';
import '../repository/jobs_repository.dart';
class JobsUseCases {
  const JobsUseCases(this.repository);
  final JobsRepository repository;
  Future<JobCatalog> load()=>repository.load();
  Future<JobCatalog> bookmark(String id)=>repository.toggleBookmark(id);
  Future<JobCatalog> saveCompany(String company)=>repository.toggleCompany(company);
  Future<JobCatalog> apply(String id)=>repository.apply(id);
}

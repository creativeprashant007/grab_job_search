import '../../domain/entities/job.dart';
import '../../domain/repository/jobs_repository.dart';
import '../data_sources/jobs_dummy_data_source.dart';
class JobsRepositoryImpl implements JobsRepository {
  JobsRepositoryImpl(this.source);
  final JobsDummyDataSource source;
  @override Future<JobCatalog> load() async=>source.load();
  @override Future<JobCatalog> toggleBookmark(String id)async=>source.toggleJob(id);
  @override Future<JobCatalog> toggleCompany(String company)async=>source.toggleCompany(company);
  @override Future<JobCatalog> apply(String id)async=>source.apply(id);
}

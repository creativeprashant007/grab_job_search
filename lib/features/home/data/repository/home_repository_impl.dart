import '../../domain/entities/home_data.dart';
import '../../domain/repository/home_repository.dart';
import '../data_sources/home_dummy_data_source.dart';
class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this.source);final HomeDummyDataSource source;
  @override Future<HomeData> load()async=>source.load();
  @override Future<HomeData> markRead(String id)async=>source.markRead(id);
}

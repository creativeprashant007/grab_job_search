import '../entities/home_data.dart';
import '../repository/home_repository.dart';
class HomeUseCases {
  const HomeUseCases(this.repository);final HomeRepository repository;
  Future<HomeData> load()=>repository.load();
  Future<HomeData> markRead(String id)=>repository.markRead(id);
}

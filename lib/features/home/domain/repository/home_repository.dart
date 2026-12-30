import '../entities/home_data.dart';
abstract interface class HomeRepository {Future<HomeData> load();Future<HomeData> markRead(String id);}

import '../../domain/entities/home_data.dart';
class HomeDummyDataSource {
  List<HomeNotice> _notices=const [
    HomeNotice('n1','New shifts near you','Alfama Coffee has a barista shift available.','Just now'),
    HomeNotice('n2','Application accepted','Swift Lisbon has accepted your application.','Today'),
    HomeNotice('n3','Complete your work profile','Add your skills and availability for better matches.','Yesterday',read:true),
  ];
  HomeData load()=>HomeData(categories:const ['Restaurant','Retail','Delivery','Events','More'],featuredIds:const ['j1','j3','j2','j6'],notices:List.unmodifiable(_notices));
  HomeData markRead(String id){_notices=[for(final n in _notices) n.id==id||id=='all'?n.markRead():n];return load();}
}

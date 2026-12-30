import '../../domain/entities/job.dart';
class JobsDummyDataSource {
  JobCatalog _catalog=JobCatalog(jobs:_jobs(),bookmarks:{'j1','j3'},savedCompanies:{'Alfama Coffee'},
    applications:{'j2':ApplicationStatus.accepted,'j4':ApplicationStatus.pending,'j5':ApplicationStatus.rejected});
  static List<Job> _jobs() {
    final today=DateTime.now();
    Job job(String id,String title,String company,String category,double min,double max,int day,double km,int color,String address,
      {int hours=8,String time='08:00 – 16:00',bool match=true,String city='Lisbon, Portugal'}) =>
      Job(id:id,title:title,company:company,category:category,city:city,address:address,distanceKm:km,
        date:DateTime(today.year,today.month,today.day+day),time:time,hours:hours,minRate:min,maxRate:max,
        colorValue:color,description:'Join the ${company} team for a flexible single-day ${title.toLowerCase()} shift. Work with a friendly team and deliver an excellent experience.',
        responsibilities:const ['Arrive prepared and on time','Support the team throughout the shift','Maintain a clean, safe environment','Communicate clearly with your supervisor'],match:match);
    return [
      job('j1','Barista','Alfama Coffee','Restaurant',9.5,11,0,1.2,0xFF16795C,'Rua Augusta 123, Lisbon'),
      job('j2','Delivery Driver','Swift Lisbon','Delivery',13,15,1,3.4,0xFF303D55,'Avenida da Liberdade 40, Lisbon',time:'10:00 – 18:00'),
      job('j3','Barista','Rose & Bean','Restaurant',10,12,0,5,0xFFC43E79,'Rua do Alecrim 22, Lisbon',time:'12:00 – 20:00'),
      job('j4','Retail Assistant','Lume Studio','Retail',11,14,2,4.5,0xFF8D6147,'Rua Garrett 20, Lisbon'),
      job('j5','Event Staff','Tejo Events','Events',11,14,3,2.8,0xFF5D56AC,'Praça do Comércio, Lisbon',hours:6,time:'16:00 – 22:00'),
      job('j6','Kitchen Assistant','Casa do Bairro','Restaurant',10,12,1,1.8,0xFFD47732,'Rua da Prata 34, Lisbon'),
      job('j7','Warehouse Operative','Porto Parcel','Other',12,14,4,6,0xFF467EAC,'Porto, Portugal',match:false,city:'Porto, Portugal'),
      job('j8','Receptionist','Maré Hotel','Other',11,13,2,2.3,0xFF087F8C,'Avenida de Roma, Lisbon'),
      job('j9','Sales Assistant','Brisa Market','Retail',10,12,0,2.2,0xFF4974A5,'Cascais, Portugal',city:'Cascais, Portugal'),
      job('j10','Waiter / Waitress','Prato Social','Restaurant',10,12,3,3.1,0xFFB0643D,'Rua da Bica, Lisbon'),
    ];
  }
  JobCatalog load()=>_catalog;
  JobCatalog toggleJob(String id){ final next={..._catalog.bookmarks}; if(!next.add(id))next.remove(id); return _catalog=_catalog.copyWith(bookmarks:next); }
  JobCatalog toggleCompany(String company){final next={..._catalog.savedCompanies};if(!next.add(company))next.remove(company);return _catalog=_catalog.copyWith(savedCompanies:next);}
  JobCatalog apply(String id){if(_catalog.find(id)==null)throw StateError('Job not found');if(_catalog.applications.containsKey(id))return _catalog;
    return _catalog=_catalog.copyWith(applications:{..._catalog.applications,id:ApplicationStatus.pending});}
}

import '../../domain/entities/worker_profile.dart';
class ProfileDummyDataSource {
  ProfileDummyDataSource({required String name,required String email})
    :_profile=WorkerProfile(name:name.trim().isEmpty?'Alex Johnson':name,email:email,phone:'+351 912 345 678',
      city:'Lisbon, Portugal',about:'Reliable and friendly professional with hospitality, retail and customer service experience.',
      skills:const ['Customer service','Food preparation','Delivery','Teamwork','Cash handling'],
      experience:const [Experience('Barista','Alfama Coffee','Jun – Aug 2024',0xFF16795C),Experience('Delivery driver','Swift Lisbon','Mar – May 2024',0xFF303D55)],
      days:const {'Monday','Tuesday','Thursday','Saturday','Sunday'},startTime:'08:00',endTime:'20:00',
      lastMinute:true,flexLocation:true,emailNotifications:true,pushNotifications:true);
  WorkerProfile _profile;
  WorkerProfile load()=>_profile;
  WorkerProfile save(WorkerProfile value)=>_profile=value;
}

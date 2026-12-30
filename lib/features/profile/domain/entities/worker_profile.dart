class Experience {
  const Experience(this.role,this.company,this.period,this.colorValue);
  final String role,company,period;final int colorValue;
}
class WorkerProfile {
  const WorkerProfile({required this.name,required this.email,required this.phone,required this.city,required this.about,
    required this.skills,required this.experience,required this.days,required this.startTime,required this.endTime,
    required this.lastMinute,required this.flexLocation,required this.emailNotifications,required this.pushNotifications});
  final String name,email,phone,city,about,startTime,endTime;
  final List<String> skills;final List<Experience> experience;final Set<String> days;
  final bool lastMinute,flexLocation,emailNotifications,pushNotifications;
  WorkerProfile copyWith({String? name,String? email,String? phone,String? city,String? about,List<String>? skills,
    List<Experience>? experience,Set<String>? days,String? startTime,String? endTime,bool? lastMinute,bool? flexLocation,
    bool? emailNotifications,bool? pushNotifications})=>WorkerProfile(
      name:name??this.name,email:email??this.email,phone:phone??this.phone,city:city??this.city,about:about??this.about,
      skills:skills??this.skills,experience:experience??this.experience,days:days??this.days,startTime:startTime??this.startTime,endTime:endTime??this.endTime,
      lastMinute:lastMinute??this.lastMinute,flexLocation:flexLocation??this.flexLocation,emailNotifications:emailNotifications??this.emailNotifications,pushNotifications:pushNotifications??this.pushNotifications);
}

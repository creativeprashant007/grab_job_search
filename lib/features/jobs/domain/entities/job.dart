class Job {
  const Job({required this.id,required this.title,required this.company,required this.category,
    required this.city,required this.address,required this.distanceKm,required this.date,
    required this.time,required this.hours,required this.minRate,required this.maxRate,
    required this.colorValue,required this.description,required this.responsibilities,
    this.rating=4.8,this.match=true});
  final String id,title,company,category,city,address,time,description;
  final double distanceKm,minRate,maxRate,rating;
  final DateTime date;
  final int hours,colorValue;
  final List<String> responsibilities;
  final bool match;
  double get estimatedPay => hours*(minRate+maxRate)/2;
  String get pay => '€${minRate.toStringAsFixed(2)} – €${maxRate.toStringAsFixed(2)}/h';
  String get dateLabel {
    const months=['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    const days=['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
    return '${days[date.weekday-1]}, ${date.day} ${months[date.month-1]} ${date.year}';
  }
}
enum ApplicationStatus { pending,accepted,rejected,expired }
extension ApplicationLabel on ApplicationStatus {
  String get label => name[0].toUpperCase()+name.substring(1);
}
class JobCatalog {
  const JobCatalog({required this.jobs,required this.bookmarks,required this.savedCompanies,required this.applications});
  final List<Job> jobs;
  final Set<String> bookmarks,savedCompanies;
  final Map<String,ApplicationStatus> applications;
  Job? find(String id) {
    for(final job in jobs) { if(job.id==id)return job; }
    return null;
  }
  JobCatalog copyWith({Set<String>? bookmarks,Set<String>? savedCompanies,Map<String,ApplicationStatus>? applications})=>JobCatalog(
    jobs:jobs,bookmarks:bookmarks??this.bookmarks,savedCompanies:savedCompanies??this.savedCompanies,applications:applications??this.applications);
}

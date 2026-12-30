class HomeNotice {
  const HomeNotice(this.id,this.title,this.message,this.time,{this.read=false});
  final String id,title,message,time;final bool read;
  HomeNotice markRead()=>HomeNotice(id,title,message,time,read:true);
}
class HomeData {
  const HomeData({required this.categories,required this.featuredIds,required this.notices});
  final List<String> categories,featuredIds;final List<HomeNotice> notices;
}

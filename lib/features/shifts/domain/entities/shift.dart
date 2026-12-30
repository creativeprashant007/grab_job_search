enum ShiftStatus { upcoming,pending,working,onBreak,completed,cancelled }
extension ShiftStatusLabel on ShiftStatus {
  String get label=>switch(this){ShiftStatus.upcoming=>'Confirmed',ShiftStatus.onBreak=>'On break',_=>name[0].toUpperCase()+name.substring(1)};
}
class Shift {
  const Shift({required this.id,required this.jobId,required this.status,this.checkIn,this.breakStart,
    this.breakDuration=Duration.zero,this.end,this.finalPay});
  final String id,jobId;final ShiftStatus status;
  final DateTime? checkIn,breakStart,end;final Duration breakDuration;final double? finalPay;
  Duration breakAt(DateTime now)=>breakDuration+(breakStart==null?Duration.zero:now.difference(breakStart!));
  Duration workedAt(DateTime now){
    if(checkIn==null)return Duration.zero;
    final duration=(end??now).difference(checkIn!)-breakAt(end??now);
    return duration.isNegative?Duration.zero:duration;
  }
  Shift update({required ShiftStatus status,DateTime? checkIn,DateTime? breakStart,Duration? breakDuration,DateTime? end,double? finalPay})=>
    Shift(id:id,jobId:jobId,status:status,checkIn:checkIn??this.checkIn,
      breakStart:breakStart,breakDuration:breakDuration??this.breakDuration,end:end??this.end,finalPay:finalPay??this.finalPay);
}

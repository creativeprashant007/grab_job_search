import '../../domain/entities/shift.dart';
class ShiftsDummyDataSource {
  List<Shift> _shifts=const [
    Shift(id:'s1',jobId:'j1',status:ShiftStatus.upcoming),
    Shift(id:'s2',jobId:'j2',status:ShiftStatus.upcoming),
    Shift(id:'s3',jobId:'j4',status:ShiftStatus.pending),
    Shift(id:'s4',jobId:'j3',status:ShiftStatus.completed,finalPay:88),
    Shift(id:'s5',jobId:'j5',status:ShiftStatus.cancelled,finalPay:0),
    Shift(id:'s6',jobId:'j6',status:ShiftStatus.completed,finalPay:88),
  ];
  List<Shift> load()=>List.unmodifiable(_shifts);
  List<Shift> action(String id,ShiftStatus next,{double hourlyRate=0}){
    final now=DateTime.now();
    _shifts=[for(final shift in _shifts)
      if(shift.id!=id)shift else _transition(shift,next,now,hourlyRate)];
    return load();
  }
  Shift _transition(Shift old,ShiftStatus next,DateTime now,double hourlyRate){
    if(next==ShiftStatus.working&&old.status==ShiftStatus.upcoming) {
      if(_shifts.any((s)=>s.status==ShiftStatus.working||s.status==ShiftStatus.onBreak))throw StateError('Finish the active shift first.');
      return old.update(status:next,checkIn:now);
    }
    if(next==ShiftStatus.onBreak&&old.status==ShiftStatus.working)return old.update(status:next,breakStart:now);
    if(next==ShiftStatus.working&&old.status==ShiftStatus.onBreak)return old.update(status:next,breakDuration:old.breakAt(now));
    if(next==ShiftStatus.completed&&old.status==ShiftStatus.working)return old.update(status:next,end:now,
      finalPay:old.workedAt(now).inSeconds/3600*hourlyRate);
    throw StateError('This shift action is not available.');
  }
}

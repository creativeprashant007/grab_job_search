import 'package:flutter_bloc/flutter_bloc.dart';
enum IndexTab {home,shifts,wallet,messages,profile}
sealed class IndexEvent {const IndexEvent();}
class IndexTabSelected extends IndexEvent{const IndexTabSelected(this.tab);final IndexTab tab;}
class IndexBloc extends Bloc<IndexEvent,IndexTab>{
  IndexBloc():super(IndexTab.home){on<IndexTabSelected>((event,emit)=>emit(event.tab));}
}

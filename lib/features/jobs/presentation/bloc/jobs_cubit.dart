import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/job.dart';
import '../../domain/usecases/jobs_usecases.dart';
class JobsCubit extends Cubit<JobCatalog> {
  JobsCubit(this.useCases):super(const JobCatalog(jobs:[],bookmarks:{},savedCompanies:{},applications:{}));
  final JobsUseCases useCases;
  Future<void> load()async{final result=await useCases.load();if(!isClosed)emit(result);}
  Future<void> bookmark(String id)async{final result=await useCases.bookmark(id);if(!isClosed)emit(result);}
  Future<void> saveCompany(String company)async{final result=await useCases.saveCompany(company);if(!isClosed)emit(result);}
  Future<void> apply(String id)async{final result=await useCases.apply(id);if(!isClosed)emit(result);}
}

import 'package:flutter_test/flutter_test.dart';
import 'package:grab_job_search/features/index/presentation/bloc/index_bloc.dart';
import 'package:grab_job_search/features/jobs/data/data_sources/jobs_dummy_data_source.dart';
import 'package:grab_job_search/features/jobs/domain/entities/job.dart';
import 'package:grab_job_search/features/shifts/data/data_sources/shifts_dummy_data_source.dart';
import 'package:grab_job_search/features/shifts/domain/entities/shift.dart';
import 'package:grab_job_search/features/messages/data/data_sources/messages_dummy_data_source.dart';

void main() {
  test('index BLoC switches tab', () async {
    final bloc = IndexBloc();
    final selected = bloc.stream.first;
    bloc.add(const IndexTabSelected(IndexTab.wallet));
    expect(await selected, IndexTab.wallet);
    await bloc.close();
  });
  test('bookmarks and application changes share a catalog', () {
    final source = JobsDummyDataSource();
    final initial = source.load();
    final job = initial.jobs.firstWhere((j) => !initial.applications.containsKey(j.id));
    final saved = initial.bookmarks.contains(job.id);
    expect(source.toggleJob(job.id).bookmarks.contains(job.id), !saved);
    expect(source.apply(job.id).applications[job.id], ApplicationStatus.pending);
    expect(source.apply(job.id).applications[job.id], ApplicationStatus.pending);
  });
  test('shift validates transitions and completes after break', () {
    final source = ShiftsDummyDataSource();
    final id = source.load().firstWhere((s) => s.status == ShiftStatus.upcoming).id;
    expect(() => source.action(id, ShiftStatus.onBreak), throwsStateError);
    expect(source.action(id, ShiftStatus.working).firstWhere((s) => s.id == id).status, ShiftStatus.working);
    expect(source.action(id, ShiftStatus.onBreak).firstWhere((s) => s.id == id).status, ShiftStatus.onBreak);
    source.action(id, ShiftStatus.working);
    final done = source.action(id, ShiftStatus.completed, hourlyRate: 11).firstWhere((s) => s.id == id);
    expect(done.status, ShiftStatus.completed);
    expect(done.finalPay, greaterThanOrEqualTo(0));
  });
  test('message read and reply are reflected in the inbox', () {
    final source = MessagesDummyDataSource();
    final thread = source.load().first;
    expect(source.read(thread.id).firstWhere((t) => t.id == thread.id).unread, 0);
    expect(source.send(thread.id, 'Thanks!').firstWhere((t) => t.id == thread.id).messages.last.text, 'Thanks!');
  });
}

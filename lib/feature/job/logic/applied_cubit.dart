import 'package:craftechy_app/feature/job/data/models/apply_model.dart';
import 'package:craftechy_app/feature/job/data/repository/apply_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


part 'applied_state.dart';

class AppliedCubit extends Cubit<AppliedState> {
  final ApplyRepository repository;
  AppliedCubit(this.repository) : super(AppliedInitial());

  Future<void> fetchApplies() async {
    emit(AppliedLoading());
    try {
      final applies = await repository.fetchApply();
      emit(AppliedLoaded(applies));
    } catch (e) {
      emit(AppliedError(e.toString()));
    }
  }
}

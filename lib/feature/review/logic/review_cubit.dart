import 'package:craftechy_app/feature/review/data/model/get_in_touch_model.dart';
import 'package:craftechy_app/feature/review/data/repository/get_in_touch_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'review_state.dart';

class ReviewCubit extends Cubit<ReviewState> {
  final GetInTouchRepository repository;

  ReviewCubit(this.repository) : super(ReviewInitial());

  Future<void> fetchReviews() async {
    emit(ReviewLoading());
    try {
      final reviews = await repository.getReviews(); // already List<JobModel>
      emit(ReviewLoaded(reviews));
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

}

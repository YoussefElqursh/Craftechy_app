import 'package:craftechy_app/feature/review/data/data_source/review_service_supabase.dart';
import 'package:craftechy_app/feature/review/data/model/get_in_touch_model.dart';

class GetInTouchRepository {
  final ReviewServiceSupabase _service = ReviewServiceSupabase();

  Future<List<GetInTouchModel>> getReviews() => _service.getReviews();
}
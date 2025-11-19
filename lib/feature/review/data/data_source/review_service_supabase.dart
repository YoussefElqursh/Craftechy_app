import 'package:craftechy_app/feature/review/data/model/get_in_touch_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ReviewServiceSupabase {
  final SupabaseClient client = Supabase.instance.client;
  final String _tableName = 'get_in_touch';

  Future<List<GetInTouchModel>> getReviews() async {
    final result = await client.from(_tableName).select();
    return  (result as List).map((e) => GetInTouchModel.fromJson(e)).toList();
  }
}
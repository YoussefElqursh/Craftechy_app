import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/feature/review/data/repository/get_in_touch_repository.dart';
import 'package:craftechy_app/feature/review/logic/review_cubit.dart';
import 'package:craftechy_app/feature/review/ui/widget/review_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReviewCubit(GetInTouchRepository())..fetchReviews(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColor.whiteColor),
            onPressed: () => context.go('/'),
          ),
          title: Text(
            'Reviews',
            style: TextStyle(
              fontSize: 24.0.sp,
              color: AppColor.whiteColor,
              fontWeight: FontWeightHelper.medium,
            ),
          ),
        ),
        body: BlocBuilder<ReviewCubit, ReviewState>(
          builder: (context, state) {
            final cubit = context.read<ReviewCubit>();
            if (state is ReviewLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColor.greenColor50),
              );
            } else if (state is ReviewLoaded) {
              final reviews = state.reviews;
              if (reviews.isEmpty) {
                return RefreshIndicator(
                  onRefresh: () async => cubit.fetchReviews(),
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 250),
                      Center(
                        child: Text(
                          'No reviews found',
                          style: TextStyle(color: AppColor.whiteColor),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async => cubit.fetchReviews(),
                color: AppColor.greenColor50,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: reviews.length,
                  itemBuilder: (context, index) {
                    final review = reviews[index];
                    return ReviewItemWidget(review: review, cubit: cubit);
                  },
                ),
              );
            } else if (state is ReviewError) {
              return RefreshIndicator(
                onRefresh: () async => cubit.fetchReviews(),
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(height: 250.h),
                    Center(
                      child: Text(
                        'Error: ${state.message}',
                        style: const TextStyle(color: AppColor.whiteColor),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return const Center(
                child: Text('Press refresh to load Reviews.'),
              );
            }
          },
        ),
      ),
    );
  }
}

import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/routing/routes.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/feature/job/data/models/job_model.dart';
import 'package:craftechy_app/feature/job/data/repository/apply_repository.dart';
import 'package:craftechy_app/feature/job/logic/applied_cubit.dart';
import 'package:craftechy_app/feature/job/ui/widget/apply_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AppliedScreen extends StatelessWidget {
  const AppliedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = GoRouterState.of(context).extra;
    final JobModel job;
    if (data == null) {
      return const Scaffold(body: Center(child: Text('Job details not found')));
    }
    if (data is JobModel) {
      job = JobModel(
        id: data.id,
        jobTitle: data.jobTitle,
        jobDescription: data.jobDescription,
        iconPath: data.iconPath,
        jobRequirements: data.jobRequirements,
        jobBenefits: data.jobBenefits,
        jobLocation: data.jobLocation,
        jobType: data.jobType,
        jobSalary: data.jobSalary,
      );
    } else {
      return const Scaffold(body: Center(child: Text('Job details not found')));
    }
    return BlocProvider(
      create: (context) => AppliedCubit(ApplyRepository())..fetchApplies(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColor.whiteColor),
            onPressed: () => context.go(Routes.jobRoute),
          ),
          title: Text(
            job.jobTitle,
            style: TextStyle(
              fontSize: 24.0.sp,
              color: AppColor.whiteColor,
              fontWeight: FontWeightHelper.medium,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        body: BlocBuilder<AppliedCubit, AppliedState>(
          builder: (context, state) {
            final cubit = context.read<AppliedCubit>();

            // LOADING
            if (state is AppliedLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColor.greenColor50),
              );
            }

            // LOADED SUCCESSFULLY
            else if (state is AppliedLoaded) {
              final applies = state.applies;

              if (applies.isEmpty) {
                return RefreshIndicator(
                  onRefresh: () async => cubit.fetchApplies(),
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 250),
                      Center(
                        child: Text(
                          'No jobs found',
                          style: TextStyle(color: AppColor.whiteColor),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async => cubit.fetchApplies(),
                color: AppColor.greenColor50,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: applies.length,
                  itemBuilder: (context, index) {
                      final apply = applies[index];
                      if(job.id == apply.jobId) {
                        return ApplyItemWidget(apply: apply);
                      }
                      return const SizedBox.shrink();
                  },
                ),
              );
            }

            // ERROR
            else if (state is AppliedError) {
              return RefreshIndicator(
                onRefresh: () async => cubit.fetchApplies(),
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
            }

            // INITIAL
            else {
              return const Center(
                child: Text('Press refresh to load jobs.'),
              );
            }
          },
        ),
      ),
    );
  }
}

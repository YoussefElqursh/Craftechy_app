import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/feature/job/data/repository/job_repository.dart';
import 'package:craftechy_app/feature/job/logic/job_cubit.dart';
import 'package:craftechy_app/feature/job/ui/widget/add_job_widget.dart';
import 'package:craftechy_app/feature/job/ui/widget/job_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class JobScreen extends StatelessWidget {
  const JobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => JobCubit(JobRepository())..fetchJobs(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColor.whiteColor),
            onPressed: () => context.go('/'),
          ),
          title: Text(
            'Open Jobs',
            style: TextStyle(
              fontSize: 24.0.sp,
              color: AppColor.whiteColor,
              fontWeight: FontWeightHelper.medium,
            ),
          ),
        ),
        body: BlocBuilder<JobCubit, JobState>(
          builder: (context, state) {
            final cubit = context.read<JobCubit>();

            if (state is JobLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColor.greenColor50),
              );
            } else if (state is JobLoaded) {
              final jobs = state.jobs;
              if (jobs.isEmpty) {
                return RefreshIndicator(
                  onRefresh: () async => cubit.fetchJobs(),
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
                onRefresh: () async => cubit.fetchJobs(),
                color: AppColor.greenColor50,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: jobs.length,
                  itemBuilder: (context, index) {
                    final job = jobs[index];
                    return JobItemWidget(job: job, cubit: cubit);
                  },
                ),
              );
            } else if (state is JobError) {
              return RefreshIndicator(
                onRefresh: () async => cubit.fetchJobs(),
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
              return const Center(child: Text('Press refresh to load jobs.'));
            }
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              isDismissible: true,
              useSafeArea: true,
              constraints: BoxConstraints(
                minWidth: MediaQuery.of(context).size.width,
                maxWidth: MediaQuery.of(context).size.width,
                maxHeight: MediaQuery.of(context).size.height / 2,
                minHeight: MediaQuery.of(context).size.height / 2,
              ),
              backgroundColor: AppColor.grayColor10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
              ),
              builder: (context) => Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                  top: 16.h,
                  left: 20.w,
                  right: 20.w,
                ),
                child: BlocProvider(
                  create: (context) => JobCubit(JobRepository()),
                  child: AddJobWidget(),
                ),
              ),
            );
          },
          backgroundColor: AppColor.greenColor50,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(Icons.add, color: AppColor.grayColor15, size: 22.sp),
        ),
      ),
    );
  }
}

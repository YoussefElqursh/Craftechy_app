import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/feature/project/data/repository/project_repository.dart';
import 'package:craftechy_app/feature/project/logic/project_cubit.dart';
import 'package:craftechy_app/feature/project/ui/widget/add_project_widget.dart';
import 'package:craftechy_app/feature/project/ui/widget/project_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProjectScreen extends StatelessWidget {
  const ProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProjectCubit(ProjectRepository())..fetchProjects(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColor.whiteColor),
            onPressed: () => context.go('/'),
          ),
          title: Text(
            'Projects',
            style: TextStyle(
              fontSize: 24.0.sp,
              color: AppColor.whiteColor,
              fontWeight: FontWeightHelper.medium,
            ),
          ),
        ),
        body: BlocBuilder<ProjectCubit, ProjectState>(
          builder: (context, state) {
            final cubit = context.read<ProjectCubit>();
            if (state is ProjectLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColor.greenColor50),
              );
            } else if (state is ProjectLoaded) {
              final projects = state.projects;
              if (projects.isEmpty) {
                return RefreshIndicator(
                  onRefresh: () async => cubit.fetchProjects(),
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 250),
                      Center(
                        child: Text(
                          'No projects found',
                          style: TextStyle(color: AppColor.whiteColor),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async => cubit.fetchProjects(),
                color: AppColor.greenColor50,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: projects.length,
                  itemBuilder: (context, index) {
                    final project = projects[index];
                    return ProjectItemWidget(project: project, cubit: cubit);
                  },
                ),
              );
            } else if (state is ProjectError) {
              return RefreshIndicator(
                onRefresh: () async => cubit.fetchProjects(),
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
                child: Text('Press refresh to load Projects.'),
              );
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
                  create: (context) => ProjectCubit(ProjectRepository()),
                  child: AddProjectWidget(),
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

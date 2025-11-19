import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/constant/spacing_helper.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/core/widget/common_btn_widget.dart';
import 'package:craftechy_app/feature/job/data/models/job_model.dart';
import 'package:craftechy_app/feature/job/data/repository/job_repository.dart';
import 'package:craftechy_app/feature/job/logic/icon_cubit.dart';
import 'package:craftechy_app/feature/job/logic/job_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class AddJobWidget extends StatefulWidget {
  const AddJobWidget({super.key});

  @override
  State<AddJobWidget> createState() => _AddJobWidgetState();
}

class _AddJobWidgetState extends State<AddJobWidget> {
  final formKey = GlobalKey<FormState>();
  final jobTitleController = TextEditingController();
  final jobDescriptionController = TextEditingController();
  final jobRequirementsController = TextEditingController();
  final jobBenefitsController = TextEditingController();
  final jobLocationController = TextEditingController();
  final jobTypeController = TextEditingController();
  final jobSalaryController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    jobTitleController.dispose();
    jobDescriptionController.dispose();
    jobRequirementsController.dispose();
    jobBenefitsController.dispose();
    jobLocationController.dispose();
    jobTypeController.dispose();
    jobSalaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final jobCubit = context.read<JobCubit>();
    return BlocProvider(
      create: (_) => IconCubit()..loadIcons(),
      child: Builder(
        builder: (context) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionLabel('Select Icon'),
                  _IconDropdown(),
                  _SectionLabel('Job Title'),
                  _JobTextField(
                    controller: jobTitleController,
                    hintText: 'Job Title',
                  ),
                  _SectionLabel('Job Description'),
                  _JobTextField(
                    controller: jobDescriptionController,
                    hintText: 'Job Description',
                    maxLines: null,
                    isMultiline: true,
                  ),
                  _SectionLabel('Job Requirements'),
                  _JobTextField(
                    controller: jobRequirementsController,
                    hintText: 'Job Requirements',
                    maxLines: null,
                    isMultiline: true,
                  ),
                  _SectionLabel('Job Benefits'),
                  _JobTextField(
                    controller: jobBenefitsController,
                    hintText: 'Job Benefits',
                    maxLines: null,
                    isMultiline: true,
                  ),
                  _SectionLabel('Job Location'),
                  _JobTextField(
                    controller: jobLocationController,
                    hintText: 'Job Location',
                  ),
                  _SectionLabel('Job Type'),
                  _JobTextField(
                    controller: jobTypeController,
                    hintText: 'Job Type',
                  ),
                  _SectionLabel('Job Salary'),
                  _JobTextField(
                    controller: jobSalaryController,
                    hintText: 'Job Salary',
                    suffixIcon: Icon(
                      Icons.currency_pound,
                      color: AppColor.greenColor50,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CommonBtnWidget(
                        onPressed: () => context.pop(),
                        title: 'Cancel',
                        borderSide: BorderSide(color: AppColor.grayColor15),
                        textColor: AppColor.grayColor90,
                        color: AppColor.grayColor15,
                      ),
                      horizontalSpace(8.w),
                      CommonBtnWidget(
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            final iconPath =
                                context.read<IconCubit>().state.selectedIcon ??
                                "";

                            final job = JobModel(
                              iconPath: iconPath,
                              jobTitle: jobTitleController.text,
                              jobDescription: jobDescriptionController.text,
                              jobRequirements: jobRequirementsController.text,
                              jobBenefits: jobBenefitsController.text,
                              jobLocation: jobLocationController.text,
                              jobType: jobTypeController.text,
                              jobSalary: jobSalaryController.text,
                            );

                            final repo = JobRepository();
                            await repo.addJob(job);
                            jobCubit.fetchJobs();
                            if (context.mounted) context.pop(true);
                          }
                        },
                        title: 'Add Job',
                        borderSide: BorderSide.none,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

//
// ────────────────────────── PRIVATE SUBWIDGETS ──────────────────────────
//

class _SectionLabel extends StatelessWidget {
  final String text;

  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h, top: 16.h),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16.sp,
          color: AppColor.whiteColor,
          fontWeight: FontWeightHelper.medium,
        ),
      ),
    );
  }
}

class _IconDropdown extends StatelessWidget {
  const _IconDropdown();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IconCubit, IconState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return SizedBox(
          width: double.infinity,
          child: DropdownButton<String>(
            dropdownColor: AppColor.grayColor10,
            icon: const Icon(
              Icons.arrow_drop_down,
              color: AppColor.greenColor50,
            ),
            value: state.selectedIcon,
            isExpanded: true,
            underline: Container(height: 0),
            items: state.icons.map((iconPath) {
              return DropdownMenuItem<String>(
                value: iconPath,
                child: Row(
                  children: [
                    SvgPicture.asset(iconPath, width: 30.w, height: 30.h),
                    SizedBox(width: 10.w),
                    Text(
                      iconPath.split('/').last.replaceAll('.svg', ''),
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeightHelper.medium,
                        color: AppColor.grayColor90,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                context.read<IconCubit>().selectIcon(value);
              }
            },
          ),
        );
      },
    );
  }
}

class _JobTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int? maxLines;
  final bool isMultiline;
  final Widget? suffixIcon;

  const _JobTextField({
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
    this.isMultiline = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: TextFormField(
        controller: controller,
        style: TextStyle(
          fontSize: 16.sp,
          color: AppColor.grayColor90,
          fontWeight: FontWeightHelper.medium,
        ),
        keyboardType: isMultiline
            ? TextInputType.multiline
            : TextInputType.text,
        maxLines: maxLines,
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: AppColor.grayColor15),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: AppColor.grayColor15),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: AppColor.greenColor50),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Colors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Colors.red),
          ),
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 16.sp,
            color: AppColor.grayColor90,
            fontWeight: FontWeightHelper.medium,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 14.h,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a value';
          }
          return null;
        },
      ),
    );
  }
}

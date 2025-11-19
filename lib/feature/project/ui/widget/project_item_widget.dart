import 'package:cached_network_image/cached_network_image.dart';
import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/constant/spacing_helper.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/feature/project/data/model/project_model.dart';
import 'package:craftechy_app/feature/project/logic/project_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProjectItemWidget extends StatelessWidget {
  final ProjectModel project;
  final ProjectCubit cubit;

  const ProjectItemWidget({
    super.key,
    required this.project,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(project.id.toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade700,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (direction) async {
        // Ask before deleting
        final confirm = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppColor.grayColor15,
            title: const Text(
              'Delete Project',
              style: TextStyle(color: AppColor.whiteColor),
            ),
            content: const Text(
              'Are you sure you want to delete this Project?',
              style: TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: AppColor.greenColor50),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ),
            ],
          ),
        );
        return confirm ?? false;
      },
      onDismissed: (direction) async {
        await cubit.deleteProject(project.id!);
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColor.greenColor50,
            content: Text(
              'Project "${project.projectTitle}" deleted',
              style: TextStyle(color: AppColor.grayColor90),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
        color: AppColor.grayColor15,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 30,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
              ).copyWith(top: 30.h),
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: BorderSide(width: 1, color: AppColor.grayColor15),
                ),
              ),
              child: Text(
                project.projectHeader,
                style: TextStyle(
                  color: AppColor.grayColor60,
                  fontSize: 26.sp,
                  fontWeight: FontWeightHelper.medium,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              height: 223.h,
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: CachedNetworkImage(
                imageBuilder: (context, imageProvider) {
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
                imageUrl: project.projectImage,
                fit: BoxFit.contain,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(
                    color: AppColor.greenColor50,
                  ),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0.w),
              child: Text(
                project.projectTitle,
                style: TextStyle(
                  color: AppColor.grayColor90,
                  fontSize: 24.sp,
                  fontWeight: FontWeightHelper.medium,
                  height: 1.50,
                  letterSpacing: -0.14,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: ShapeDecoration(
                  color: AppColor.grayColor10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 200.w,
                      child: SelectableText(
                        project.projectLink,
                        style: TextStyle(
                          color: AppColor.grayColor60,
                          fontSize: 20.sp,
                          fontWeight: FontWeightHelper.regular,
                          height: 1.50,
                          letterSpacing: -0.12,
                          overflow: TextOverflow.ellipsis,
                        ),
                        maxLines: 2,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.copy,
                        color: AppColor.greenColor50,
                      ),
                      onPressed: () {
                        Clipboard.setData( ClipboardData(text: project.projectLink));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Copied!", style: TextStyle(color: AppColor.greenColor50),),backgroundColor: AppColor.grayColor15,),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                project.projectDescription,
                style: TextStyle(
                  color: AppColor.grayColor60,
                  fontSize: 18.sp,
                  fontWeight: FontWeightHelper.regular,
                  height: 1.50,
                ),
              ),
            ),
            verticalSpace(30.0),
          ],
        ),
      ),
    );
  }
}

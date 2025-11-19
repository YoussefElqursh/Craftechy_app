import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/routing/routes.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/feature/job/data/models/job_model.dart';
import 'package:craftechy_app/feature/job/logic/job_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class JobItemWidget extends StatelessWidget {
  const JobItemWidget({super.key, required this.job, required this.cubit});

  final JobCubit cubit;
  final JobModel job;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(job.id.toString()),

      /// Allow swipe both directions (L→R and R→L)
      direction: DismissDirection.horizontal,

      /// Background for LEFT → RIGHT (go to applied)
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: AppColor.greenColor50,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: const Icon(Icons.check_circle, color: Colors.white),
      ),

      /// Background for RIGHT → LEFT (delete)
      secondaryBackground: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade700,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),

      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          context.go(Routes.appliedRoute,  extra: job);
          return false;
        }

        if (direction == DismissDirection.endToStart) {
          /// RIGHT → LEFT → confirm delete
          final confirm = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: AppColor.grayColor15,
              title: const Text('Delete Job', style: TextStyle(color: AppColor.whiteColor)),
              content: const Text(
                'Are you sure you want to delete this job?',
                style: TextStyle(color: Colors.white70),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel', style: TextStyle(color: AppColor.greenColor50)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
                ),
              ],
            ),
          );
          return confirm ?? false;
        }

        return false;
      },

      onDismissed: (direction) async {
        if (direction == DismissDirection.endToStart) {
          await cubit.deleteJob(job.id!);
          // ignore: use_build_context_synchronously
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColor.greenColor50,
              content: Text('Job "${job.jobTitle}" deleted'),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      },

      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
        color: AppColor.grayColor15,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: ListTile(
          leading: SvgPicture.asset(job.iconPath),
          title: Text(
            job.jobTitle,
            style: const TextStyle(
              fontWeight: FontWeightHelper.bold,
              color: AppColor.whiteColor,
            ),
          ),
          subtitle: Text(
            '${job.jobType} • ${job.jobLocation}\n${job.jobDescription}',
            style: const TextStyle(color: Colors.white70),
          ),
          trailing: Text(
            '\$${job.jobSalary}',
            style: const TextStyle(color: AppColor.greenColor50),
          ),
        ),
      ),
    );
  }
}

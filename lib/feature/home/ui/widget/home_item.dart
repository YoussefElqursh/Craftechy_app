import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:go_router/go_router.dart';

class HomeItemWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final String route;

  const HomeItemWidget({
    super.key, required this.title, required this.icon, required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.go(route);
      },
      child: Container(
        width: 160.w,
        height: 160.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: ShapeDecoration(
          color: AppColor.grayColor15,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10,
          children: [
            Icon( icon, color: AppColor.greenColor50, size: 22.sp),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColor.whiteColor,
                fontSize: 18.sp,
                fontWeight: FontWeightHelper.regular,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
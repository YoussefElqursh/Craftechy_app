import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/feature/home/data/data.dart';
import 'package:craftechy_app/feature/home/ui/widget/home_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Craftechy',
          style: TextStyle(
            fontSize: 24.0.sp,
            color: AppColor.whiteColor,
            fontWeight: FontWeightHelper.medium,
          ),
        ),
      ),
      body: SafeArea(
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  double itemWidth = (constraints.maxWidth) / 2 - 16;
                  return Padding(
                    padding: EdgeInsets.only(top: 16.0.h),
                    child: Wrap(
                      runSpacing: 16.0.h,
                      spacing: 16.0.w,
                      children: List.generate(homeData.length, (index) {
                        return SizedBox(
                          width: itemWidth,
                          child: HomeItemWidget(
                            title: homeData[index]['title'],
                            icon: homeData[index]['icon'],
                            route: homeData[index]['route'],
                          ),
                        );
                      }),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

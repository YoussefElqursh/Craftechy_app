import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/feature/job/data/models/apply_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

class ApplyItemWidget extends StatelessWidget {
  final ApplyModel apply;

  const ApplyItemWidget({super.key, required this.apply});

  Future<void> sendEmail(String email) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        'subject': 'Hello!',
        'body': 'We will contact you soon. Thank you for your application. \nBest regards, \nCraftechy Team'
      },
    );

    try {
      final launched = await launchUrl(
        emailUri,
        mode: LaunchMode.externalApplication, // FORCE open Gmail
      );

      if (!launched) {
        throw 'Could not launch email app';
      }
    } catch (e) {

      // Fallback → Open Gmail app directly
      const gmail = "https://mail.google.com/mail/?view=cm&fs=1";
      await launchUrl(Uri.parse(gmail), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      color: AppColor.grayColor15,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8.h,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Name:',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: AppColor.greenColor50,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Text(
                    apply.name,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeightHelper.bold,
                      color: AppColor.greenColor50,
                    ),
                  ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Email:',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: AppColor.greenColor50,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        apply.email,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeightHelper.bold,
                          color: AppColor.greenColor50,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chat, color: AppColor.greenColor50),
                        onPressed: () => sendEmail(apply.email),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CV:',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: AppColor.greenColor50,
                  ),
                ),
                Container(
                  height: 400.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: AppColor.grayColor15,
                  ),
                  child: SfPdfViewer.network(apply.cvFile,),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

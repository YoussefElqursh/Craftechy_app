import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/feature/review/data/model/get_in_touch_model.dart';
import 'package:craftechy_app/feature/review/logic/review_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class ReviewItemWidget extends StatelessWidget {
  final GetInTouchModel review;
  final ReviewCubit cubit;

  const ReviewItemWidget({
    super.key,
    required this.review,
    required this.cubit,
  });

  Future<void> sendEmail(String email) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        'subject': 'Hello!',
        'body': 'I want to contact you.'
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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      color: AppColor.grayColor15,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 10,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(Icons.person, color: AppColor.greenColor50),
                const SizedBox(width: 8),
                Text(
                  'Reviewer: ',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColor.whiteColor,
                  ),
                ),
                Text(
                  review.fullName,
                  style: const TextStyle(color: AppColor.whiteColor),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(Icons.email, color: AppColor.greenColor50),
                const SizedBox(width: 8),
                Text(
                  'Email: ',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColor.whiteColor,
                  ),
                ),
                Text(
                  review.email,
                  style: const TextStyle(color: AppColor.whiteColor),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.chat, color: AppColor.greenColor50),
                  onPressed: () => sendEmail(review.email),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 10,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.monetization_on_outlined,
                      color: AppColor.greenColor50,
                    ),
                    const Text(
                      'Budget: ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.whiteColor,
                      ),
                    ),
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.greenColor50,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        review.budgetFrom.toString(),
                        style: const TextStyle(color: AppColor.grayColor15),
                      ),
                    ),
                    Text(
                      'to',
                      style: const TextStyle(color: AppColor.whiteColor),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.greenColor50,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        review.budgetTo.toString(),
                        style: const TextStyle(color: AppColor.grayColor15),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(Icons.message, color: AppColor.greenColor50),
                const SizedBox(width: 8),
                Text(
                  'Message: ',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColor.whiteColor,
                  ),
                ),
                Text(
                  review.message,
                  style: const TextStyle(color: AppColor.whiteColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

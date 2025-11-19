import 'dart:io';

import 'package:craftechy_app/core/constant/font_wight_helper.dart';
import 'package:craftechy_app/core/constant/spacing_helper.dart';
import 'package:craftechy_app/core/theme/color.dart';
import 'package:craftechy_app/core/widget/common_btn_widget.dart';
import 'package:craftechy_app/feature/project/data/model/project_model.dart';
import 'package:craftechy_app/feature/project/data/repository/project_repository.dart';
import 'package:craftechy_app/feature/project/logic/project_cubit.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:permission_handler/permission_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AddProjectWidget extends StatefulWidget {
  const AddProjectWidget({super.key});

  @override
  State<AddProjectWidget> createState() => _AddProjectWidgetState();
}

class _AddProjectWidgetState extends State<AddProjectWidget> {
  final formKey = GlobalKey<FormState>();
  final projectHeaderController = TextEditingController();
  final projectTitleController = TextEditingController();
  final projectDescriptionController = TextEditingController();
  final projectLinkController = TextEditingController();
  final projectImageController = TextEditingController();

  File? selectedImage;
  bool isUploading = false;

  final supabase = Supabase.instance.client;

  Future<void> pickAndUploadImage() async {
    PermissionStatus status;

    if (Platform.isAndroid) {
      // Detect SDK version
      final sdkInt = (await DeviceInfoPlugin().androidInfo).version.sdkInt;
      if (sdkInt >= 33) {
        status = await Permission.photos.request();
      } else {
        status = await Permission.storage.request();
      }
    } else {
      // iOS
      status = await Permission.photos.request();
    }

    if (!status.isGranted) {
      openAppSettings(); // optional: open settings for manual permission
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gallery access denied')));
      return;
    }

    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.gallery);

      if (picked == null) return; // User canceled

      setState(() => isUploading = true);

      final file = File(picked.path);
      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_${path.basename(picked.path)}';

      // Get public URL
      final publicUrl = supabase.storage
          .from('project_image')
          .getPublicUrl(fileName);

      setState(() {
        selectedImage = file;
        projectImageController.text = publicUrl;
        isUploading = false;
      });

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Image uploaded successfully')),
      );
    } catch (e) {
      setState(() => isUploading = false);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Upload failed: $e')));
    }
  }

  @override
  void dispose() {
    projectHeaderController.dispose();
    projectTitleController.dispose();
    projectImageController.dispose();
    projectDescriptionController.dispose();
    projectLinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final projectCubit = context.read<ProjectCubit>();
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      physics: const BouncingScrollPhysics(),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionLabel('Project Header'),
            _ProjectTextField(
              controller: projectHeaderController,
              hintText: 'Project Header',
            ),
            _SectionLabel('Project Title'),
            _ProjectTextField(
              controller: projectTitleController,
              hintText: 'Project Title',
            ),
            _SectionLabel('Project Description'),
            _ProjectTextField(
              controller: projectDescriptionController,
              hintText: 'Project Description',
              maxLines: null,
              isMultiline: true,
            ),
            _SectionLabel('Project Link'),
            _ProjectTextField(
              controller: projectLinkController,
              hintText: 'Project Link',
            ),
            _SectionLabel('Project Image'),
            // ✅ Upload button and image preview
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (selectedImage != null)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: Image.file(
                        selectedImage!,
                        height: 120.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ElevatedButton.icon(
                  onPressed: isUploading ? null : pickAndUploadImage,
                  icon: const Icon(Icons.upload_file),
                  label: Text(isUploading ? 'Uploading...' : 'Upload Image'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.greenColor50,
                    foregroundColor: AppColor.grayColor15,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
                if (projectImageController.text.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Text(
                      'Uploaded URL: ${projectImageController.text}',
                      style: TextStyle(
                        color: AppColor.grayColor90,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
              ],
            ),

            verticalSpace(16.h),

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
                    if (!formKey.currentState!.validate()) return;

                    final project = ProjectModel(
                      projectTitle: projectTitleController.text,
                      projectDescription: projectDescriptionController.text,
                      projectLink: projectLinkController.text,
                      projectImage: projectImageController.text,
                      projectHeader: projectHeaderController.text,
                    );

                    final repo = ProjectRepository();
                    await repo.addProject(project);
                    projectCubit.fetchProjects();
                    if (context.mounted) context.pop(true);
                  },
                  title: 'Add Project',
                  borderSide: BorderSide.none,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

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

class _ProjectTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int? maxLines;
  final bool isMultiline;

  const _ProjectTextField({
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
    this.isMultiline = false,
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

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageSource,
  });

  final String name;
  final String post;
  final String description;
  final String? imageSource;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox(
              width: 50.sp,
              height: 50.sp,
              child: _imageFromSource(
                imageSource,
                fallback: ColoredBox(
                  color: AppColors.lightGrey,
                  child: Icon(
                    Icons.person,
                    size: 32.sp,
                    color: AppColors.brandPrimary,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 20,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: 13,
                  color: AppColors.textPrimary,
                ),
                CustomText(
                  text: description,
                  fontSize: 12,
                  color: AppColors.textPrimary,
                ),
              ],
            ),
          ),
          Icon(Icons.more_horiz, color: AppColors.grey),
        ],
      ),
    );
  }
}

Widget _imageFromSource(String? source, {required Widget fallback}) {
  final imageSource = source?.trim() ?? '';
  if (imageSource.isEmpty) return fallback;

  final isNetworkImage =
      imageSource.startsWith('http://') || imageSource.startsWith('https://');

  Widget errorBuilder(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) {
    return fallback;
  }

  return isNetworkImage
      ? Image.network(
          imageSource,
          fit: BoxFit.cover,
          errorBuilder: errorBuilder,
        )
      : Image.asset(imageSource, fit: BoxFit.cover, errorBuilder: errorBuilder);
}

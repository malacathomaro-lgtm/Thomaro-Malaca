import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          Icon(Icons.person, size: 50.sp, color: AppColors.brandPrimary),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 20,
                  color: AppColors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: 13,
                  color: AppColors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: 12,
                  color: AppColors.black,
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

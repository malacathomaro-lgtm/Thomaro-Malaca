import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// One post in the newsfeed: avatar, name, date, post text,
// an optional image, and the like, comment, and share row.
// Enhancement 1: the image area uses the Image widget.
// Enhancement 2: the avatar uses a profile image.
// Enhancement 3: the like and comment buttons are widgets.

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.profileImage = 'assets/images/dp.png',
    this.postImage,
    required this.onLike,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final String profileImage;
  final String? postImage;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.surface,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar, name, and date.
            Row(
              children: [
                ClipOval(
                  child: SizedBox(
                    width: 40.r,
                    height: 40.r,
                    child: _imageFromSource(
                      profileImage,
                      fit: BoxFit.cover,
                      fallback: ColoredBox(
                        color: AppColors.lightGrey,
                        child: Icon(
                          Icons.person,
                          color: AppColors.brandPrimary,
                          size: 24.r,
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
                      CustomText(text: authorName, fontWeight: FontWeight.bold),
                      CustomText(
                        text: date,
                        fontSize: 13,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            // Post text.
            CustomText(text: text),
            SizedBox(height: 10.h),
            // Post image, shown only when the post has one.
            if (postImage != null && postImage!.trim().isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: SizedBox(
                  width: double.infinity,
                  height: 200.h,
                  child: _imageFromSource(
                    postImage,
                    fit: BoxFit.cover,
                    fallback: _imageFallback(),
                  ),
                ),
              ),
            SizedBox(height: 10.h),
            // Likes, comments, and shares.
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.brandPrimary,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$likes'),
                const Spacer(),
                Flexible(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: const CustomText(
                      text: '42 Comments   5 Shares',
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(),
            // Like, Comment, and Share buttons.
            // TODO (Enhancement 3): Change the like and comment icon
            // buttons into widget-based buttons. They are already
            // widgets below; style them to match the example output.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: _ActionButton(
                    icon: Icons.thumb_up_outlined,
                    label: 'Like',
                    onTap: onLike,
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onTap: () {},
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onTap: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            // Write a comment field.
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _imageFromSource(
  String? source, {
  required BoxFit fit,
  required Widget fallback,
}) {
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
      ? Image.network(imageSource, fit: fit, errorBuilder: errorBuilder)
      : Image.asset(imageSource, fit: fit, errorBuilder: errorBuilder);
}

Widget _imageFallback() {
  return Container(
    color: AppColors.lightGrey,
    alignment: Alignment.center,
    child: const CustomText(text: 'Image unavailable', color: AppColors.grey),
  );
}

// A small like, comment, or share button.
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          children: [
            Icon(icon, color: AppColors.grey, size: 20),
            SizedBox(width: 6.w),
            CustomText(text: label, color: AppColors.grey),
          ],
        ),
      ),
    );
  }
}

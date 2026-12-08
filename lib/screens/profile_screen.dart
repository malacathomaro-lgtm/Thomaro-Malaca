import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const String _name = 'Thomaro Jhay Malaca';
  static const String _profileImage = 'assets/images/dp.png';
  static const String _coverImage = 'assets/images/view.png';
  static const List<String> _photos = [
    'assets/images/5g.png',
    'assets/images/bay.png',
    'assets/images/cr.png',
    'assets/images/jeo.png',
    'assets/images/selfie.png',
    'assets/images/selfie2.png',
  ];

  bool _isFollowing = false;
  int _likes = 100;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _profileHeader(),
          TabBar(
            labelColor: AppColors.brandPrimary,
            unselectedLabelColor: AppColors.grey,
            indicatorColor: AppColors.brandPrimary,
            tabs: const [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [_postsTab(), _aboutTab(), _photosTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 178.h,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: 146.h,
                child: _imageFromSource(
                  _coverImage,
                  fit: BoxFit.cover,
                  fallback: _coverFallback(),
                ),
              ),
              Positioned(
                left: 18.w,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: SizedBox(
                      width: 88.r,
                      height: 88.r,
                      child: _imageFromSource(
                        _profileImage,
                        fit: BoxFit.cover,
                        fallback: _profileFallback(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: _name,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              SizedBox(height: 4.h),
              Wrap(
                spacing: 5.w,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: const [
                  Text('1,248', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('followers'),
                  SizedBox(width: 8),
                  Text('386', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('following'),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      label: _isFollowing ? 'Following' : 'Follow',
                      icon: _isFollowing ? Icons.check : Icons.person_add_alt_1,
                      isPrimary: true,
                      onPressed: () {
                        setState(() {
                          _isFollowing = !_isFollowing;
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: CustomButton(
                      label: 'Message',
                      icon: Icons.message_outlined,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Messaging is not available yet.'),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _postsTab() {
    return ListView(
      padding: EdgeInsets.only(bottom: 12.h),
      children: [
        PostCard(
          authorName: _name,
          date: 'Today',
          text: 'Sunday Reset.',
          likes: _likes,
          profileImage: _profileImage,
          postImage: 'assets/images/selfie2.png',
          onLike: () {
            setState(() {
              _likes++;
            });
          },
        ),
        PostCard(
          authorName: _name,
          date: 'October 11',
          text: 'Lebron James is the GOAT!',
          likes: 54,
          profileImage: _profileImage,
          onLike: () {},
        ),
      ],
    );
  }

  Widget _aboutTab() {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        Card(
          color: AppColors.surface,
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomText(
                  text: 'About me',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                SizedBox(height: 10.h),
                const CustomText(
                  text:
                      'Student, interested in technology, love playing pc games, and i love going to the gym.',
                  color: AppColors.textPrimary,
                ),
                SizedBox(height: 14.h),
                const Divider(),
                _aboutDetail(
                  Icons.sports_basketball,
                  'Interests',
                  'Basketball',
                ),
                _aboutDetail(
                  Icons.music_note_outlined,
                  'Hobby',
                  'Loves listening to music',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _aboutDetail(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Icon(icon, color: AppColors.brandPrimary, size: 22.r),
          SizedBox(width: 12.w),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: value),
                ],
              ),
              style: const TextStyle(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _photosTab() {
    return GridView.builder(
      padding: EdgeInsets.all(8.w),
      itemCount: _photos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 4.w,
        mainAxisSpacing: 4.w,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: _imageFromSource(
            _photos[index],
            fit: BoxFit.cover,
            fallback: _photoFallback(),
          ),
        );
      },
    );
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

  Widget _coverFallback() {
    return Container(
      color: AppColors.brandDark,
      alignment: Alignment.center,
      child: Icon(
        Icons.image_outlined,
        color: AppColors.textPrimary,
        size: 36.r,
      ),
    );
  }

  Widget _profileFallback() {
    return ColoredBox(
      color: AppColors.lightGrey,
      child: Icon(Icons.person, color: AppColors.brandPrimary, size: 54.r),
    );
  }

  Widget _photoFallback() {
    return ColoredBox(
      color: AppColors.lightGrey,
      child: Icon(
        Icons.image_not_supported_outlined,
        color: AppColors.grey,
        size: 32.r,
      ),
    );
  }
}

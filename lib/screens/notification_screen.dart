import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<_NotificationDetails> _notifications = [
    _NotificationDetails(
      name: 'Arjay Postor',
      post: 'Walang kanin buseng!',
      description: 'Arjay reacted to your post.',
    ),
    _NotificationDetails(
      name: 'Kristan Rivera',
      post: 'Kapagod mag valo hays😭.',
      description: 'Kristan commented on your post.',
    ),
    _NotificationDetails(
      name: 'Lance Quinones',
      post: 'Too good to say goodbyes.',
      description: 'Lance liked your photo.',
    ),
    _NotificationDetails(
      name: 'Ricci Valdez',
      post: 'Taking a break and enjoying the view.',
      description: 'Ricci mentioned you in a comment.',
    ),
    _NotificationDetails(
      name: 'Franz Sandoval',
      post: 'Merry Christmas and Happy Holidays to all!',
      description: 'Franz reacted to your post.',
    ),
    _NotificationDetails(
      name: 'John Wayne Laxa',
      post: '30 but feeling 16. Time flies so fast.',
      description: 'John liked your post.',
    ),
    _NotificationDetails(
      name: 'Jeremie Austria',
      post: 'At ako pa ba? Hays! 😭',
      description: 'Jeremie commented on your post.',
    ),
    _NotificationDetails(
      name: 'Sayl Gaufo',
      post: 'Talo nanaman sa sugal Hays! 😭',
      description: 'Sayl shared your post.',
    ),
    _NotificationDetails(
      name: 'Thomaro Jhay Malaca',
      post: 'Lebron James is the GOAT!',
      description: 'You shared a new post.',
    ),
    _NotificationDetails(
      name: 'Arjay Postor',
      post: 'Walang kanin buseng!',
      description: 'Arjay added a new photo.',
    ),
    _NotificationDetails(
      name: 'Kristan Rivera',
      post: 'Kapagod mag valo hays😭.',
      description: 'Kristan and 3 others reacted to your post.',
    ),
    _NotificationDetails(
      name: 'Lance Quinones',
      post: 'Too good to say goodbyes.',
      description: 'Lance sent you a friend request.',
    ),
    _NotificationDetails(
      name: 'Ricci Valdez',
      post: 'Taking a break and enjoying the view.',
      description: 'Ricci replied to your comment.',
    ),
    _NotificationDetails(
      name: 'Franz Sandoval',
      post: 'Merry Christmas and Happy Holidays to all!',
      description: 'Franz mentioned you in a post.',
    ),
    _NotificationDetails(
      name: 'John Wayne Laxa',
      post: '30 but feeling 16. Time flies so fast.',
      description: 'John invited you to an event.',
    ),
    _NotificationDetails(
      name: 'Jeremie Austria',
      post: 'At ako pa ba? Hays! 😭',
      description: 'Jeremie reacted to your comment.',
    ),
    _NotificationDetails(
      name: 'Sayl Gaufo',
      post: 'Talo nanaman sa sugal Hays! 😭',
      description: 'Sayl commented on your photo.',
    ),
    _NotificationDetails(
      name: 'Thomaro Jhay Malaca',
      post: 'Lebron James is the GOAT!',
      description: 'Your post is getting noticed.',
    ),
    _NotificationDetails(
      name: 'Arjay Postor',
      post: 'Walang kanin buseng!',
      description: 'Arjay and 2 others liked your post.',
    ),
    _NotificationDetails(
      name: 'Thomaro Jhay Malaca',
      post: 'Enjoying the little things in life.',
      description: 'Thomaro shared a new post.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final notification = _notifications[index];
          return notif.Notification(
            name: notification.name,
            post: notification.post,
            description: notification.description,
          );
        },
        separatorBuilder: (context, index) =>
            Divider(height: 1, indent: 75.w, color: AppColors.lightGrey),
      ),
    );
  }
}

class _NotificationDetails {
  const _NotificationDetails({
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;
}

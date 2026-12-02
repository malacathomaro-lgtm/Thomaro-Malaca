import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.profileAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String profileAsset;
  final String? imageAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Thomaro Jhay Malaca',
      date: 'October 11',
      text: 'Lebron James is the GOAT!',
      likes: 100,
      profileAsset: 'assets/images/dp.png',
      imageAsset: null,
    ),
    Post(
      authorName: "Arjay Postor",
      date: 'December 2',
      text: 'Walang kanin buseng!',
      likes: 200,
      profileAsset: 'assets/images/postordp.png.png',
      imageAsset: 'assets/images/images.jpg',
    ),
    Post(
      authorName: 'Kristan Rivera',
      date: 'December 1',
      text: 'Kapagod mag valo hays😭.',
      likes: 38,
      profileAsset: 'assets/images/tandp.png.png',
      imageAsset: 'assets/images/valo ls.png',
    ),
    Post(
      authorName: 'Lance Quinones',
      date: 'November 30',
      text: 'Too good to say goodbyes.',
      likes: 57,
      profileAsset: 'assets/images/kerwin.png',
    ),
    Post(
      authorName: 'Ricci Valdez',
      date: 'November 29',
      text: 'Taking a break and enjoying the view.',
      likes: 84,
      profileAsset: 'assets/images/kerwin.png',
      imageAsset: 'assets/images/view.png',
    ),
    Post(
      authorName: 'Franz Sandoval',
      date: 'November 28',
      text: 'Merry Christmas and Happy Holidays to all!',
      likes: 42,
      profileAsset: 'assets/images/franzdp.png.png',
    ),
    Post(
      authorName: 'John Wayne Laxa',
      date: 'November 27',
      text: '30 but feeling 16. Time flies so fast.',
      likes: 63,
      profileAsset: 'assets/images/jawdp.png.png',
      imageAsset: 'assets/images/grad.png',
    ),
    Post(
      authorName: 'Jeremie Austria',
      date: 'November 26',
      text: 'At ako pa ba? Hays! 😭',
      likes: 29,
      profileAsset: 'assets/images/mie.png.png',
    ),
    Post(
      authorName: 'Sayl Gaufo',
      date: 'November 25',
      text: 'Talo nanaman sa sugal Hays! 😭',
      likes: 91,
      profileAsset: 'assets/images/sayl.png',
      imageAsset: 'assets/images/Sayldp.png.png',
    ),
    Post(
      authorName: 'Thomaro Jhay Malaca',
      date: 'November 24',
      text: 'Enjoying the little things in life.',
      likes: 54,
      profileAsset: 'assets/images/dp.png',
      imageAsset: null,
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          profileAsset: post.profileAsset,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}

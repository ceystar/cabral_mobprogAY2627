import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        // Network profile + walang post image
        NewsFeedCard(
          userName: 'Cyrus Robles',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
          profileImagePath:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        ),
        // Asset post image + network profile
        NewsFeedCard(
          userName: 'Roben Juanatas',
          postContent: 'FREE ROBIN on zzz/notscam.com!',
          numOfLikes: 200,
          imagePath: 'assets/images/post1.png',
          profileImagePath: 'https://picsum.photos/id/64/200/200',
          date: 'December 2',
        ),
        // Network post image + asset profile
        NewsFeedCard(
          userName: 'John Carlo Cabral',
          postContent: 'Enjoying my weekend. Finally, some time to relax!',
          numOfLikes: 56,
          imagePath: 'https://picsum.photos/id/1015/600/400',
          profileImagePath: 'assets/images/profile.jpg',
          date: 'December 5',
        ),
        // Empty values -> fallback
        NewsFeedCard(
          userName: 'Maria Santos',
          postContent: 'Good morning everyone! Have a wonderful day.',
          numOfLikes: 89,
          date: 'December 6',
        ),
        NewsFeedCard(
          userName: 'Kevin Reyes',
          postContent: 'Coffee first, everything else later. ☕',
          numOfLikes: 32,
          imagePath: 'https://picsum.photos/id/766/600/400',
          profileImagePath: 'https://picsum.photos/id/177/200/200',
          date: 'December 7',
        ),
        NewsFeedCard(
          userName: 'Angela Cruz',
          postContent: 'Another day, another opportunity to learn something new.',
          numOfLikes: 120,
          profileImagePath: 'https://picsum.photos/id/338/200/200',
          date: 'December 8',
        ),
        NewsFeedCard(
          userName: 'Joshua Garcia',
          postContent: 'Throwback to one of my favorite memories!',
          numOfLikes: 250,
          imagePath: 'https://picsum.photos/id/1036/600/400',
          profileImagePath: 'https://picsum.photos/id/1005/200/200',
          date: 'December 9',
        ),
        NewsFeedCard(
          userName: 'Nicole Mendoza',
          postContent: 'Happy holidays everyone! 🎄',
          numOfLikes: 300,
          imagePath: 'https://picsum.photos/id/1025/600/400',
          date: 'December 12',
        ),
      ],
    );
  }
}
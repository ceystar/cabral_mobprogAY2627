import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart' as notif;
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';
import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // ===== Enhancement 1 & 2 =====
  final String profileName = 'John Carlo Cabral';
  final String followers = '2.5K';
  final String following = '180';
  final String profilePic = 'assets/images/profile.jpg';
  // =============================

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage('https://picsum.photos/id/1018/800/400'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.grey[300],
                          backgroundImage: AssetImage(profilePic),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(Icons.camera_alt,
                                size: 16, color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(Icons.circle,
                            size: ScreenUtil().setSp(5), color: Colors.grey),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(child: CustomText(text: 'Posts', fontSize: ScreenUtil().setSp(15), color: Colors.black)),
                  Tab(child: CustomText(text: 'About', fontSize: ScreenUtil().setSp(15), color: Colors.black)),
                  Tab(child: CustomText(text: 'Photos', fontSize: ScreenUtil().setSp(15), color: Colors.black)),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== Enhancement 3: reused NewsFeedCard =====
  Widget _posts() {
    return Column(
      children: [
        NewsFeedCard(
          userName: profileName,
          postContent: 'Hello world! Finally done with Lab Activity 3. 😅',
          numOfLikes: 120,
          date: 'December 8',
          profileImagePath: profilePic,
        ),
        NewsFeedCard(
          userName: profileName,
          postContent: 'Weekend views. 🌄',
          numOfLikes: 85,
          date: 'December 5',
          imagePath: 'https://picsum.photos/id/1015/600/400',
          profileImagePath: profilePic,
        ),
        NewsFeedCard(
          userName: profileName,
          postContent: 'Testing local asset image.',
          numOfLikes: 40,
          date: 'December 2',
          imagePath: 'assets/images/post1.png',
          profileImagePath: profilePic,
        ),
      ],
    );
  }

  // ===== Enhancement 4: About (palitan ng totoong info mo) =====
  Widget _about() {
    return Column(
      children: const [
        notif.Notification(
          name: 'Studies at',
          post: 'National University',
          description: 'BSIT - Mobile and Web Applications',
          imagePath: 'assets/images/NUCCITLogo_Black.png',
          icon: Icons.school,
          showPostedLabel: false,
        ),
        notif.Notification(
          name: 'Lives in',
          post: 'Caloocan City',
          description: 'Metro Manila, Philippines',
          icon: Icons.home,
          showPostedLabel: false,
        ),
        notif.Notification(
          name: 'From',
          post: 'Manila',
          description: 'Philippines',
          icon: Icons.location_on,
          showPostedLabel: false,
        ),
        notif.Notification(
          name: 'Hobbies',
          post: 'Coding, Gaming, Music',
          description: 'Spotify all day',
          icon: Icons.favorite,
          showPostedLabel: false,
        ),
      ],
    );
  }

  // ===== Enhancement 5: GridView photos =====
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network('https://picsum.photos/id/237/400/400', fit: BoxFit.cover),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network('https://picsum.photos/id/1025/400/400',
              fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal[200],
            image: const DecorationImage(
              image: NetworkImage('https://picsum.photos/id/1074/400/400'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Image.network('https://picsum.photos/id/1015/400/400', fit: BoxFit.cover),
        Image.asset(
          'assets/images/post1.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              Container(color: Colors.grey[300], child: const Icon(Icons.image)),
        ),
      ],
    );
  }
}
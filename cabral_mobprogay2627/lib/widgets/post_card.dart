import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imagePath;
  final String profileImagePath;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.imagePath = '',
    this.profileImagePath = '',
    required this.date,
  });

  bool _isNetwork(String path) =>
      path.startsWith('http://') || path.startsWith('https://');

  Widget _avatar(double radius) {
    final fallback = CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: Icon(Icons.person, size: radius, color: Colors.black54),
    );
    if (profileImagePath.trim().isEmpty) return fallback;
    return ClipOval(
      child: _isNetwork(profileImagePath)
          ? Image.network(profileImagePath,
              width: radius * 2, height: radius * 2, fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => fallback)
          : Image.asset(profileImagePath,
              width: radius * 2, height: radius * 2, fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => fallback),
    );
  }

  Widget _postImage() {
    if (imagePath.trim().isEmpty) return const SizedBox.shrink();
    final fallback = Container(
      width: double.infinity,
      height: ScreenUtil().setHeight(200),
      color: Colors.grey[300],
      child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
    );
    return _isNetwork(imagePath)
        ? Image.network(imagePath,
            width: double.infinity, height: ScreenUtil().setHeight(200),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => fallback)
        : Image.asset(imagePath,
            width: double.infinity, height: ScreenUtil().setHeight(200),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => fallback);
  }

  Widget _action(IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.black54),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: Colors.black54,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _avatar(ScreenUtil().setSp(18)),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName.isEmpty ? 'Unknown user' : userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(Icons.public,
                            color: Colors.grey, size: ScreenUtil().setSp(15)),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            _postImage(),
            SizedBox(height: ScreenUtil().setHeight(5)),
            Row(
              children: [
                const Icon(Icons.thumb_up, size: 14, color: FB_PRIMARY),
                SizedBox(width: ScreenUtil().setWidth(5)),
                CustomText(
                  text: numOfLikes.toString(),
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
              ],
            ),
            Divider(height: ScreenUtil().setHeight(10)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _action(Icons.thumb_up_outlined, 'Like'),
                _action(Icons.chat_bubble_outline, 'Comment'),
                _action(Icons.share_outlined, 'Share'),
              ],
            ),
            Divider(height: ScreenUtil().setHeight(10)),
            Row(
              children: [
                _avatar(ScreenUtil().setSp(14)),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: ScreenUtil().setSp(10)),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius:
                          BorderRadius.circular(ScreenUtil().setSp(10)),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}

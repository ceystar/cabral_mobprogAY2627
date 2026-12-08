import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imagePath = '',
    this.icon,
    this.showPostedLabel = true,
  });

  final String name;
  final String post;
  final String description;
  final String imagePath; // network o asset
  final IconData? icon; // gamit kapag walang image
  final bool showPostedLabel; // false para sa About tab

  bool _isNetwork(String path) =>
      path.startsWith('http://') || path.startsWith('https://');

  Widget _fallback(double radius) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: Icon(icon ?? Icons.person, size: radius, color: Colors.black54),
    );
  }

  Widget _leading() {
    final radius = ScreenUtil().setSp(25);

    if (imagePath.trim().isEmpty) return _fallback(radius);

    return ClipOval(
      child: _isNetwork(imagePath)
          ? Image.network(
              imagePath,
              width: radius * 2,
              height: radius * 2,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _fallback(radius),
            )
          : Image.asset(
              imagePath,
              width: radius * 2,
              height: radius * 2,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _fallback(radius),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _leading(),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: showPostedLabel ? 'Posted: $post' : post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
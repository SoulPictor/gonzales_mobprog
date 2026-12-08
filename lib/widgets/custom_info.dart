import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.timeAgo = '',
    this.imageUrl = '',
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String timeAgo;
  final String imageUrl;
  final Widget? icon;

  ImageProvider? _resolveAvatar(String path) {
    if (path.trim().isEmpty) return null;
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = _resolveAvatar(imageUrl);

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          if (icon != null)
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: FB_TEXT_COLOR_WHITE,
              child: icon,
            )
          else
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: FB_LIGHT_PRIMARY,
              backgroundImage: avatarProvider,
              child: avatarProvider == null
                  ? Icon(
                      Icons.person,
                      size: ScreenUtil().setSp(28),
                      color: FB_DARK_PRIMARY,
                    )
                  : null,
            ),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: name,
                  fontSize: ScreenUtil().setSp(17),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomFont(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black87,
                ),
                CustomFont(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey[700]!,
                  fontStyle: FontStyle.italic,
                ),
                if (timeAgo.isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(3)),
                  CustomFont(
                    text: timeAgo,
                    fontSize: ScreenUtil().setSp(11),
                    color: FB_PRIMARY,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
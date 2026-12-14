import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_font.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String profileImageUrl;
  final String currentUserImage;
  final String? imageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.profileImageUrl = '',
    this.currentUserImage = 'assets/images/profile.jpg',
    this.imageUrl,
  });

  ImageProvider? _resolveImageProvider(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  Widget _buildPostImage(String? path) {
    if (path == null || path.trim().isEmpty) {
      return Container(
        width: double.infinity,
        height: ScreenUtil().setHeight(180),
        color: Colors.grey[200],
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported, color: Colors.grey, size: 40),
      );
    }

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: double.infinity,
          height: ScreenUtil().setHeight(180),
          color: Colors.grey[200],
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image, color: Colors.grey, size: 40),
        ),
      );
    }

    return Image.asset(
      path,
      width: double.infinity,
      height: ScreenUtil().setHeight(200),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        width: double.infinity,
        height: ScreenUtil().setHeight(180),
        color: Colors.grey[200],
        alignment: Alignment.center,
        child: const Icon(Icons.broken_image, color: Colors.grey, size: 40),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(5)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: ScreenUtil().setHeight(6),
          horizontal: ScreenUtil().setWidth(10),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: FB_DARK_PRIMARY,
              size: ScreenUtil().setSp(18),
            ),
            SizedBox(width: ScreenUtil().setWidth(5)),
            CustomFont(
              text: label,
              fontSize: ScreenUtil().setSp(12),
              color: FB_DARK_PRIMARY,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = _resolveImageProvider(profileImageUrl);
    final currentAvatarProvider = _resolveImageProvider(currentUserImage);
    final bool showImage =
        hasImage || (imageUrl != null && imageUrl!.trim().isNotEmpty);

    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl ?? '',
                profileImageUrl: profileImageUrl,
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(18),
                    backgroundColor: FB_LIGHT_PRIMARY,
                    backgroundImage: avatarProvider,
                    child: avatarProvider == null
                        ? const Icon(Icons.person, color: FB_DARK_PRIMARY)
                        : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomFont(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),

              // Post Caption
              CustomFont(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),

              // Dynamic Post Image
              if (showImage)
                ClipRRect(
                  borderRadius: BorderRadius.circular(ScreenUtil().setSp(5)),
                  child: _buildPostImage(imageUrl),
                ),

              SizedBox(height: ScreenUtil().setHeight(8)),

              // Likes Row
              Row(
                children: [
                  Icon(
                    Icons.thumb_up,
                    size: ScreenUtil().setSp(14),
                    color: FB_PRIMARY,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(5)),
                  CustomFont(
                    text: numOfLikes.toString(),
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey[700]!,
                  ),
                ],
              ),
              const Divider(),

              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionButton(
                    icon: Icons.thumb_up_alt_outlined,
                    label: 'Like',
                    onTap: () => debugPrint('Liked'),
                  ),
                  _buildActionButton(
                    icon: Icons.mode_comment_outlined,
                    label: 'Comment',
                    onTap: () => debugPrint('Commented'),
                  ),
                  _buildActionButton(
                    icon: Icons.redo,
                    label: 'Share',
                    onTap: () => debugPrint('Shared'),
                  ),
                ],
              ),
              const Divider(),

              // Comment Input Row
              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(14),
                    backgroundColor: FB_LIGHT_PRIMARY,
                    backgroundImage: currentAvatarProvider,
                    child: currentAvatarProvider == null
                        ? const Icon(Icons.person, size: 16, color: FB_DARK_PRIMARY)
                        : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: ScreenUtil().setSp(10)),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(28),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(
                          ScreenUtil().setSp(12),
                        ),
                      ),
                      child: CustomFont(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomFont(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
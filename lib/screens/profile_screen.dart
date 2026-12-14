import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
              // Cover Photo + Profile Avatar Stack
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: FB_LIGHT_PRIMARY,
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://picsum.photos/id/1018/800/400',
                        ),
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
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(
                            'assets/images/profile.jpg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),

              // Profile Info, Followers/Following, Action Buttons
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: 'Ken Gonzales',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomFont(
                          text: '2.4K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        CustomFont(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        CustomFont(
                          text: '318',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        CustomFont(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(12)),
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

              // TabBar (Posts, About, Photos)
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomFont(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(1100),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: const [
        PostCard(
          userName: 'Ken Gonzales',
          postContent: 'BREAKING: Local man buys ₱12,000 running shoes to "save money on gym memberships," proceeds to run 500 meters before stopping for iced coffee and two orders of siomai.',
          numOfLikes: 184,
          date: '2 hrs ago',
          profileImageUrl: 'assets/images/profile.jpg',
        ),
        PostCard(
          userName: 'Ken Gonzales',
          postContent: 'Inspired by minimalist billionaires, I have decided to live a simple, clutter-free life—starting right after my 7 Shopee parcels marked "Out for Delivery" arrive today.',
          numOfLikes: 276,
          date: 'November 28',
          imageUrl: 'https://picsum.photos/id/1060/800/400',
          profileImageUrl: 'assets/images/profile.jpg',
        ),
        PostCard(
          userName: 'Ken Gonzales',
          postContent: 'Experts confirm that drinking 3 cups of iced Spanish latte on an empty stomach is the most effective way to vibrate into another dimension before 9 AM.',
          numOfLikes: 142,
          date: 'November 25',
          profileImageUrl: 'assets/images/profile.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        const CustomInformation(
          name: 'Studied at',
          post: 'National University - Manila',
          description: 'Bachelor of Science in Information Technology (BSIT)',
          profileImageUrl: 'https://picsum.photos/seed/numanila/200/200',
          atProfile: true,
        ),
        const Divider(height: 1),
        const CustomInformation(
          name: 'Works as',
          post: 'Media & Content Production Assistant',
          description: 'Podcast & Video Editing Workflow',
          profileImageUrl: 'https://picsum.photos/seed/workspace/200/200',
          atProfile: true,
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Lives in',
          post: 'Manila, Philippines',
          description: 'Public Speaking & Distance Running Enthusiast',
          atProfile: true,
          icon: Icon(
            Icons.location_on,
            color: FB_PRIMARY,
            size: ScreenUtil().setSp(28),
          ),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset('assets/images/profile.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: FB_TEXT_COLOR_WHITE,
          child: Image.network(
            'https://picsum.photos/id/1025/400/400',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: FB_LIGHT_PRIMARY,
            image: const DecorationImage(
              image: NetworkImage('https://picsum.photos/id/1074/400/400'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: FB_TEXT_COLOR_WHITE,
          child: Image.network(
            'https://picsum.photos/id/1060/400/400',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}

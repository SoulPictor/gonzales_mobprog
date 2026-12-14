import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

typedef NotificationData = Map<String, dynamic>;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<NotificationData> _notifications = List.generate(20, (index) {
    final users = [
      'Macaroni \'85 Dimagiba',
      'Lumpia Shanghai Magtanggol',
      'Boyet Barya Batumbakal',
      'Spaghetti \'88 Macapagal',
      'Marites Chismosa Catacutan',
      'Totoy Bato Maligalig',
      'Aling Nena Pautang',
      'Karding Kalabaw Dimaculangan',
      'Inday Garutay Labandera',
      'Pepito Manaloto Jr. III',
    ];
    final actions = [
      {
        'post': 'Weekend Coffee Run',
        'desc': 'Iced coffee muna bago mag-overthink sa buhay.',
        'image': 'https://picsum.photos/id/1060/800/500',
      },
      {
        'post': 'Campus Sunset',
        'desc': 'Ganda ng sunset—parang ikaw, ang sarap titigan mula sa malayo.',
        'image': 'https://picsum.photos/id/1036/800/500',
      },
      {
        'post': 'Soul Searching',
        'desc': 'Nag-soul searching sa bundok pero gutom lang ang nahanap.',
        'image': 'https://picsum.photos/id/1018/800/500',
      },
      {
        'post': 'Sahod Update',
        'desc': 'Dumaan lang sa GCash para mag-hi tapos nag-goodbye agad.',
        'image': '',
      },
      {
        'post': 'Morning Jog',
        'desc': 'Morning jog para kunwari fit, sabay dalawang extra rice.',
        'image': 'https://picsum.photos/id/1043/800/500',
      },
    ];

    final user = users[index % users.length];
    final action = actions[index % actions.length];

    return {
      'name': user,
      'post': action['post']!,
      'description': action['desc']!,
      'date': '${index + 1}h ago',
      'numOfLikes': (index + 1) * 15,
      'imageUrl': action['image']!,
      'profileImageUrl': index == 2
          ? '' // Tests Enhancement 2 person icon fallback
          : 'https://picsum.photos/seed/notif${index + 1}/150/150',
    };
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInformation(
            name: item['name'] as String,
            post: item['post'] as String,
            description: item['description'] as String,
            date: item['date'] as String,
            numOfLikes: item['numOfLikes'] as int,
            imageUrl: item['imageUrl'] as String,
            profileImageUrl: item['profileImageUrl'] as String,
          );
        },
      ),
    );
  }
}
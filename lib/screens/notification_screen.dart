import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quinto_labact1a/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // List of 20 notifications
  final List<Map<String, String>> notifications = [
    {
      'name': 'Justine Clark',
      'post': 'Scenic View',
      'description': 'Liked your profile picture.',
      'avatarImage': 'https://scontent.fcrk3-1.fna.fbcdn.net/v/t39.30808-1/327971179_3489178431362276_4095889015077352369_n.jpg?stp=c0.251.968.968a_dst-jpg_tt6&cstp=mx968x968&ctp=s200x200&_nc_cat=108&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeErYzL6hBpgMNU3BPFn7ohxxsQtZiQmJC7GxC1mJCYkLmiBlfzKRuR1yspHtPOortDm6c-wl1v0Z8VrefT2I6Hz&_nc_ohc=qqFS7NGEpLMQ7kNvwGrm-91&_nc_oc=AdrrhvxRK9BEkTh5Z-AZjrdv027k7VIctPfhPosFaicjmAS_IkwMoLWllcVT6gPHswSJn-1kz6OXwMoTFov7At3G&_nc_zt=24&_nc_ht=scontent.fcrk3-1.fna&_nc_gid=PrC-PPtutvd4GoAhrykcLA&_nc_ss=7b3a8&oh=00_AQXObfwZyykqtpyjBZM_2iDT7W5DVEN3PEa-kjxBVYJ6fg&oe=6B1DD65A', // network
      'date': 'December 5, 2026',
      'imageUrl': 'https://picsum.photos/seed/johnpost/800/600',
      'numOfLikes': '222',
    },
    {
      'name': 'Maria Santos',
      'post': 'Weekend Memories',
      'description': 'Commented on your post.',
      'avatarImage': 'assets/images/user2.jpg', // asset
      'date': 'December 5, 2026',
      'imageUrl': 'https://picsum.photos/seed/johnpost/800/600',
      'numOfLikes': '25',
    },
    {
      'name': 'Alex Johnson',
      'post': 'My New Adventure',
      'description': 'Liked your post.',
      'avatarImage': '', // empty, dapat person icon
    },
    {
      'name': 'Sarah Williams',
      'post': 'Beautiful Sunset',
      'description': 'Shared your post.',
      'avatarImage':
          'https://invalid-link.example/wrong.jpg', // sira, dapat person icon
    },
    // ... iwan mo lang yung iba, walang avatarImage, okay lang
    {
      'name': 'Michael Brown',
      'post': 'Travel Diaries',
      'description': 'Commented: Amazing photo!',
    },
    {
      'name': 'Emily Davis',
      'post': 'Daily Inspiration',
      'description': 'Liked your post.',
    },
    {
      'name': 'Daniel Garcia',
      'post': 'Food Trip',
      'description': 'Reacted to your post.',
    },
    {
      'name': 'Sophia Martinez',
      'post': 'Family Gathering',
      'description': 'Commented on your photo.',
    },
    {
      'name': 'James Wilson',
      'post': 'New Achievement',
      'description': 'Liked your post.',
    },
    {
      'name': 'Olivia Anderson',
      'post': 'College Memories',
      'description': 'Shared your post.',
    },
    {
      'name': 'William Taylor',
      'post': 'Morning Routine',
      'description': 'Liked your photo.',
    },
    {
      'name': 'Isabella Thomas',
      'post': 'Nature Photography',
      'description': 'Commented: Wonderful!',
    },
    {
      'name': 'Benjamin Moore',
      'post': 'Gaming Night',
      'description': 'Liked your post.',
    },
    {
      'name': 'Mia Jackson',
      'post': 'Birthday Celebration',
      'description': 'Reacted to your photo.',
    },
    {
      'name': 'Lucas Martin',
      'post': 'Study Session',
      'description': 'Commented on your post.',
    },
    {
      'name': 'Charlotte Lee',
      'post': 'Vacation Photos',
      'description': 'Liked your photo.',
    },
    {
      'name': 'Henry White',
      'post': 'My New Project',
      'description': 'Shared your post.',
    },
    {
      'name': 'Amelia Harris',
      'post': 'Beautiful Morning',
      'description': 'Liked your post.',
    },
    {
      'name': 'Alexander Clark',
      'post': 'Throwback Thursday',
      'description': 'Commented: Great memories!',
    },
    {
      'name': 'Harper Lewis',
      'post': 'Weekend Adventure',
      'description': 'Reacted to your post.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];

          return Column(
            children: [
              CustomInfo(
                name: notification['name']!,
                post: notification['post']!,
                description: notification['description']!,
                avatarImage: notification['avatarImage'],
                date: notification['date'] ?? '',
                imageUrl: notification['imageUrl'] ?? '',
                numOfLikes: int.tryParse(notification['numOfLikes'] ?? '') ?? 0,
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}

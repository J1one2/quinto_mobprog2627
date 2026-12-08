import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quinto_labact1a/screens/detail_screen.dart';
import 'package:quinto_labact1a/widgets/custom_image.dart';
import 'package:quinto_labact1a/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.postLabel = 'Posted: ',
    this.showMenu = true,
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final String postLabel;
  final bool showMenu;
  final String date;
  final int numOfLikes;
  final bool
  atProfiles; // true = nasa profile (About), hindi magbubukas ng DetailScreen
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (atProfiles) {
          debugPrint('Navigating to profile of $name');
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: name,
                postContent: post,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl,
                profileImageUrl: avatarImage ?? '',
              ),
            ),
          );
        }
      },
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            CustomAvatar(imagePath: avatarImage, radius: 22.r),
            SizedBox(width: ScreenUtil().setSp(10)),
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
                    text: '$postLabel$post',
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
            if (showMenu) const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}

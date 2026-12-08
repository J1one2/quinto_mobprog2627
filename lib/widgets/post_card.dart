import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quinto_labact1a/constant.dart';
import 'package:quinto_labact1a/widgets/custom_text.dart';
import 'package:quinto_labact1a/widgets/post_image.dart';
import 'package:quinto_labact1a/widgets/post_action_button.dart';
import 'package:quinto_labact1a/widgets/custom_image.dart';
import 'package:quinto_labact1a/screens/detail_screen.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final String? profileImage;
  final String? postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.profileImage,
    this.postImage,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;
  late int likeCount;

  @override
  void initState() {
    super.initState();
    likeCount = widget.numOfLikes ?? 0;
  }

  // Toggle Like and Unlike
  void toggleLike() {
    setState(() {
      if (isLiked) {
        isLiked = false;
        likeCount--;
      } else {
        isLiked = true;
        likeCount++;
      }
    });
  }

  // Binubuksan ang DetailScreen at ipinapasa ang data ng post
  void _openDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: likeCount,
          isLiked: isLiked,
          imageUrl: widget.postImage ?? '',
          profileImageUrl: widget.profileImage ?? '',
          onLikeChanged: (liked, count) {
            if (!mounted) return;
            setState(() {
              isLiked = liked;
              likeCount = count;
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      child: InkWell(
        onTap: _openDetail,
        child: InkWell(
          child: Padding(
            padding: EdgeInsets.all(screenUtilSp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // User information
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomAvatar(imagePath: widget.profileImage, radius: 20.r),
                    SizedBox(width: screenUtilWidth),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: screenUtilFontUserNameSize,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: screenUtilIconSize,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz),
                  ],
                ),

                SizedBox(height: ScreenUtil().setHeight(5)),

                // Post content
                CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),

                SizedBox(height: ScreenUtil().setHeight(5)),

                // Post image
                if (widget.postImage != null)
                  PostImage(imagePath: widget.postImage!),

                SizedBox(height: ScreenUtil().setHeight(10)),

                // Like, Comment and Share buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Functional Like button
                    PostActionButton(
                      icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                      label: likeCount.toString(),
                      iconColor: isLiked ? fbPrimary : Colors.grey,
                      onPressed: toggleLike,
                    ),

                    // Comment button
                    PostActionButton(
                      icon: Icons.mode_comment_outlined,
                      label: 'Comment',
                      iconColor: Colors.grey,
                      onPressed: () {},
                    ),

                    // Share button
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.redo, color: Colors.grey),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                ),

                // Comment input area
                Row(
                  children: [
                    const Icon(Icons.person),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: ScreenUtil().setWidth(10),
                        ),
                        alignment: Alignment.centerLeft,
                        height: ScreenUtil().setHeight(35),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: CustomText(
                          text: 'Write a comment...',
                          fontSize: ScreenUtil().setSp(11),
                          color: Colors.grey,
                          fontFamily: 'Roboto',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                // View all comments
                CustomText(
                  text: 'View all comments',
                  fontSize: ScreenUtil().setSp(12),
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

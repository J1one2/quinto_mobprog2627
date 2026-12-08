import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quinto_labact1a/widgets/custom_button.dart';
import 'package:quinto_labact1a/widgets/custom_image.dart';
import 'package:quinto_labact1a/widgets/custom_text.dart';
import 'package:quinto_labact1a/constant.dart';
import 'package:quinto_labact1a/widgets/post_card.dart';
import 'package:quinto_labact1a/widgets/custom_info.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  // PALITAN MO ITO NG SARILI MONG DETAILS
  final String profileName = 'Justine Clark Quinto';
  final String followers = '1K';
  final String following = '200';
  final String coverImage = 'https://picsum.photos/seed/profile_cover/800/400';
  final String avatarImage =
      'https://api.dicebear.com/9.x/avataaars/png?seed=Quinto';

  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // Para mag-rebuild kapag nagpalit ng tab
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Ipinapakita ang content ayon sa napiling tab
  Widget _tabContent() {
    switch (_tabController.index) {
      case 0:
        return _posts();
      case 1:
        return _about();
      default:
        return _photos();
    }
  }

  // Placeholders muna, papalitan natin sa susunod na steps
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: profileName,
          postContent: 'Working on my Flutter lab activity today!',
          date: 'Today at 10:30 AM',
          numOfLikes: 120,
          profileImage: avatarImage,
        ),
        PostCard(
          userName: profileName,
          postContent: 'My workspace for this semester.',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 85,
          profileImage: avatarImage,
          postImage: 'https://picsum.photos/seed/workspace/800/450',
        ),
        PostCard(
          userName: profileName,
          postContent: 'Learning widgets, one screen at a time.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 95,
          profileImage: avatarImage,
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'Student',
          description: 'Palitan mo ng sarili mong detalye',
          avatarImage: 'https://picsum.photos/seed/works/200/200',
          postLabel: '',
          showMenu: false,
          atProfiles: true,
        ),
        const Divider(),
        CustomInfo(
          name: 'Education',
          post: 'BS Computer Science',
          description: 'Palitan mo ng pangalan ng school mo',
          avatarImage: 'https://picsum.photos/seed/education/200/200',
          postLabel: '',
          showMenu: false,
          atProfiles: true,
        ),

        const Divider(),
        CustomInfo(
          name: 'Hobbies',
          post: 'Coding and Gaming',
          description: 'Palitan mo ng mga hilig mo',
          avatarImage: 'https://picsum.photos/seed/hobbies/200/200',
          postLabel: '',
          showMenu: false,
          atProfiles: true,
        ),
      ],
    );
  }

  Widget _photos() {
    // Pwede kang magdagdag o magbawas ng seed. Iba-ibang larawan ang bawat isa.
    final List<String> photos = [
      'https://picsum.photos/seed/photo1/400/400',
      'https://picsum.photos/seed/photo2/400/400',
      'https://picsum.photos/seed/photo3/400/400',
      'https://picsum.photos/seed/photo4/400/400',
      'https://picsum.photos/seed/photo5/400/400',
      'https://picsum.photos/seed/photo6/400/400',
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(20.w),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: photos
          .map(
            (url) => ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CustomImage(path: url),
            ),
          )
          .toList(),
    );
  }

  Widget _placeholder(String label) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: CustomText(text: label, fontSize: 14.sp, color: Colors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover photo + avatar
            Stack(
              clipBehavior: Clip.none,
              children: [
                CustomImage(
                  path: coverImage,
                  width: double.infinity,
                  height: 200.h,
                ),
                Positioned(
                  bottom: -50,
                  left: 20.w,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircleAvatar(
                        radius: 52.r,
                        backgroundColor: Colors.white,
                        child: CustomAvatar(
                          imagePath: avatarImage,
                          radius: 50.r,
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
            SizedBox(height: 55.h),

            // Pangalan, followers/following, buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: profileName,
                    fontSize: 18.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      CustomText(
                        text: followers,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: 5.w),
                      CustomText(
                        text: 'Followers',
                        fontSize: 15.sp,
                        color: Colors.grey,
                      ),
                      SizedBox(width: 8.w),
                      Icon(Icons.circle, size: 5.sp, color: Colors.grey),
                      SizedBox(width: 8.w),
                      CustomText(
                        text: following,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: 5.w),
                      CustomText(
                        text: 'Following',
                        fontSize: 15.sp,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      CustomButton(
                        buttonName: 'Follow',
                        buttonType: 'elevated',
                        onPressed: () {},
                      ),
                      SizedBox(width: 10.w),
                      CustomButton(buttonName: 'Message', onPressed: () {}),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            TabBar(
              controller: _tabController,
              indicatorColor: fbDarkPrimary,
              tabs: [
                Tab(
                  child: CustomText(
                    text: 'Posts',
                    fontSize: 15.sp,
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'About',
                    fontSize: 15.sp,
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'Photos',
                    fontSize: 15.sp,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            _tabContent(),
          ],
        ),
      ),
    );
  }
}

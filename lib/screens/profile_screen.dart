import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quinto_labact1a/widgets/post_card.dart';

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
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcToVUKkVV7opPYlucmIMOr_rEcGzycKHiD3UxMxX5whMA&s',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: -50,
                    left: 20,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSDurc1tnaOpmQRto8Bok8VRK3rrI0WVDt4LFVIO2wubsgJHAjPbm1i9w-iuT4njbr_YEZOKWL4eNh7dEYDTIdtkhljV8WjdZzoveey6odPtQ&s=10',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey,
                            child: Icon(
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

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Justine Quinto',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    SizedBox(height: ScreenUtil().setHeight(10)),

                    Row(
                      children: const [
                        Text(
                          '67K',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 10),
                        Text('Followers'),
                        SizedBox(width: 5),
                        Icon(Icons.circle, size: 5, color: Colors.grey),
                        SizedBox(width: 5),
                        Text(
                          '76',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 10),
                        Text('Following'),
                      ],
                    ),

                    SizedBox(height: ScreenUtil().setHeight(10)),

                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text('Follow'),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: () {},
                          child: const Text('Message'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              const TabBar(
                tabs: [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),

              SizedBox(
                height: 2000,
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
      children: [
        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
        ),
        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'Play GTA 6 Now on PS5',
          date: 'November 19, 2026',
          numOfLikes: 3000,
          imagePath: 'assets/images/console.jpeg',
          avatarPath: 'assets/images/profile.jpeg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: const [
        ListTile(title: Text('Works'), subtitle: Text('Canon Inc.')),
        ListTile(
          title: Text('Education'),
          subtitle: Text(
            'Master of Science in Ai prumpt, University of Claude',
          ),
        ),
        ListTile(
          title: Text('Hobbies'),
          subtitle: Text('anything that is related to technology and science'),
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
      children: [
        Image.network(
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgk10mmNxLC-4CZZ8D7VT0o8U_W6xORs0T_ANiRhxHCA&s=10',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSFFcDwFHRT00ub-tuol2RO1UVCGIXBsj178-n63_9P4Q&s=10',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS4ef1DeoSvhgL1B1MnBOoj0WBMDivM92rixsNvvKQOSw&s=10',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ8RQh_TxyY-s-PIQhPxCuXojlMvxYGHGFzNzAzXIQ0mg&s=10',
          fit: BoxFit.cover,
        ),
      ],
    );
  }
}

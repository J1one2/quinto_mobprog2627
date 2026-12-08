import 'package:quinto_labact1a/widgets/post_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
        ),
        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'hisdasdasdasd',
          date: 'November 19, 2026',
          numOfLikes: 3000,
          imagePath: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaN4X0dglkfa_L0V6ujqnw9zZh-PXBg2UVF5Bd5TdCGA&s=10',
          avatarPath: 'assets/images/profile.jpeg',
        ),

        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
        ),

        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
        ),

        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
        ),

        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
        ),

        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
        ),

        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
        ),

        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
        ),

        NewsfeedCard(
          userName: 'Jason Momoa',
          postContent: 'If anything happens, Im Right behind you.',
          date: '1 hour ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/profile.jpeg',
          //postImage: 'assets/images/console.jpeg',
          postImage: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1ERgIy1sHV5-aUh_86vXrXsW1TF1LglMKs5aVUJdLBw&s=10',
        ),
      ],
    );
  }
}

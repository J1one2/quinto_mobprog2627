import 'package:flutter/material.dart';
import 'package:quinto_labact1a/widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        // ORIGINAL POSTS

        PostCard(
          userName: 'Clarkne',
          postContent:
              'First post on UpItUP! Excited to connect with everyone here.',
          date: 'November 30, 2026',
          numOfLikes: 42,
          profileImage: 'assets/images/me.jpg', // asset
        ),
        PostCard(
          userName: 'Walter White',
          postContent: 'I am not in danger, Skyler. I am the danger, and adds, I am the one who knocks.',
          date: 'December 2, 2026',
          numOfLikes: 3251,
          profileImage: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQdWrrnRuO4hsPo0g0DajeMWRSnAs8ADCGsAf3NCU-TOQ&s=10',
          postImage: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJ_FRvVHJMTYwphVfKXswfmxAe9lDPSnRwZUKL9fQP06baB9y58gt3Anw&s=10', // network
        ),
        PostCard(
          userName: 'Peter Parker',
          postContent: 'Just another day protecting New York!',
          date: 'December 3, 2026',
          numOfLikes: 125,
          profileImage: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqRP7iFtufu84ojA2nN1a8KX65sWQSR8T1qOVvnmPL-Q&s=10',
        ),
        PostCard(
          userName: 'Natasha Romanoff',
          postContent: 'Stay focused. Stay strong.',
          date: 'December 4, 2026',
          numOfLikes: 245,
          profileImage: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfs5YXNgoFO_sqOk5N8om9H3o_jmc2OmT_Ty_-V81GhQ&s=10',
          postImage: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGTvdQocKU5c_64H0oUrcPJZ8eoCMeCg5_pcXrqBKW5g&s=10',
        ),

        PostCard(
          userName: 'Bruce Banner',
          postContent: 'Science is the key to everything.',
          date: 'December 5, 2026',
          numOfLikes: 89,
          profileImage: 'assets/images/mobprog.jpg',
        ),

        PostCard(
          userName: 'Thor Odinson',
          postContent: 'Another glorious day in Asgard!',
          date: 'December 6, 2026',
          numOfLikes: 567,

          profileImage: 'assets/images/user2.jpg',
        ),

        PostCard(
          userName: 'Wanda Maximoff',
          postContent: 'Creating my own happiness.',
          date: 'December 7, 2026',
          numOfLikes: 432,
          profileImage: 'assets/images/mobprog.jpg',
        ),

        PostCard(
          userName: 'Clint Barton',
          postContent: 'Practice makes perfect.',
          date: 'December 8, 2026',
          numOfLikes: 156,
          profileImage: 'assets/images/user2.jpg',
        ),

        PostCard(
          userName: 'Sam Wilson',
          postContent: 'Always ready for the next mission.',
          date: 'December 9, 2026',
          numOfLikes: 321,

          profileImage: 'assets/images/mobprog.jpg',
        ),

        PostCard(
          userName: 'Stephen Strange',
          postContent: 'Time is a valuable thing. Use it wisely.',
          date: 'December 10, 2026',
          numOfLikes: 789,
          profileImage: 'assets/images/user2.jpg',
        ),

        PostCard(
          userName: 'Carol Danvers',
          postContent: 'The universe is full of possibilities.',
          date: 'December 11, 2026',
          numOfLikes: 654,

          profileImage: 'assets/images/mobprog.jpg',
        ),

        PostCard(
          userName: 'Scott Lang',
          postContent: 'Small steps can lead to big things!',
          date: 'December 12, 2026',
          numOfLikes: 98,
          profileImage: 'assets/images/user2.jpg',
        ),
      ],
    );
  }
}

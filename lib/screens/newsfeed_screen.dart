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
          userName: 'Steve Justine',
          postContent: 'I can do this all night! #AvengersAssemble',
          date: 'December 1, 2026',
          numOfLikes: 10,
          profileImage: 'assets/images/mobprog.jpg', // asset
        ),
        PostCard(
          userName: 'Tony Stark',
          postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 2, 2026',
          numOfLikes: 3000,
          profileImage:
              'https://api.dicebear.com/9.x/avataaars/png?seed=Tony', // network
          postImage: 'https://picsum.photos/seed/ironman/800/450', // network
        ),
        PostCard(
          userName: 'Peter Parker',
          postContent: 'Just another day protecting New York!',
          date: 'December 3, 2026',
          numOfLikes: 125,
          profileImage: '', // empty, dapat person icon
        ),
        PostCard(
          userName: 'Natasha Romanoff',
          postContent: 'Stay focused. Stay strong.',
          date: 'December 4, 2026',
          numOfLikes: 245,
          profileImage: 'https://invalid-link.example/wrong.jpg', // sira, dapat person icon
          postImage: 'https://invalid-link.example/wrong.jpg', // sira, dapat fallback box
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

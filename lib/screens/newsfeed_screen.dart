
import 'package:material_ui/material_ui.dart';
import 'package:hidalgo_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Steve Rogers',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: 'November 1',
          numOfLikes: 10,
          hasImage: false,
          avatarPath: 'assets/images/cap.jpg',
        ),
        NewsfeedCard(
          userName: 'Tony Stark',
          postContent: 'Sometimes you gotta run before you can walk.',
          date: 'November 2',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        NewsfeedCard(
          userName: 'Peter Parker',
          postContent: 'With great power comes great responsibility.',
          date: 'November 3',
          numOfLikes: 250,
          hasImage: false,
          avatarPath: 'assets/images/pete.jpg',
        ),
        NewsfeedCard(
          userName: 'Natasha Romanoff',
          postContent: 'Whatever it takes.',
          date: 'November 4',
          numOfLikes: 500,
          hasImage: true,
          avatarPath: 'assets/images/bw-avatar.jpg',
          postImagePath: 'assets/images/black_widow.jpg',
        ),
        NewsfeedCard(
          userName: 'Thor Odinson',
          postContent: 'Bring me Thanos!',
          date: 'November 5',
          numOfLikes: 750,
          hasImage: false,
          avatarPath: 'assets/images/thor-avatar.jpg',
        ),
        NewsfeedCard(
          userName: 'Bruce Banner',
          postContent: 'You wouldnt like me when Im angry.',
          date: 'November 6',
          numOfLikes: 430,
          hasImage: true,
          avatarPath: 'assets/images/bb-avatar.jpg',
          postImagePath: 'assets/images/hulk.jpg',
        ),
        NewsfeedCard(
          userName: 'Wanda Maximoff',
          postContent: 'The strongest emotions can change everything.',
          date: 'November 7',
          numOfLikes: 920,
          hasImage: false,
          avatarPath: 'assets/images/sw-avatar.jpg',
        ),
        NewsfeedCard(
          userName: 'Clint Barton',
          postContent: 'Never miss your target.',
          date: 'November 8',
          numOfLikes: 180,
          hasImage: true,
          avatarPath: 'assets/images/hawk-avatar.jpg',
          postImagePath: 'assets/images/hawkeye.jpg',
        ),
        NewsfeedCard(
          userName: 'Sam Wilson',
          postContent: 'On your left.',
          date: 'November 9',
          numOfLikes: 640,
          hasImage: false,
          avatarPath: 'assets/images/falcon-avatar.jpg',
        ),
        NewsfeedCard(
          userName: 'Stephen Strange',
          postContent: 'We are in the endgame now.',
          date: 'November 10',
          numOfLikes: 1200,
          hasImage: true,
          avatarPath: 'assets/images/strange-avatar.jpg',
          postImagePath: 'assets/images/strange.jpg',
        ),
      ],
    );
  }
}

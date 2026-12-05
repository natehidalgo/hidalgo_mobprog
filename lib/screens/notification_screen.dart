import 'package:material_ui/material_ui.dart';
import 'package:hidalgo_mobprog/widgets/notification_widget.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<Map<String, String>> notifications = const [
    {
      'userName': 'Steve Rogers',
      'message': 'liked your post.',
      'date': 'Today',
      'imagePath': 'assets/images/cap.jpg',
    },
    {
      'userName': 'Tony Stark',
      'message': 'commented on your post.',
      'date': 'Today',
      'imagePath': 'assets/images/avatar.jpg',
    },
    {
      'userName': 'Peter Parker',
      'message': 'liked your photo.',
      'date': 'Today',
      'imagePath': 'assets/images/pete.jpg',
    },
    {
      'userName': 'Natasha Romanoff',
      'message': 'shared your post.',
      'date': 'Today',
      'imagePath': 'assets/images/bw-avatar.jpg',
    },
    {
      'userName': 'Thor Odinson',
      'message': 'liked your post.',
      'date': 'Today',
      'imagePath': 'assets/images/thor-avatar.jpg',
    },
    {
      'userName': 'Bruce Banner',
      'message': 'commented on your post.',
      'date': 'Yesterday',
      'imagePath': 'assets/images/bb-avatar.jpg',
    },
    {
      'userName': 'Wanda Maximoff',
      'message': 'liked your photo.',
      'date': 'Yesterday',
      'imagePath': 'assets/images/sw-avatar.jpg',
    },
    {
      'userName': 'Clint Barton',
      'message': 'shared your post.',
      'date': 'Yesterday',
      'imagePath': 'assets/images/hawk-avatar.jpg',
    },
    {
      'userName': 'Sam Wilson',
      'message': 'liked your post.',
      'date': 'Yesterday',
      'imagePath': 'assets/images/falcon-avatar.jpg',
    },
    {
      'userName': 'Stephen Strange',
      'message': 'commented on your post.',
      'date': 'Yesterday',
      'imagePath': 'assets/images/strange-avatar.jpg',
    },
    {
      'userName': 'Carol Danvers',
      'message': 'liked your photo.',
      'date': 'November 10',
    },
    {
      'userName': 'Scott Lang',
      'message': 'shared your post.',
      'date': 'November 10',
    },
    {
      'userName': 'James Rhodes',
      'message': 'liked your post.',
      'date': 'November 9',
    },
    {
      'userName': 'Bucky Barnes',
      'message': 'commented on your post.',
      'date': 'November 9',
    },
    {
      'userName': 'Nick Fury',
      'message': 'liked your photo.',
      'date': 'November 8',
    },
    {
      'userName': 'Vision',
      'message': 'shared your post.',
      'date': 'November 8',
    },
    {
      'userName': 'Peter Quill',
      'message': 'liked your post.',
      'date': 'November 7',
    },
    {
      'userName': 'Gamora',
      'message': 'commented on your post.',
      'date': 'November 7',
    },
    {
      'userName': 'Rocket',
      'message': 'liked your photo.',
      'date': 'November 6',
    },
    {
      'userName': 'Groot',
      'message': 'shared your post.',
      'date': 'November 6',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];

        return NotificationWidget(
  userName: notification['userName']!,
  message: notification['message']!,
  date: notification['date']!,
  imagePath: notification['imagePath'],
);
      },
    );
  }
}
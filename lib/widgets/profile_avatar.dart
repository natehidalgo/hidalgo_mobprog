
import 'package:material_ui/material_ui.dart';

class ProfileAvatar extends StatelessWidget {
  final double radius;
  final String? imagePath;

  const ProfileAvatar({
    super.key,
    this.radius = 20,
    this.imagePath = 'assets/images/avatar.jpg',
  });

  Widget _buildFallback() {
    return Icon(
      Icons.person,
      size: radius,
      color: Colors.grey,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imagePath == null || imagePath!.trim().isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey[300],
        child: _buildFallback(),
      );
    }

    final bool isNetworkImage =
        imagePath!.startsWith('http://') ||
        imagePath!.startsWith('https://');

    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: isNetworkImage
            ? Image.network(
                imagePath!,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildFallback();
                },
              )
            : Image.asset(
                imagePath!,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildFallback();
                },
              ),
      ),
    );
  }
}

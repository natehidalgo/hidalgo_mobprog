
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hidalgo_mobprog/constants.dart';
import 'package:hidalgo_mobprog/widgets/custom_text.dart';
import 'package:hidalgo_mobprog/widgets/profile_avatar.dart';

class NotificationWidget extends StatelessWidget {
  final String userName;
  final String message;
  final String date;
  final String? imagePath;

  const NotificationWidget({
    super.key,
    required this.userName,
    required this.message,
    required this.date,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ProfileAvatar(
        radius: 25,
        imagePath: imagePath,
      ),
      title: CustomText(
        text: userName,
        fontSize: ScreenUtil().setSp(16),
        color: fbDarkPrimary,
        fontWeight: FontWeight.w700,
        fontFamily: 'Frutiger',
      ),
      subtitle: CustomText(
        text: '$message • $date',
        fontSize: ScreenUtil().setSp(13),
        color: fbDarkPrimary,
        fontFamily: 'Frutiger',
      ),
    );
  }
}

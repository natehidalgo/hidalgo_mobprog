
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hidalgo_mobprog/constants.dart';
import 'package:hidalgo_mobprog/widgets/custom_text.dart';
import 'package:hidalgo_mobprog/widgets/profile_avatar.dart';
import 'package:hidalgo_mobprog/widgets/post_card.dart';
import 'package:hidalgo_mobprog/widgets/custom_info.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              Container(
                height: ScreenUtil().setHeight(160),
                color: fbPrimary,
                child: const Center(
                  child: Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(0, -35.h),
                child: Column(
                  children: [
                    const ProfileAvatar(
                      radius: 55,
                      imagePath: 'assets/images/avatar.jpg',
                    ),
                    SizedBox(height: 10.h),
                    CustomText(
                      text: 'Nate Hidalgo',
                      fontSize: 22.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 5.h),
                    CustomText(
                      text: '1,250 followers • 350 following',
                      fontSize: 13.sp,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 15.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.edit),
                              label: const Text('Edit Profile'),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.add_a_photo),
                              label: const Text('Add Story'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              TabBar(
                controller: _tabController,
                labelColor: fbPrimary,
                unselectedLabelColor: Colors.grey,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
              SizedBox(
                height: 400.h,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildPostsTab(),
                    _buildAboutTab(),
                    _buildPhotosTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPostsTab() {
    return ListView(
      children: const [
        PostCard(
          userName: 'Nate Hidalgo',
          postContent: 'Welcome to my profile!',
          date: 'December 5',
          numOfLikes: 25,
          hasImage: true,
          avatarPath: 'assets/images/avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'Nate Hidalgo',
          postContent: 'Enjoying my day!',
          date: 'December 4',
          numOfLikes: 18,
          hasImage: false,
          avatarPath: 'assets/images/avatar.jpg',
        ),
      ],
    );
  }

  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(10.w),
      children: const [
        CustomInfo(
          icon: Icons.work,
          title: 'Work',
          value: 'Student',
        ),
        CustomInfo(
          icon: Icons.school,
          title: 'Education',
          value: 'College Student',
        ),
        CustomInfo(
          icon: Icons.location_on,
          title: 'Lives in',
          value: 'Manila, Philippines',
        ),
        CustomInfo(
          icon: Icons.favorite,
          title: 'Relationship',
          value: 'Not specified',
        ),
      ],
    );
  }

  Widget _buildPhotosTab() {
    final photos = [
      'assets/images/iron_man.jpg',
      'assets/images/black_widow.jpg',
      'assets/images/hulk.jpg',
      'assets/images/hawkeye.jpg',
      'assets/images/strange.jpg',
      'assets/images/cap.jpg',
    ];

    return GridView.builder(
      padding: EdgeInsets.all(8.w),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      itemCount: photos.length,
      itemBuilder: (context, index) {
        return Image.asset(
          photos[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.image_not_supported);
          },
        );
      },
    );
  }
}

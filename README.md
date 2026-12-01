# Hidalgo Mobile Programming – Facebook Newsfeed

## Project Description
This project is a Flutter-based Facebook-style newsfeed application. It displays sample posts with user profile pictures, post content, images, likes, comments, and sharing options.

## Implemented Enhancements

### 1. Dynamic Post Image
I created a separate widget called `PostImage` in `post_image.dart` to handle the display of post images.

In `newsfeed_card.dart`, I integrated the `PostImage` widget using the `hasImage` condition. When `hasImage` is true, the application displays the specified image. When it is false or null, no image is displayed.

This makes the newsfeed dynamic because each post can either contain an image or display only its text content.

### 2. Custom Profile Avatar
I created a reusable `ProfileAvatar` widget in `profile_avatar.dart`. Instead of using the default person icon, I used an image named `avatar.jpg` stored inside the `assets/images/` folder.

The avatar is displayed beside the post owner's information and in the comment section.

### 3. Widget-Based Like and Comment Buttons
I created separate reusable widgets for the Like and Comment buttons.

- `LikeButton` – Displays the Like icon and the number of likes.
- `CommentButton` – Displays the Comment icon and label.

These widgets help organize the code and make the buttons reusable.

## How the Image Was Integrated into newsfeed_card.dart

The image was integrated by creating a separate `PostImage` widget. This widget accepts an image path as a parameter and uses `Image.asset()` to display the image.

The `hasImage` property in `NewsfeedCard` determines whether the image should appear. If the value is true, the `PostImage` widget is displayed with the specified image path. Otherwise, the image widget is not included in the layout.

This approach allows different posts to have images or remain text-only without requiring separate newsfeed card designs.

## Project Assets

- `assets/images/` – Contains the post image and profile avatar.
- `assets/icons/` – Contains icon assets.
- `assets/fonts/` – Contains custom font files.

## Technologies Used

- Flutter
- Dart
- Material UI
- Flutter ScreenUtil

## Developer
Nate Hidalgo
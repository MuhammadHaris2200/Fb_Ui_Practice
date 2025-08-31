class StoryModel {
  final String id;
  final String userId;
  final String userName;
  final String userProfilePic;
  final String storyImage;
  final DateTime postedAt;

  StoryModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userProfilePic,
    required this.storyImage,
    required this.postedAt,
  });

  factory StoryModel.sample() {
    return StoryModel(
      id: 'story1',
      userId: 'user123',
      userName: 'Haris Arif',
      userProfilePic: 'https://i.pravatar.cc/150?img=3',
      storyImage: 'https://source.unsplash.com/random/600x800',
      postedAt: DateTime.now().subtract(Duration(hours: 1)),
    );
  }
}

class PostModel {
  final String id;
  final String userId;
  final String userName;
  final String userProfilePic;
  final String contentText;
  final String? contentImage;
  final DateTime createdAt;
  final int likeCount;
  final int commentCount;

  PostModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userProfilePic,
    required this.contentText,
    this.contentImage,
    required this.createdAt,
    required this.likeCount,
    required this.commentCount,
  });

  factory PostModel.sample() {
    return PostModel(
      id: 'post1',
      userId: 'user123',
      userName: 'Haris Arif',
      userProfilePic: 'https://i.pravatar.cc/150?img=3',
      contentText: 'Enjoying the weather 🌤️ #blessed',
      contentImage: 'https://www.wbcsd.org/wp-content/uploads/2023/11/Farmers-stand-to-see-increase-crop'
          '-yields''-and-profits-with-15-25-return-on-investment-by-transitioning-to-regenerative'''
          '-farming-practices_i1140-1024x576.webp',
      createdAt: DateTime.now(),
      likeCount: 50,
      commentCount: 10,
    );
  }
}

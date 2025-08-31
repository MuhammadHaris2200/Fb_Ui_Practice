class UserModel {
  final String id;
  final String name;
  final String profilePic;
  final String coverPic;
  final String bio;
  final int friendsCount;

  UserModel({
    required this.id,
    required this.name,
    required this.profilePic,
    required this.coverPic,
    required this.bio,
    required this.friendsCount,
  });

  /// Dummy Data use karne ke liye ek sample factory
  factory UserModel.sample() {
    return UserModel(
      id: 'user123',
      name: 'Haris Arif',
      profilePic: 'https://images.ctfassets.net/23aumh6u8s0i/4TsG2mTRrLFhlQ9G1m19sC/4c9'
          'f98d56165a0bdd71cbe''7b9c2e2484/flutter',
      coverPic: 'https://images.unsplash.com/photo-1503264116251-35a269479413',
      bio: 'Flutter Developer | Cricketer | Dreamer',
      friendsCount: 321,
    );
  }
}

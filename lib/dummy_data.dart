import '../models/user_model.dart';
import '../models/story_model.dart';
import 'models/post.dart';

/// Current user
final UserModel currentUser = UserModel.sample();

/// Dummy Stories List
final List<StoryModel> dummyStories = [
  StoryModel.sample(),
  StoryModel.sample(),
  StoryModel.sample(),
  StoryModel.sample()
];

/// Dummy Posts List
final List<PostModel> dummyPosts = [
  PostModel.sample(),
  PostModel.sample(),
  PostModel.sample(),
];

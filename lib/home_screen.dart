import 'package:fb_ui_practice/models/user_model.dart';
import 'package:flutter/material.dart';

import 'dummy_data.dart';
import 'models/post.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _colorChange=false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: const Text(
            'facebook',
            style: TextStyle(
              color: Colors.blue,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: const [
            Icon(Icons.search),
            SizedBox(width: 12),
            Padding(
              padding: EdgeInsets.only(right: 5),
              child: Icon(Icons.message),
            ),
            SizedBox(width: 8),
          ],
          backgroundColor: Colors.white,
          elevation: 1,
        ),

        body: ListView(
          children: [
            _buildStatusBox(UserModel.sample()),
            const Divider(),
            _buildStorySection(),
            const Divider(),
            ...dummyPosts.map((post) => _buildPostItem(post)).toList(),
          ],
        ),
      ),
    );
  }

  ///ye blkl uper status bar k liye
  Widget _buildStatusBox(UserModel userModel) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage:NetworkImage(userModel.profilePic),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "What's on your mind?",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  ///ye ha story show krvane k liye
  Widget _buildStorySection() {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: dummyStories.length,
        itemBuilder: (context, index) {
          final story = dummyStories[index];
          return Row(
            children: [
              Container(
                width: 100,
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  image: DecorationImage(
                    image: AssetImage('assets/images/img.png'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Text(
                      story.userName,
                      style: const TextStyle(
                        color: Colors.white,
                        //backgroundColor: Colors.black54,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  ///ye ha feed pe content show krvane k liye
  Widget _buildPostItem(PostModel post) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(post.userProfilePic),
            ),
            title: Text(post.userName),
            subtitle: Text(post.createdAt.toLocal().toString()),
          ),
          if (post.contentText.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(post.contentText),
            ),
          if (post.contentImage != null)
            Image.network(post.contentImage!,
                fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _colorChange = !_colorChange;
                    });
                  },
                  icon: Icon(
                    _colorChange ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                    color: _colorChange ? Colors.blue : Colors.grey,
                  ),
                ),
                SizedBox(width: 5),
                Text('${post.likeCount} Likes'),
                Spacer(),
                Icon(Icons.comment_outlined),
                SizedBox(width: 5),
                Text('${post.commentCount} Comments'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

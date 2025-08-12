import 'dart:convert';

import 'package:adf_challenges/components/app_bar.dart';
import 'package:adf_challenges/components/post_list.dart';
import 'package:adf_challenges/components/story_user_list.dart';
import 'package:adf_challenges/model/user_post_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<UserPostModel> userPost = [];

  @override
  void initState() {
    super.initState();
    _loadUsersPosts();
  }

  Future<void> _loadUsersPosts() async {
    final user = await rootBundle.loadString('assets/mock_users_posts.json');
    setState(() {
      final List userPostList = json.decode(user);
      userPost = userPostList
          .map((post) => UserPostModel.fromMap(post))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          AppBarCustom(),
          StoryUserList(userPost: userPost),
          Expanded(
            child: ListView.builder(
              itemCount: userPost.length,
              itemBuilder: (context, index) {
                final post = userPost[index];
                return PostItem(
                  username: post.name,
                  subtitle: post.subtitle,
                  userImage: post.photo,
                  postImage: post.image,
                  postLabel: post.label,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

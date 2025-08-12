import 'package:adf_challenges/model/user_post_model.dart';
import 'package:flutter/material.dart';

class StoryUserList extends StatelessWidget {
  final List<UserPostModel> userPost;
  const StoryUserList({super.key, required this.userPost});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 115,
      child: ListView.builder(
        itemCount: userPost.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final user = userPost[index];
          return _StoryUser(userName: user.name, userPhoto: user.photo);
        },
      ),
    );
  }
}

class _StoryUser extends StatelessWidget {
  final String userName;
  final String userPhoto;
  const _StoryUser({required this.userName, required this.userPhoto});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: Colors.red,
                  gradient: LinearGradient(
                    colors: [Colors.yellow, Colors.red, Colors.purple],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                ),
              ),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: Colors.black,
                ),
              ),
              Container(
                width: 70,
                height: 70,
                padding: EdgeInsets.all(3),
                child: CircleAvatar(backgroundImage: NetworkImage(userPhoto)),
              ),
            ],
          ),
          Text(userName, style: TextStyle(color: Colors.white, fontSize: 10)),
        ],
      ),
    );
  }
}

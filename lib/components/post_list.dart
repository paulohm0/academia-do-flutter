import 'package:flutter/material.dart';

class PostItem extends StatelessWidget {
  final String username;
  final String subtitle;
  final String userImage;
  final String postImage;
  final String postLabel;

  const PostItem({
    super.key,
    required this.username,
    required this.subtitle,
    required this.userImage,
    required this.postImage,
    required this.postLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _PostHeader(
          username: username,
          subtitle: subtitle,
          userImage: userImage,
        ),
        _PostImage(postImage: postImage, postLabel: postLabel),
        _PostActions(),
      ],
    );
  }
}

class _PostHeader extends StatelessWidget {
  final String username;
  final String subtitle;
  final String userImage;

  const _PostHeader({
    required this.username,
    required this.subtitle,
    required this.userImage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: MediaQuery.of(context).size.width,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(userImage)),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  username,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.more_vert, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

class _PostImage extends StatelessWidget {
  final String postImage;
  final String postLabel;

  const _PostImage({required this.postImage, required this.postLabel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 250,
          width: MediaQuery.of(context).size.width,
          child: Image.network(postImage, fit: BoxFit.cover),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12.0, top: 8.0, right: 12.0),
          child: Text(postLabel, style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}

class _PostActions extends StatelessWidget {
  const _PostActions();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: MediaQuery.of(context).size.width,
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
            color: Colors.white,
          ),
          const Text(
            '123',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
          IconButton(
            icon: const Icon(Icons.comment),
            onPressed: () {},
            color: Colors.white,
          ),
          const Text('45', style: TextStyle(color: Colors.white, fontSize: 12)),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {},
            color: Colors.white,
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            onPressed: () {},
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}

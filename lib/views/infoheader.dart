import 'package:flutter/material.dart';
import 'package:flutter_application_4/model/userdata.dart';

class Infoheader extends StatelessWidget {
  const Infoheader({super.key, required this.userdata});

  final UserData userdata;

  final followTextStlye = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text('Followers'),
            Text('Following'),
            Text('Posts'),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(userdata.myUserAccount.numFollowers, style: followTextStlye),
            Text(userdata.myUserAccount.numFriends, style: followTextStlye),
            Text(userdata.myUserAccount.numPost, style: followTextStlye),
          ],
        )
      ],
    );
  }
}
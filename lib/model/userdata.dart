

import 'package:flutter_application_4/model/account.dart';
import 'package:flutter_application_4/model/friend.dart';
import 'package:flutter_application_4/model/usercomment.dart';
import 'package:flutter_application_4/model/userpost.dart';

class UserData{
List <Userpost> userList = [

  Userpost(
    userImg: 'assets/friend1.jpeg',
    username: 'Retribution (main)',
    time: '2 hrs ago',
    postConent: 'Thank you all for the support!',
    posting: 'assets/post1.jpg',
    numComments: '15',
    numShare: '5',
    isLike: false,
  ), 
  Userpost(
    userImg: 'assets/friend2.jpeg',
    username: 'Lebron James',
    time: '1 hr ago',
    postConent: 'Sabaw',
    posting: 'assets/post2.jpeg',
    numComments: '20',
    numShare: '8',
    isLike: true,
  ),
  Userpost(
    userImg: 'assets/friend3.jpg',
    username: 'Mike Tyson',
    time: '30 mins ago',
    postConent: 'Real',
    posting: 'assets/post3.jpg',
    numComments: '10',
    numShare: '2',
    isLike: false,
  ),

  Userpost(
    userImg: 'assets/user4.jpg',
    username: 'Yuji Itadori',
    time: '3 hrs ago',
    postConent: 'This is Crazy',
    posting: 'assets/post4.jpg',
    numComments: '25',
    numShare: '12',
    isLike: true,
  ),
];


List<Friend> friendlist = [
   Friend(
    img: 'assets/friend1.jpeg',
    name: 'Retribution (main)',
  ),
    Friend(
      img: 'assets/friend2.jpeg',
      name: 'Lebron James',
    ),
    Friend(
      img: 'assets/friend3.jpg',
      name: 'Tough Boots',
    ),
    Friend(
      img: 'assets/friend4.jpeg',
      name: 'Renejay',
    ),
];

List <Usercomment> commentlist = [

  Usercomment (
    commenterImg: 'assets/friend1.jpeg',
    commenterName: 'Sarah Lee',
    commenterTime: '1 hr ago',
    commenterContents: 'Great post! Really enjoyed reading it.',
  ),
  Usercomment (
    commenterImg: 'assets/friend2.jpeg',
    commenterName: 'David Kim',
    commenterTime: '30 mins ago',
    commenterContents: 'Thanks for sharing this information.',
  ),
];
Account myUserAccount =
 Account (
  name : 'Razel Ponce',
  email: 'Razel@gmail.com',
  img : 'assets/myprofile.jpg',
  numFollowers: '1500',
  numFollowing: '2500',
  numPost: '75',
  numFriends: '300',
);
}
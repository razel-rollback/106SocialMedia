import 'package:flutter/material.dart';
import 'package:flutter_application_4/model/usercomment.dart';
import 'package:flutter_application_4/model/userdata.dart';
import 'package:flutter_application_4/model/userpost.dart';

class ProfileView extends StatelessWidget {
   ProfileView({super.key, required this.userpost});

  final UserData userdata = UserData();
  final Userpost userpost;

   final TextStyle nametxtstle = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  final TextStyle boldtxtstle = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
  );

  final TextStyle boldtxtstle1 = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );
  
  Widget commentbtn (Usercomment usercomment) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text(usercomment.commenterTime),
          const SizedBox(width: 10),
          const Text('Like'),
          const SizedBox(width: 10),
          const Text('Reply'),
      ],
    ),
    );
  Widget commentDesc (Usercomment usercomment) => Padding(
    padding: const EdgeInsets.all(10),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       Text(usercomment.commenterName, style: boldtxtstle),
       const SizedBox(height: 5),
       Row(children: [Text(usercomment.commenterContents)],)
      ],
    ),
    );


   Widget commentSpace (Usercomment usercomment) => Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius:  BorderRadius.all(Radius.circular(20))
      ),
      child: commentDesc(usercomment),
    );
   Widget commenterPic (Usercomment usercomment) => Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: CircleAvatar(
        radius: 15,
        backgroundImage: AssetImage(usercomment.commenterImg),
      ), 
    );

  Widget usercommenterline (Userpost userpost, Usercomment usercomment) => Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      commenterPic (usercomment),
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          commentSpace (usercomment),
          commentbtn (usercomment),
        ],
      ),
    ],
  );

  Widget userpostDeatils(Usercomment usercomment) => Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      const SizedBox(height: 10),
      usercommenterline(userpost, usercomment),
    ],
  ); 
  Widget commenters(Userpost userpost) => Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      const Divider (color: Colors.grey),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 10),
      child : Row(
        children: [
         Text(userpost.numShare, style: boldtxtstle)
        ],
      ),
      ),
      const SizedBox(height: 10),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Text('All Comments', style: boldtxtstle1,),
          const Icon(Icons.arrow_drop_down),

        ],
      ),
      ),
    ],
  ); 

  Widget buttons (Userpost userpost ) => Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Divider(color: Colors.grey),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor: userpost.isLike ? Colors.grey : Colors.blue,
            ),
            onPressed: (){},
            icon: const Icon(Icons.thumb_up, size: 20),
            label: const Text('Like'),
          ),
          TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor:Colors.grey,
            ),
            onPressed: (){},
            icon: const Icon(Icons.share, size: 20),
            label: const Text('Share'),
          ),
        ],
      ),
       )
    ],
  ); 

  Widget userline (Userpost userpost) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,

    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CircleAvatar(
          radius: 20,
          backgroundImage: AssetImage(userpost.userImg),
        ), 
      ),

      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(userpost.username, style: nametxtstle),
          const SizedBox(height: 5),
          Row(children: [
            Text(userpost.time),
            const Text(' . '),
            const Icon(Icons.group, size: 15, color: Colors.grey,),
          ],)
        ], 
      ),
    ],
  );

  Widget postImage(Userpost userpost) => Padding(
    padding: const EdgeInsets.all(10),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [
              Text(userpost.postConent), 
          ],
        ),
        const SizedBox(height: 10), 
        ClipRRect(
          borderRadius: BorderRadius.circular(10), // Correct usage
          child: Image.asset(userpost.posting,
          width: double.infinity,
          fit: BoxFit.cover,
          ),
        ),
      ],
    )
  );  



  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        bottomOpacity: 0,
        elevation: 0,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: const Icon(Icons.arrow_back, color: Colors.grey)),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          userline(userpost),
          postImage(userpost),
          buttons(userpost),
          commenters(userpost),
         ...userdata.commentlist.map((usercomment) => userpostDeatils(usercomment)),

        ],
      ),
    );
  }
}
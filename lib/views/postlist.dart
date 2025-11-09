import 'package:flutter/material.dart';
import 'package:flutter_application_4/model/userdata.dart';
import 'package:flutter_application_4/model/userpost.dart';
import 'package:flutter_application_4/views/postview.dart';

class Postlist extends StatefulWidget {
  const Postlist({super.key, required this.userdata});

  final UserData userdata;
  

  @override
  State<Postlist> createState() => _PostlistState();
}

class _PostlistState extends State<Postlist> {
  
  var nametxtstyle = const TextStyle(
    fontSize: 16,
    fontWeight:  FontWeight.bold,
  );

  gotoPage(BuildContext context, dynamic page){
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
  }

  Widget buttons (Userpost userpost) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: (userpost.isLike) ? Colors.blue : Colors.grey,
        ),
        onPressed: () {
          setState((){
            userpost.isLike = (userpost.isLike) ? false : true;
          });
        },
        icon: const Icon(Icons.thumb_up),
        label: const  Text('Like'),

      ),
      TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: Colors.grey,
        ),
        onPressed: () {
          //gotoPage(context, Commentview(userpost: userpost));
        },
        icon: const Icon(Icons.comment),
        label: const  Text('Comment'),
      ),
      TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: Colors.grey,
        ),
        onPressed: () {},
        icon: const Icon(Icons.share),
        label: const  Text('Share'),
      ),
  ],);

  Widget postImage(Userpost userpost) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Container(
      height: 350,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(userpost.posting,), fit: BoxFit.fill  
          ,)
      ),
    ),
  );

  Widget postHeader(Userpost userpost) => Row(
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
          Text(userpost.username, style: nametxtstyle,),
          Row(
            children: [
              Text('${userpost.time} · '),
              const Icon (Icons.people, size: 18),
            ],
          )
          
        ],
      ),
    ],
    );  
  

  Widget showPost(Userpost userpost) => Column(
    children: [
      postHeader(userpost),
      Container(
        margin: const EdgeInsets.all(8),
        child: Row(children: [Text(userpost.postConent, style: nametxtstyle,)],),
      ),
      postImage(userpost),
      const Divider(),
      buttons(userpost),
      SizedBox(height: 15)
    ],
  );

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: ListView(
        shrinkWrap: true,
        children: widget.userdata.userList.map((userpost){
          return InkWell(
            onTap: (){
              gotoPage(context, ProfileView(userpost: userpost));
            },
            child: showPost(userpost),
          );

        }).toList(),
      ),
    );
  }
}
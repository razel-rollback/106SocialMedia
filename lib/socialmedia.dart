import 'package:flutter/material.dart';
import 'package:flutter_application_4/model/userdata.dart';
import 'package:flutter_application_4/views/friendlist.dart';
import 'package:flutter_application_4/views/infoheader.dart';
import 'package:flutter_application_4/views/mainheader.dart';
import 'package:flutter_application_4/views/postlist.dart';

class SocialMedia extends StatefulWidget {
  const SocialMedia({super.key});

  @override
  State<SocialMedia> createState() => _SocialMediaState();
}

class _SocialMediaState extends State<SocialMedia> {

  UserData userdata = UserData();
   
  var followTextStlye = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        },
         icon: Icon(Icons.arrow_back),
         )
      ), 
      body: ListView(
        shrinkWrap: true,
        children: [
          Mainheader(userdata: userdata),
          Infoheader(userdata: userdata),
          Friendlist(userdata: userdata),
          const SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Row(
              children: [
                Text('Posts', style: followTextStlye),
              ],
            ),
          ),
          const SizedBox(height: 10,),
          Postlist(userdata: userdata),
           

        ],
      ),
    );
  }
}
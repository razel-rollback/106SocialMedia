import 'package:flutter/material.dart';
import 'package:flutter_application_4/socialmedia.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  late String errormessage = '';
  late bool iserror;

  @override
  void initState(){
    errormessage = 'This is an Error Message';
    iserror = false;
    super.initState();

  }
  @override
  void dispose(){
    super.dispose();
  }


  void checklogin(String username, String password) {
    String username = usernameController.text;
    String password = passwordController.text;
    setState((){
      if(username == ''){
        errormessage = 'Username is required';
        iserror = true;
      } 
      else if(password == ''){
        errormessage = 'Password is required';
        iserror = true;
      }else{
        errormessage = '';
        iserror = false;
      }
    });

  }
  Widget build(BuildContext context) {
   return Scaffold(
    body : Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/download.png',
                  width: 49,
                  height: 40,
                ),
                const SizedBox(width : 12),
                Text('TikTok', style: textStyle,),
              ],
            ),
            const SizedBox(height: 20),
              TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                hintText: 'Enter username',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20)),

                ),
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                hintText: 'Enter Password',
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
              ),
              obscureText: true,
            ),

            const SizedBox(height: 30),

            ElevatedButton(style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              backgroundColor: Colors.blue,
            ),
            onPressed: () {
              checklogin(usernameController.text, passwordController.text);
              if(!iserror){
                Navigator.push(context, MaterialPageRoute(builder: (context) => SocialMedia(
                )));
              }
            },
            child: const Text('Login'),
            ),

            const SizedBox(height: 10),


            //  ElevatedButton(onPressed: _gotoRegister, style: buttonstyle.copyWith(
            //   backgroundColor: WidgetStateProperty.all(Colors.blue),
            //   foregroundColor: WidgetStateProperty.all(Colors.white),
            //   side: WidgetStateProperty.all(const BorderSide(color: Colors.blue, width: 2),
            // ),
            // ),
            // child: const Text('Register'),
            //  ),
            
          ],
        ),
      ),
    ) ,
   );
  }
}

var textStyle = const TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.bold,
  letterSpacing: 2,
);
var textStyle2 = const TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.bold,
  letterSpacing: 2,
  color: Colors.white,
);


var registerStyle  = const TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.bold,
  letterSpacing: 2,
);

var errortextstyle  = const TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.bold,
  letterSpacing: 2,
  color: Colors.red,
);


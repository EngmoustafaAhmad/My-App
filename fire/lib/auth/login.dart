

// ignore_for_file: use_build_context_synchronously

import 'package:fire/auth/widgets/buttonauth.dart';
import 'package:fire/auth/widgets/logoauth.dart';
import 'package:fire/auth/widgets/textformfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  
        // 
  TextEditingController email =TextEditingController();
  TextEditingController Password=TextEditingController();
  bool isloading=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body:isloading?Center(child:
       CircularProgressIndicator(
        color: Colors.orange,
        ),):
       Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
        ),
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(vertical: 100,horizontal: 20),
        child: ListView(
          children: [
            Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
            
            CustomLogoAuth(),
            SizedBox(
              height: 20,
            ),
            Center(
              child: Text("Login",style: TextStyle(
                fontWeight: FontWeight.bold,fontSize: 30
              ),),
            ),
            Text("Login to continue using the app",style: TextStyle(color: Colors.grey),),
            SizedBox(
              height: 20,
            ),
            Text("Email",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18
            ),),
            SizedBox(
              height: 10,
            ),
            CustomTextForm(hintext:"Enter your Email" , mycontroller: email,isPassword: false,),
            SizedBox(
              height: 10,
            ),
            Text("Password",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18
            ),),
            SizedBox(
              height: 10,
            ),
            CustomTextForm(hintext: "Enter your Password", mycontroller:Password,isPassword: true,),
            InkWell(
              onTap: ()async{
                if(email.text==""){
                  await AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          animType: AnimType.rightSlide,
                          title: 'Reset Password',
                          desc: 'Enter your Email..............',
                          ).show();
                    return;
                }
                else{
                  try{
                    await FirebaseAuth.instance.sendPasswordResetEmail(email: email.text);
                    await AwesomeDialog(
                          context: context,
                          dialogType: DialogType.success,
                          animType: AnimType.rightSlide,
                          title: 'Reset Password',
                          desc: 'Email was sent to ${email.text}..............',
                          ).show();
                  }catch(e){
                    if (kDebugMode) {
                      await AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          animType: AnimType.rightSlide,
                          title: 'Reset Password',
                          desc: 'be sure about your entered Email..............',
                          ).show();
                    }
                  }
                }
              },
              child: Container(
                margin: EdgeInsets.only(top: 10,bottom: 20),
                alignment: Alignment.topRight,
                child: Text("Forgit Password"),
              ),
            ),Center(
              child: Container(
                width: double.infinity,
                child: CusttomButtonAuth(title: "Login",onPressed: ()async {
                  try {
                    isloading=true;
                    setState(() {});
                    await FirebaseAuth.instance.signInWithEmailAndPassword(
                      email: email.text.trim(),
                      password: Password.text.trim()
                    );
                    isloading=false;
                    Navigator.of(context).pushReplacementNamed("HomePage");
                  } on FirebaseAuthException catch (e) {
                    if (e.code == 'user-not-found') {
                        await AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          animType: AnimType.rightSlide,
                          title: 'user-not-found',
                          desc: 'No user found for that email..............',
                        ).show();
                    } else if (e.code == 'wrong-password') {
                        await AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          animType: AnimType.rightSlide,
                          title: 'wrong-password',
                          desc: 'Wrong password provided for that user..............',
                        ).show();
                    } else if (e.code == 'wrong-password' || e.code == 'invalid-credential') {
                        await AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          animType: AnimType.rightSlide,
                          title: 'Wrong Password',
                          desc: 'The password you entered is incorrect. Please try again.',
                        ).show();
                    }
                  } finally {
                    isloading = false;
                    setState(() {});
                  }
                }
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Center(child: Text("Login with",textAlign: TextAlign.center,)),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 60,
                  child: InkWell(
                    onTap: () {},
                    child: Image.asset('assets/facebook.png')
                  ),
                ),
                Container(
                  width: 60,
                  child: InkWell(
                    onTap: () {},
                    child: Image.asset('assets/google.png')
                  ),
                ),
                Container(
                  width: 60,
                  child: InkWell(
                    onTap: () {},
                    child: Image.asset('assets/x.png')
                  ),
                )
              ],
            ),
            SizedBox(
              height: 20,
            ),
            InkWell(
              onTap: () {
                Navigator.of(context).pushReplacementNamed("Signup");
              },
              child: Center(
                child: Text.rich(TextSpan(
                  children: [
                    TextSpan(
                      text: "Don't have Acount "
                    ),
                    TextSpan(
                      text: "Create Acount",style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange
                      )
                    )
                  ]
                )),
              ),
            )
          ],
        ),
      ),
      ],
    ),
    )
    );
  }
}

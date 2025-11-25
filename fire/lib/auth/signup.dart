import 'package:fire/auth/login.dart';
import 'package:fire/auth/signup.dart';
import 'package:fire/auth/widgets/buttonauth.dart';
import 'package:fire/auth/widgets/logoauth.dart';
import 'package:fire/auth/widgets/textformfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Signup extends StatelessWidget {
   Signup({super.key});
  TextEditingController email =TextEditingController();
  TextEditingController password=TextEditingController();
  TextEditingController username=TextEditingController();
  TextEditingController confirmPassword=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
        ),
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(vertical: 100,horizontal: 20),
        child: ListView(
          children: [
            CustomLogoAuth(),
            SizedBox(
              height: 10,
            ),
            Text("Signup",style: TextStyle(
              fontWeight: FontWeight.bold,fontSize: 30
            ),),
            Text("Signup to continue using the app",style: TextStyle(color: Colors.grey),),
            SizedBox(
              height: 20,
            ),
            Text("Username",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18
            ),),
            SizedBox(
              height: 10,
            ),
            CustomTextForm(hintext: "Username", mycontroller:username, isPassword: false,),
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
            CustomTextForm(hintext:"Enter your Email" , mycontroller: email, isPassword: false,),
            SizedBox(
              height: 10,
            ),
            Text("password",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18
            ),),
            SizedBox(
              height: 10,
            ),
            CustomTextForm(hintext: "Enter your password", mycontroller:password,isPassword: true,),
            SizedBox(
              height: 10,
            ),
            Text("Confirm password",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18
            ),),
            SizedBox(
              height: 10,
            ),
            CustomTextForm(hintext: "Confirm your Password", mycontroller:confirmPassword,isPassword: true,),
            Container(
              margin: EdgeInsets.only(top: 10,bottom: 20),
              alignment: Alignment.topRight,
              child: Text("Forgot Password"),
            ),CusttomButtonAuth(title: "Create",onPressed:  () async{
              try {
                final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                  email: email.text,
                  password:password.text ,
                );
                // ignore: use_build_context_synchronously
                Navigator.of(context).pushReplacementNamed("Login");
              } on FirebaseAuthException catch (e) {
                if (e.code == 'weak-password') {
                  if (kDebugMode) {
                    print('The password provided is too weak.');
                  }
                } else if (e.code == 'email-already-in-use') {
                  if (kDebugMode) {
                    print('The account already exists for that email.');
                  }
                }
              } catch (e) {
                if (kDebugMode) {
                  print(e);
                }
              }
            },),
            SizedBox(
              height: 20,
            ),
            
            InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder:(context) => Login(),));
              },
              child: Center(
                child: Text.rich(TextSpan(
                  children: [
                    TextSpan(
                      text: "have Acount "
                    ),
                    TextSpan(
                      text: "Login",style: TextStyle(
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
    );
  }
}
import 'package:fire/auth/login.dart';
import 'package:fire/auth/signup.dart';
import 'package:fire/category/add.dart';
import 'package:fire/filterusers.dart';
import 'package:fire/homepage.dart';
import 'package:fire/note/add.dart';
import 'package:fire/note/view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    
       const MyApp(),
    
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    StreamBuilder<User?>(
  stream: FirebaseAuth.instance.authStateChanges(),
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      return  Homepage();
    } else {
      return  Login();
    }
  },
);

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          titleTextStyle: TextStyle(
            color: Colors.orange,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(
            color: Colors.orange,
            size: 24
          ),
        )
      ),
      debugShowCheckedModeBanner: false,
      debugShowMaterialGrid: false,
      home: (FirebaseAuth.instance.currentUser != null &&
        FirebaseAuth.instance.currentUser?.emailVerified == true)
      ?  Filterusers()
      : const Login(),

      routes:{
        "Signup":(context)=>Signup(),
        "Login":(context)=>Login(),
        "HomePage":(context)=>Homepage(),
        "Add":(context)=>Add(),
        "Filterusers":(context)=>Filterusers(),
      },
    );
  }
}




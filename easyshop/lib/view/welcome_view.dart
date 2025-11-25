import 'package:flutter/material.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 80,
          ),
          Center(child: Text(
            "EasyShop",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold
            ),
            )),
          Padding(
            padding: const EdgeInsets.only(top: 120.0,bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                  width: 150,
                  height: 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: AssetImage(
                        "assets/images/back.png",
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
                Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                  width: 150,
                  height: 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://raw.githubusercontent.com/EngmoustafaAhmad/flutter_assets/main/shose.png',
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              )
              ],
            ),
          ),
          SizedBox(height: 30,),
         Padding(
           padding: const EdgeInsets.symmetric(horizontal: 26.0),
           child: InkWell(
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(context, "SignupView", (route) => false,);
            },
             child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.blue,
              ),
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Center(child: Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                )),
              ),
             ),
           ),
         ),
         SizedBox(height: 30,),
         Padding(
           padding: const EdgeInsets.symmetric(horizontal: 26.0),
           child: InkWell(
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(context, "LoginView", (route) => false,);
            },
             child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.black,
              ),
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Center(child: Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                )),
              ),
             ),
           ),
         ),
        ],
      ),
    );
  }
}
                //

                //

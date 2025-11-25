
import 'package:flutter/material.dart';
import 'package:start/generated/l10n.dart';



class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const SizedBox(
              height: 50,
            ),
            const CircleAvatar(
              backgroundImage: AssetImage('assets/m2.jpg'),
              radius: 75,
            ),
            const SizedBox(
              height:20 ,
            ),
            Text(
              S.of(context).name,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              )
            ,),
            const Text(
              "Software Engineer",
              style: TextStyle(
                fontSize: 16,
                
              ),

              ),
              const SizedBox(
                height: 30,
              ),
            const Text(
              "Building secure apps ",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold
              ),
              ),
            const Text(
              "with Flutter & Web",
               style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold
              ),
              ),
              const SizedBox(
                height: 40,
              ),
            ElevatedButton(
              
              onPressed: (){
                
              }, 
              child: const Padding(
                padding: EdgeInsets.all(14.0),
                child: Text(
                  "Explore My Work",
                  style: TextStyle(
                    fontSize: 25
                  ),
                  ),
              ))
          ],
        ),
      ),

      

    );
  }
}
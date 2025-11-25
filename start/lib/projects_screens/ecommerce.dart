import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
//import 'package:start/main.dart';

class Ecommerce extends StatefulWidget {
  const Ecommerce({super.key});

  @override
  State<Ecommerce> createState() => _EcommerceState();
}

class _EcommerceState extends State<Ecommerce> {
  @override
  Widget build(BuildContext context) {
    //final themeProvider=Provider.of<ThemeProvider>(context);
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text("Ecommerce"),
          bottom: TabBar(
            onTap: (index) {
              
            },
            tabs: [
              Tab(child: Text("Code"),),
              Tab(child: Text("Preview"),),
              Tab(child: Text("Readme"),),
            ]),
          
        ),
        body: TabBarView(children: [
          Column(
            children: [
              Text("code")
            ],
          ),
          Column(
            children: [
              Text("preview")
            ],
          ),
          Column(
            children: [
              Text("readme")
            ],
          )

        ]),
        
      ),
    );
  }
}
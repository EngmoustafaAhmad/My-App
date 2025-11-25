import 'package:flutter/material.dart';

class MultiSelection extends StatefulWidget {
  const MultiSelection({super.key});

  @override
  State<MultiSelection> createState() => _MultiSelectionState();
}

class _MultiSelectionState extends State<MultiSelection> {
  List<Map> gifts=[
    {
      "name":"lion",
      "image":"ldfk/lkdfjsl"
    },
    {
      "name":"lion",
      "image":"ldfk/lkdfjsl"
    },

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      body: GridView.builder(
        itemCount:10 ,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing:5 
          ), 
        itemBuilder: (context,index){
          return Column(
            children: [
              Image.asset("name"),
              Text("kjfd")
            ],
          );
        }
        ),
    );
  }
}
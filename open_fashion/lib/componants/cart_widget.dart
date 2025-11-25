import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:open_fashion/componants/customeText.dart';

class CartWidget extends StatefulWidget {
  const CartWidget({
    super.key, 
    required this.image, 
    required this.name, 
    required this.description, 
    required this.price, 
    required this.onchanged,
    required this.qty,
  });
  final String image;
  final String name;
  final String description;
  final double price;
  final Function(int)onchanged;
  final int qty;
  @override
  State<CartWidget> createState() => _CartWidgetState();
}

class _CartWidgetState extends State<CartWidget> {
  late int number;
  @override
  void initState() {
    number=1;
    number=widget.qty;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.of(context).size;

    return   Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(widget.image,width: 100,),
                Gap(20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Custometext(text: widget.name.toUpperCase(),color: Colors.black,spacing: 4,Weight: FontWeight.bold,),
                    Gap(10),
                    SizedBox(
                      width: size.width*.6,
                      child: Custometext(text: widget.description,color: Colors.grey,size: 12,spacing: 2,)),
                    Gap(20),
                    Row(
                      children: [
                        quantity((){
                          if(number>1){
                            setState(() {
                            number--;
                            widget.onchanged(number);
                          });
                          }
                        },
                         Icon(Icons.remove)
                        ),
                        Gap(12),
                        Custometext(text: number.toString(),color: Colors.black,Weight: FontWeight.bold,),
                        Gap(12),
                        quantity((){
                          setState(() {
                            number++;
                           widget.onchanged(number);
                          });
                        },
                         Icon(Icons.add)
                        ),
                      ],
                    ),
                    Gap(10),
                    Custometext(text: "\$ ${widget.price}",color: Colors.red.shade200,size: 20,),
                    Gap(10)
                  ],
                )
              ],
            )
          ;
  }
}

Widget quantity(ontap,icon){
  return 
    GestureDetector(
        onTap:ontap,
        child: Container(
          padding: EdgeInsets.all(1.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade400,width: 1)
          ),child: icon,
        ),
      );
}
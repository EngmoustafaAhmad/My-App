import 'package:flutter/material.dart';

class Carditem extends StatelessWidget {
  const Carditem(
    {
    super.key, 
  required this.image, 
  required this.name, 
  required this.rate, 
  required this.rateCount, 
  required this.price,
  required this.ontap, 
  required this.icon}
  );
  final String image;
  final String name;
  final String rate;
  final String rateCount;
  final String price;
  final Function()? ontap;
  final Widget icon;
  @override
  Widget build(BuildContext context) {
    return Card(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Image.asset(image,width: 136,),
                      ),
                      Positioned(
                        bottom: 6,
                        right: 5,
                        child: InkWell(
                          onTap: 
                            ontap
                          ,
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 15,
                            child: icon,
                        ))
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 140,
                        child: Text(
                          maxLines: 1,
                          overflow:TextOverflow.ellipsis,
                          name,
                          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                      ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset("assets/icons/Vector.png",height: 12.5,),
                      SizedBox(
                        width: 5,
                      ),
                      Text("$rate ($rateCount)",style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 16
                      ),),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text("\$ $price")
                    ],
                  ),
                )
              ],
            ),
          );
  }
}
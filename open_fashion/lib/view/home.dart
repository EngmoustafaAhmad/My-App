import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ionicons/ionicons.dart';
import 'package:open_fashion/componants/customeAppbar.dart';
import 'package:open_fashion/componants/customeText.dart';
import 'package:open_fashion/core/colors.dart';
import 'package:open_fashion/model/cover_model.dart';
import 'package:open_fashion/model/product_model.dart';
import 'package:open_fashion/view/checkout.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.primary,
      appBar: CustomeAppBar(isBlackk: true,),
      body: Stack(
         children: [
          //text
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset("assets/texts/10 (1).svg",)),
          Positioned(
            top: 85,
            left: 0,
            right: 0,
            child: SvgPicture.asset("assets/texts/Collection.svg")),
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: SvgPicture.asset("assets/texts/October.svg")),
          //images
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Column(
                    children: [
                      Gap(120),
                      Image.asset("assets/cover/image 20.png"),
                      Gap(20),
                      GridView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: ProductModel.Products.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisSpacing: 15,
                          childAspectRatio: 0.53,
                          crossAxisCount: 2
                          ),
                       itemBuilder: (context,index){
                        final item=ProductModel.Products[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Checkout(
                              image: item.image, 
                              name: item.name,
                              description: item.description,
                              price: item.price,
                              )
                            ));
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(item.image),
                              Gap(10),
                              Custometext(text: item.name),
                              Custometext(
                                text: item.description,
                                color: Colors.grey,
                                size: 15,
                              ),
                              Custometext(
                                text:"\$ ${ item.price}"
                                ,color: Colors.red.shade200,
                                size: 20,
                              ),
                              
                            ],
                          ),
                        );
                       })
                      ,Gap(20),
                      Custometext(text: "You may also like".toUpperCase(),size: 26,),
                      Gap(10),
                      SvgPicture.asset("assets/svgs/12.svg"),
                      Gap(40),
                      SizedBox(
                        height: 400,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: CoverModel.covers.length,
                          itemBuilder: (context, index) {
                            final item=CoverModel.covers[index];
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(item.image,height: 350,fit: BoxFit.cover,),
                                  Gap(10),
                                  Custometext(text: item.text.toUpperCase()),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      Gap(40),
                      Container(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Ionicons.logo_instagram,color: Colors.white,),
                                Gap(35),
                                Icon(Ionicons.logo_twitter,color: Colors.white),
                                Gap(35),
                                Icon(Ionicons.logo_facebook,color: Colors.white),
                              ],
                            ),
                            Gap(20),
                            SvgPicture.asset("assets/svgs/12.svg",),
                            Gap(20),
                            Custometext(
                              height: 2.5,
                              max: 3,
                              text: "support@openui.design \n        +60 825 876 \n 08:00 - 22:00 - Everyday"),
                            Gap(10),
                            SvgPicture.asset("assets/svgs/12.svg",),
                            Gap(20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Custometext(text: "About       Contact       Blog",size: 20,)
                              ],
                            ),
                            Gap(30),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  color: Colors.grey.shade400,
                  child:Padding(
                    padding: const EdgeInsets.only(bottom: 30.0,top: 10),
                    child: Center(
                      child: Custometext(
                        text: "Copyright© OpenUI All Rights Reserved.",
                        color: Colors.grey,
                        height: 2.5,
                        max: 3,
                      ),
                    ),
                  )
                )
              ],
            ),
          
          )
         ],
      ),
    );
  }
}
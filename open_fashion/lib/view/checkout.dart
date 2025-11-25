import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:open_fashion/componants/cart_widget.dart';
import 'package:open_fashion/componants/customeAppbar.dart';
import 'package:open_fashion/componants/customeText.dart';
import 'package:open_fashion/componants/custome_button.dart';
import 'package:open_fashion/componants/header.dart';
import 'package:open_fashion/view/place_order.dart';

class Checkout extends StatefulWidget {
  final String image;
  final String name;
  final String description;
  final double price;

  const Checkout({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    required this.price,
  });
  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  int number=1;
  int selectedQuantity = 1; 
  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.of(context).size;
    return Scaffold(
  appBar: const CustomeAppBar(isBlackk: false),
  body: Column(
    children: [
      // ✅ This Expanded gives the Column a flexible height
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            children: [
              const Header(title: "checkout"),
              const Gap(10),
              CartWidget(
                image: widget.image,
                name: widget.name,
                description: widget.description,
                price: widget.price,
                qty:selectedQuantity , 
                onchanged: (int p1) {
                  setState(() {
                    selectedQuantity=p1;
                  });
                },
              ),
              const Gap(10),
              promo(),

              // ✅ Now Spacer works perfectly here
              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Custometext(
                    text: "Est. Total",
                    color: Colors.black,
                  ),
                  Custometext(
                    text:
                        "\$ ${(widget.price * selectedQuantity)}",
                    color: Colors.red.shade200,
                  ),
                ],
              ),
              const Gap(30),
            ],
          ),
        ),
      ),

      // ✅ Button stays fixed at the bottom
      CustomeButton(
        title: "checkout".toUpperCase(), 
        isSvg: true, 
        ontap: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>PlaceOrder(
            image: widget.image, 
            name: widget.name, 
            description: widget.description, 
            price:widget.price,
            quantity: selectedQuantity, 
            total: selectedQuantity*widget.price
          )
          ));
        },
      ),
    ],
  ),
);

}
}

Widget promo(){
  return Column(
    children: [
                  Divider(),
            Gap(10),
            Row(
              children: [
                Gap(35),
                SvgPicture.asset("assets/svgs/discount.svg",width: 28,),
                Gap(18),
                Custometext(text: "Add promo code",color: Colors.black,)
              ],
            ),
            Divider(),
            Gap(10),
            Row(
              children: [
                Gap(35),
                SvgPicture.asset("assets/svgs/Vector (5).svg",width: 25,),
                Gap(18),
                Custometext(text: "Delivery",color: Colors.black,),
                Spacer(),
                Custometext(text: "Free",color: Colors.black,),
                Gap(35)
              ],
            ),
            Divider()
    ],
  );
}
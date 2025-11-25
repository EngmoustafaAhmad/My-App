import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:open_fashion/componants/address_display.dart';
import 'package:open_fashion/componants/cart_widget.dart';
import 'package:open_fashion/componants/customeAppbar.dart';
import 'package:open_fashion/componants/customeText.dart';
import 'package:open_fashion/componants/custome_button.dart';
import 'package:open_fashion/componants/dialog.dart';
import 'package:open_fashion/componants/header.dart';
import 'package:open_fashion/componants/input_order_field.dart';
import 'package:open_fashion/componants/shipping_method.dart';
import 'package:open_fashion/view/add_address.dart';
import 'package:open_fashion/view/add_card.dart';
import 'package:open_fashion/view/shipping_adress.dart';

class PlaceOrder extends StatefulWidget {
  const PlaceOrder({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    required this.quantity,
    required this.total,
    required this.price,
  });

  final String image;
  final String name;
  final String description;
  final double price;
  final int quantity;
  final double total;

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {

  dynamic _savedAddress;
  dynamic _savedCardDetails;
  late int _selectedqyt;
  
  @override
  void initState() {
    _selectedqyt=widget.quantity;
    super.initState();
  }

  Future<void> _openAddress(BuildContext context) async {
  final addressData = await Navigator.push(
    context,
    MaterialPageRoute(builder: (c) => AddAddress()),
  );

  if (addressData != null) {
    setState(() {
      _savedAddress = addressData;
    });
  }
}
  void _editAddress() async {
  final newAddress =await Navigator.push(
    context,
    MaterialPageRoute(builder: (c) => AddAddress(editData: _savedAddress,)),
  );
  setState(() {
    _savedAddress=newAddress;
  });

}
  void _openCard()async{
    final cardData = await Navigator.push(
    context,
    MaterialPageRoute(builder: (c) => AddCard()),
  );

  if (cardData != null) {
    setState(() {
      _savedCardDetails = cardData;
    });
  }
  }
  String maskCard(String number) {
  // تأكد أن الرقم 16 رقم
  //if (number.length != 16) return "Invalid card number";

  String lastTwo = number.substring(14); // آخر رقمين
  return "••••$lastTwo";
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomeAppBar(isBlackk: false),
      body: Column(
        children: [
          // ✅ هذا الجزء يتمدد ليملأ المساحة المتبقية
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Header(title: "CHECKOUT"),
                  const Gap(10),
                  _savedAddress !=null && _savedCardDetails !=null ?
                  SizedBox.shrink():
                  const Custometext(
                    text: "SHIPPING ADDRESS",
                    color: Colors.grey,
                  ),
                  const Gap(15),

                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           _savedAddress != null ? 
                          AddressDisplay(
                            savedAddress: _savedAddress,
                            onTap:_editAddress,
                          )
                          :SizedBox.shrink(),
                          const Gap(10),
                          _savedAddress==null 
                          ? GestureDetector(
                            onTap: () async {
                            final addressData = await Navigator.push(
                              context,
                              MaterialPageRoute(builder: (c) => AddAddress()),
                            );
                            if (addressData != null) {
                              setState(() {
                                _savedAddress = addressData;
                              });
                            }
                          },
                            child: const InputOrderField(
                              text: "Add shipping address",
                              icon: Icons.add,
                              isFree: false,
                            ),
                          )
                          : SizedBox.shrink(),
                        ],
                      ),
                    ),                  
                  const Gap(20),
                  _savedAddress !=null && _savedCardDetails !=null ? 
                  SizedBox.shrink():
                  ShippingMethod(),
                  const Gap(20),
                  _savedAddress !=null && _savedCardDetails !=null ?
                  SizedBox.shrink():
                  const Custometext(
                    text: "PAYMENT METHOD",
                    color: Colors.grey,
                  ),
                  const Gap(10),
                 _savedCardDetails !=null ? Column(
                   children: [
                     Divider(color: Colors.grey.shade300,),
                     Gap(20),
                     Row(
                        children: [
                          SvgPicture.asset("assets/svgs/MasterCard.svg",width: 40,),
                          Gap(10),
                          Custometext(text: "Master Card ending",color: Colors.black,),
                          Gap(10),
                          Custometext(text:maskCard(_savedCardDetails['number']),color: Colors.black,),
                          Spacer(),
                          SvgPicture.asset("assets/svgs/Forward.svg"),
                          
                        ],
                      ),
                      Gap(20),
                      Divider(color: Colors.grey.shade300,)
                   ],
                 )
                  :GestureDetector(
                    onTap: () => _openCard(),
                    child: const InputOrderField(
                      text: "Select payment method",
                      icon: Icons.arrow_drop_down,
                      isFree: false,
                    ),
                  ),
                  Gap(15),
                  CartWidget(
                    image: widget.image, 
                    name: widget.name, 
                    description: widget.description, 
                    price: widget.price, 
                    onchanged: (qty){
                      setState(() {
                        _selectedqyt=qty;
                      });
                    }, qty: widget.quantity,
                    ),
                  const Spacer(), // ✅ يضمن بقاء الـ total أسفل القسم
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Custometext(
                        text: "Est. Total",
                        color: Colors.black,
                      ),
                      Custometext(
                        text: "\$ ${(_selectedqyt * widget.price).toStringAsFixed(2)}",
                        color: Colors.red.shade200,
                      ),
                    ],
                  ),
                  const Gap(40),
                ]
              ),
            ),
          ),

          // ✅ الزر يبقى دائمًا في الأسفل
          CustomeButton(
            title: "PLACE ORDER",
            isSvg: true,
            ontap: () {
              showDialog(
                barrierDismissible: true,
                context:context , 
                builder: (context){
                  return Dialog(
                    child: CustomDialog()
                  );
                }
                );
              
            },
          ),
        ],
      ),
    );
  }
}

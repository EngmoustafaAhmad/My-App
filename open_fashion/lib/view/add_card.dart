import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:open_fashion/componants/customeAppbar.dart';
import 'package:open_fashion/componants/custome_button.dart';
import 'package:open_fashion/componants/header.dart';

class AddCard extends StatefulWidget {
  const AddCard({super.key});

  

  @override
  State<AddCard> createState() => _AddCardState();
}


class _AddCardState extends State<AddCard> {
  late TextEditingController numberController;
  late TextEditingController expiryController;
  late TextEditingController nameController;
  late TextEditingController cvvController;

  String cardNumber='';
  String expiryDate='';
  String cardName='';
  String cvvCode='';
  bool isShow=false;

  final _key=GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    numberController = TextEditingController();
    expiryController = TextEditingController();
    nameController = TextEditingController();
    cvvController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomeAppBar(isBlackk: false),
        body:
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                const Header(title: "payment method",size:18 ,spacing: 1,),
                  const Gap(15),
                  //card
                  CreditCardWidget(
                    cardNumber: cardNumber, 
                    expiryDate: expiryDate, 
                    cardHolderName: cardName, 
                    cvvCode: cvvCode, 
                    showBackView: isShow, 
                    onCreditCardWidgetChange: (v){},
                    cardBgColor: Colors.black,
                    isHolderNameVisible: true,
                  ),
              
                  //form
                  CreditCardForm(
                    cardNumber: cardNumber, 
                    expiryDate: expiryDate, 
                    cardHolderName: cardName, 
                    cvvCode: cvvCode, 
                    onCreditCardModelChange: onCreditCardModelChange, 
                    formKey: _key,
                  ),
                  Gap(60),
                  CustomeButton(
                    title: "ADD Card", 
                    isSvg: false, 
                    ontap: () {
                      if(_key.currentState!.validate()){
                        final data={
                          'number': cardNumber,
                          'name':cardName,
                          'cvvcode':cvvCode,
                        };
                        Navigator.pop(context,data);
                      }
                    },)
                ],
              ),
            ),
          )
      ),
    );
  }
  void onCreditCardModelChange(CreditCardModel data){
    setState(() {
      cardNumber=data.cardNumber;
      expiryDate=data.expiryDate;
      cardName=data.cardHolderName;
      cvvCode=data.cvvCode;
      isShow=data.isCvvFocused;
    });
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:open_fashion/componants/customeAppbar.dart';
import 'package:open_fashion/componants/custome_button.dart';
import 'package:open_fashion/componants/custome_text_field.dart';
import 'package:open_fashion/componants/header.dart';

class AddAddress extends StatefulWidget {
  const AddAddress({super.key, this.editData});

final dynamic editData;
  @override
  State<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipController = TextEditingController();
  final phoneController = TextEditingController();
  
  @override
  void dispose(){
    firstNameController.dispose();
    lastNameController.dispose();
    addressController.dispose();
    cityController.dispose();
    stateController.dispose();
    zipController.dispose();
    phoneController.dispose();
    super.dispose();
  }
  @override
  void initState() {
    if(widget.editData!=null){
      firstNameController.text=widget.editData['first']??"";
      lastNameController.text=widget.editData['last']??"";
      addressController.text=widget.editData['address']??"";
      cityController.text=widget.editData['city']??"";
      stateController.text=widget.editData['state']??"";
      zipController.text=widget.editData['zipcode']??"";
      phoneController.text=widget.editData['phone']??"";
    }
    super.initState();
  }
  final _formKey=GlobalKey<FormState>();
  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: CustomeAppBar(isBlackk: false),

    body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            const Gap(20),
            const Header(title: "Add shipping adress", size: 20, spacing: 4),
            const Gap(15),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomeTextField(
                          label: "First name",
                          controller: firstNameController,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomeTextField(
                          label: "Last name",
                          controller: lastNameController,
                        ),
                      ),
                    ],
                  ),
                  const Gap(30),
                  CustomeTextField(label: "Address", controller: addressController),
                  const Gap(30),
                  CustomeTextField(label: "City", controller: cityController),
                  const Gap(30),
                  Row(
                    children: [
                      Expanded(
                        child: CustomeTextField(
                          label: "State",
                          controller: stateController,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomeTextField(
                          label: "Zip Code",
                          controller: zipController,
                        ),
                      ),
                    ],
                  ),
                  const Gap(30),
                  CustomeTextField(label: "Phone", controller: phoneController),
                  const Gap(100), // مسافة تحت المحتوى فقط
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    bottomNavigationBar: CustomeButton(
      title: "ADD NOW",
      isSvg: false,
      ontap: (){
        if(_formKey.currentState!.validate()){
          final data={
          'first':firstNameController.text,
          'last':lastNameController.text,
          'address':addressController.text,
          'city':cityController.text,
          'state':stateController.text,
          'zipcode':zipController.text,
          'phone':phoneController.text
        };
        Navigator.pop(context,data);
        }else{
          return;
        }
      },
    ),
  );
}
}
// ignore_for_file: avoid_print

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire/auth/widgets/buttonauth.dart';
import 'package:fire/category/customtextformadd.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EditCategory extends StatefulWidget {
  const EditCategory({super.key, required this.docid, required this.oldname});
  final String docid;
  final String oldname;
  @override
  State<EditCategory> createState() => _EditCategoryState();
}

class _EditCategoryState extends State<EditCategory> {
  TextEditingController name =TextEditingController();
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  
    CollectionReference categories = FirebaseFirestore.instance.collection('categories');

    Future<void> addCategory()async{
      if(formstate.currentState!.validate()){
        try{
          await categories.doc(widget.docid).update({
            "name":name.text,
          });
        
        Navigator.of(context).pushNamedAndRemoveUntil("HomePage",(route)=>false);
        }catch(e){
          await AwesomeDialog(
                  context: context,
                  dialogType: DialogType.error,
                  animType: AnimType.rightSlide,
                  title: 'Error',
                  desc:  '$e',
                  ).show();
        }
      }
    }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    name.text=widget.oldname;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("write"),
      ),
      body: Form(
        key:formstate ,
        child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 20,horizontal: 25),
            child: CustomTextFormadd(hintext: "name", mycontroller: name, isPassword: false,validator: (val){
              if(val==""){
                return "can't be empty";
              }
              return null;
            }),
          ),
          CusttomButtonAuth(title: "Save",onPressed: () {
            addCategory();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Category updated successfully"),
                backgroundColor: Colors.green,
              ),
            );
          },)

        ],
      ))
    );
  }
}
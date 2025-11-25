// ignore_for_file: avoid_print

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire/auth/widgets/buttonauth.dart';
import 'package:fire/category/customtextformadd.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Add extends StatefulWidget {
  const Add({super.key});

  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {
  TextEditingController name =TextEditingController();
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  
    CollectionReference categories = FirebaseFirestore.instance.collection('categories');

    Future<void> addCategory()async{
      if(formstate.currentState!.validate()){
        try{
          DocumentReference response = await categories.add(
          {"name":name.text,"id":FirebaseAuth.instance.currentUser?.uid}
        );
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
    void dispos(){
      super.dispose();
      name.dispose();
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Category"),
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
          CusttomButtonAuth(title: "add",onPressed: () {
            addCategory();
          },
        )
        ],
      ))
    );
  }
}
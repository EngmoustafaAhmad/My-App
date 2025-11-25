// ignore_for_file: avoid_print

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire/homepage.dart';
import 'package:fire/note/add.dart';
import 'package:fire/note/edit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class NoteView extends StatefulWidget {
  const NoteView({super.key, required this.CategoryId});
    
final String CategoryId;
  @override
  State<NoteView> createState() => _NoteViewState();
}

class _NoteViewState extends State<NoteView> {

  bool isloading=true;
  List<QueryDocumentSnapshot> data=[];
    getData() async {
  QuerySnapshot querySnapshot = await FirebaseFirestore.instance
      .collection("categories")
      .doc(widget.CategoryId)
      .collection("notes") // ✅ صح
      .orderBy("createdAt", descending: true)
      .get();

  data = querySnapshot.docs; // ✅ احفظ البيانات

  isloading = false;
  setState(() {});
}
  @override
  void initState() {
    getData();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    
    final user = FirebaseAuth.instance.currentUser;
    return PopScope(
  canPop: false, // نمنع الرجوع الافتراضي
  onPopInvokedWithResult: (didPop, result) {
    // لما المستخدم يضغط Back
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const Homepage()),
      (route) => false,
    );
  },

  child: Scaffold(
    floatingActionButton: FloatingActionButton(
      backgroundColor: Colors.orange,
      onPressed: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => AddNote(categoryId: widget.CategoryId),
        ));
      },
      child: const Icon(Icons.add),
    ),
    backgroundColor: Colors.orange[50],
    appBar: AppBar(
      title: const Text("Notes"),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          // نفس اللي في onWillPop
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const Homepage()),
            (route) => false,
          );
        },
      ),
    ),
    body: isloading
        ? const Center(
            child: CircularProgressIndicator(color: Colors.orange),
          )
        : ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context)=>
                    EditNote(
                        notedocId: data[index].id, 
                        categorydocId: widget.CategoryId, 
                        vlaue: data[index]['note'],)
                    ));
                },
                child: Card(
                  margin: const EdgeInsets.all(5),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    trailing: InkWell(
                      child: Icon(
                        Icons.delete_outline,
                        color: Colors.orange,
                        ),onTap: ()async {
                          await FirebaseFirestore.instance
                          .collection("categories")
                          .doc(widget.CategoryId)
                          .collection("notes")
                          .doc(data[index].id)
                          .delete();
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context)=>NoteView(
                                CategoryId: widget.CategoryId)));
                        },
                      ),
                    title: Text(data[index]['note']),
                  ),
                ),
              );
            },
          ),
  ),
);
 }
}
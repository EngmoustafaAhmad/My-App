// ignore_for_file: avoid_print

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire/category/edit.dart';
import 'package:fire/note/view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () {
          Navigator.of(context).pushNamed("Add");
        },
        child: const Icon(Icons.add),
      ),
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: const Text("HomePage"),
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.of(context)
                  .pushNamedAndRemoveUntil("Login", (route) => false);
            },
            icon: const Icon(Icons.exit_to_app),
          ),
          IconButton(
            onPressed: () async {
              await user?.reload(); // ✅ إعادة تحميل حالة المستخدم
              setState(() {});
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user?.emailVerified == true)
            const NoteCard()
          else
            MaterialButton(
              color: Colors.blue,
              onPressed: () async {
                await user?.sendEmailVerification();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Verification email sent!"),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text(
                "Verify Email",
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------

class NoteCard extends StatefulWidget {
  const NoteCard({super.key});

  @override
  State<NoteCard> createState() => _NoteCardState();
}

class _NoteCardState extends State<NoteCard> {
  bool isloading = true;
  List<QueryDocumentSnapshot> data = [];

  getData() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("categories")
        .where("id", isEqualTo: FirebaseAuth.instance.currentUser?.uid)
        .get();

    data = querySnapshot.docs;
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
    if (isloading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.orange),
      );
    } else if (data.isEmpty) {
      return const Center(
        child: Text("No categories found"),
      );
    } else {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
        ),
        itemCount: data.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => NoteView(CategoryId: data[index].id),
              ));
            },
            onLongPress: () {
              AwesomeDialog(
                context: context,
                dialogType: DialogType.warning,
                animType: AnimType.rightSlide,
                title: 'Remove',
                desc:
                    'What do you want to do for "${data[index]['name']}"?',
                btnCancelText: "Remove",
                btnCancelOnPress: () async {
                  await FirebaseFirestore.instance
                      .collection("categories")
                      .doc(data[index].id)
                      .delete();

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Category deleted successfully"),
                      backgroundColor: Colors.red,
                    ),
                  );

                  getData(); // ✅ تحديث القائمة بعد الحذف
                },
                btnOkText: "Edit",
                btnOkOnPress: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => EditCategory(
                      docid: data[index].id,
                      oldname: data[index]['name'],
                    ),
                  ));
                  
                },
              ).show();
            },
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Image.asset('assets/note.png', fit: BoxFit.cover),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      flex: 1,
                      child: Text(
                        data[index]['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    }
  }
}

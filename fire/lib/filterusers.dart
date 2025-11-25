// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Filterusers extends StatefulWidget {
  const Filterusers({super.key});

  @override
  State<Filterusers> createState() => _FilterusersState();
}

class _FilterusersState extends State<Filterusers> {
  List<QueryDocumentSnapshot> data = [];
  bool isLoading = true;

  initialData() async {
    CollectionReference users = FirebaseFirestore.instance.collection("users");
    QuerySnapshot dataUsers = await users.orderBy("age",descending:true).get();

    data = dataUsers.docs;
    isLoading = false;
    setState(() {}); // ✅ تحديث الواجهة بعد تحميل البيانات
  }

  @override
  void initState() {
    super.initState();
    initialData(); // ✅ تحميل البيانات عند فتح الصفحة
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
  onPressed: () async {
    try {
      CollectionReference users = FirebaseFirestore.instance.collection('users');
      DocumentReference doc1 = users.doc("1");
      DocumentReference doc2 = users.doc("2");

      WriteBatch batch = FirebaseFirestore.instance.batch();

      batch.set(doc1, {
        "username": "gad",
        "age": 60,
        "money": 100
      });

      batch.set(doc2, {
        "username": "fady",
        "age": 12,
        "money": 300
      });

      await batch.commit(); // ✅ لازم عشان يتم التنفيذ

      print("✅ Batch done successfully!");
      initialData(); // تحديث البيانات في الشاشة
    } catch (e) {
      print("❌ Error in batch: $e");
    }
  },
  child: const Icon(Icons.add, color: Colors.orange),


        ),
      appBar: AppBar(
        title: const Text("Filter Users"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator()) // ✅ شاشة تحميل
          : ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () async {
  try {
    DocumentReference userRef = FirebaseFirestore.instance
        .collection("users")
        .doc(data[index].id);

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot snapshot = await transaction.get(userRef);

      if (!snapshot.exists) {
        throw Exception("User does not exist!");
      }

      int currentMoney = snapshot['money'] ?? 0;
      int newMoney = currentMoney + 100;

      transaction.update(userRef, {"money": newMoney});
    }).then((value) {
      print("✅ Transaction done!");
      // إعادة تحميل الداتا بدل ما تعمل Navigator
      initialData();
    });
  } catch (e) {
    print("❌ Error: $e");
  }
},

                  child: ListTile(
                    leading: const Icon(Icons.person,color: Colors.orange,), // شكل بسيط
                    title: Text(
                      data[index]['username'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text("Age: ${data[index]['age']}"),
                    trailing: Text("${data[index]['money']} \$"),
                  ),
                );
              },
            ),
    );
  }
}

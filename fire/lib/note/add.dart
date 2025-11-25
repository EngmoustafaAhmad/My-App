// ignore_for_file: avoid_print

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire/note/view.dart';
import 'package:flutter/material.dart';

class AddNote extends StatefulWidget {
  final String categoryId;
  const AddNote({super.key, required this.categoryId});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  final TextEditingController _noteController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List <QueryDocumentSnapshot<Object?>>data=[];
  bool isloading=true;
  Future<void> _addNote() async {
    if (_formKey.currentState!.validate()) {
      try {
        await FirebaseFirestore.instance
            .collection('categories')
            .doc(widget.categoryId)
            .collection("notes") // ✅ Subcollection
            .add({
          "note": _noteController.text.trim(),
          "createdAt": FieldValue.serverTimestamp(),
        });

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) => NoteView(CategoryId: widget.categoryId,),
          ),
          (route)=>false
        );

      } catch (e) {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          title: "Error",
          desc: e.toString(),
        ).show();
      }
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Note")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _noteController,
                decoration: const InputDecoration(labelText: "Note"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Write a note" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _addNote,
                child: const Text("Add Note"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

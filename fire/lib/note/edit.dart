// ignore_for_file: avoid_print

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire/note/view.dart';
import 'package:flutter/material.dart';

class EditNote extends StatefulWidget {
  final String notedocId;
  final String vlaue;
  final String categorydocId;
  const EditNote({super.key, required this.notedocId, required this.categorydocId, required this.vlaue});

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  final TextEditingController _note = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List <QueryDocumentSnapshot<Object?>>data=[];
  bool isloading=true;
  Future<void> _updateNote() async {
    CollectionReference collectionNode=await FirebaseFirestore.instance
            .collection('categories')
            .doc(widget.categorydocId)
            .collection("notes");
    if (_formKey.currentState!.validate()) {
      isloading=true;
      setState(() {
        
      });
      try {
        // ✅ Subcollection
        await collectionNode.doc(widget.notedocId).update({"note":_note.text});
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) => NoteView(CategoryId: widget.categorydocId,),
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
  void initState() {
    _note.text=widget.vlaue;
    super.initState();
  }

  @override
  void dispose() {
    _note.dispose();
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
                controller: _note,
                decoration: const InputDecoration(labelText: "Note"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Write a note" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _updateNote,
                child: const Text("edit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

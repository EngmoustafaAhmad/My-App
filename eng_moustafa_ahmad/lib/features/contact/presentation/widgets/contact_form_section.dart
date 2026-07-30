import 'package:flutter/material.dart';

class ContactFormSection extends StatefulWidget {
  const ContactFormSection({super.key});

  @override
  State<ContactFormSection> createState() => _ContactFormSectionState();
}

class _ContactFormSectionState extends State<ContactFormSection> {
  final _formkey =GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints:BoxConstraints(maxWidth: 600) ,
      child:Form(
        key: _formkey,
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(labelText: "Your name"),
            ),
            const  SizedBox(
              height: 15,
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Email"),
            ),
            const  SizedBox(
              height: 15,
            ),
            TextFormField(
              maxLines: 3,
              decoration: InputDecoration(labelText: "Message"),
            ),
            const  SizedBox(
              height: 20,
            ),
            ElevatedButton(onPressed: (){}, child: const Text("Send Message"))
            
          ],
        ),
      ) ,
    );
  }
}
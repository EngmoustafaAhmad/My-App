import 'package:flutter/material.dart';
import 'package:start/generated/l10n.dart';

class Contact extends StatelessWidget {
  const Contact({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = [
      {"title": S.of(context).contactMobile, "icon": Icons.call, "color": Colors.green},
      {"title": S.of(context).contactEmail, "icon": Icons.email, "color": Colors.red},
      {"title": S.of(context).contactLinkedIn, "icon": CupertinoIcons.link, "color": Colors.blue},
      {"title": S.of(context).contactGithub, "icon": Icons.gite_sharp, "color": Colors.black},
      {"title": S.of(context).contactTelegram, "icon": Icons.telegram, "color": Colors.lightBlue},
      {"title": S.of(context).contactFacebook, "icon": Icons.facebook, "color": Colors.indigo},
    ];

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).contactTitle,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),

            Expanded(
              child: ListView.separated(
                itemCount: contacts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final c = contacts[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: (c["color"] as Color).withOpacity(0.2),
                        child: Icon(c["icon"] as IconData, color: c["color"] as Color),
                      ),
                      title: Text(
                        c["title"] as String,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                      onTap: () {},
                    ),
                  );
                },
              ),
            ),

            Center(
              child: ElevatedButton(
                onPressed: () {},
                child: Text(S.of(context).downloadCv),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

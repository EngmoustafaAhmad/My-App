import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Certificate {
  final String title;
  final IconData icon;
  final String url;

  Certificate(this.title, this.icon, this.url);
}

class Cerificates extends StatefulWidget {
  const Cerificates({super.key});

  @override
  State<Cerificates> createState() => _CerificatesState();
}

class _CerificatesState extends State<Cerificates> {
  // ✅ هنا بنحدد الشهادات
  final List<Certificate> certificates = [
    Certificate("Application", FontAwesomeIcons.flutter, "link"),
    Certificate("UI / UX", Icons.design_services, "link"),
    Certificate("Security", Icons.security, "link"),
    Certificate("Soft Skills", Icons.people, "link"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Certificates",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // ✅ GridView ديناميكي
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: List.generate(certificates.length, (index) {
                  final cert = certificates[index];
                  return Card(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(cert.icon, size: 40, ),
                            const SizedBox(height: 10),
                            Text(
                              cert.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


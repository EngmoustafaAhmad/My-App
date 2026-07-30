import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:eng_moustafa_ahmad/features/home/presentation/widgets/custome_text.dart';
class CertificateCardWidget extends StatelessWidget {
  const CertificateCardWidget({
    super.key,
    required this.certificates,
  });

  final List<String> certificates;

  @override
  Widget build(BuildContext context) {
    if (certificates.isEmpty) {
      return const Center(child: Text("No certificates available"));
    }

    return CarouselSlider(
      options: CarouselOptions(
        height: 420, // 👈 does NOT take full page
        viewportFraction: 0.5, // 👈 card width control
        enlargeCenterPage: true,
        enlargeFactor: 0.1,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
      ),
      items: certificates.map((path) {
        return Builder(
          builder: (context) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  /// 🔥 Certificate Image (NO CROP)
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 4 / 3, // works well for certificates
                      child: Image.asset(
                        path,
                        fit: BoxFit.contain, // 👈 IMPORTANT
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  const CustomeText(
                    text: "Certificate Title",
                    color: Colors.black,
                  ),

                  const SizedBox(height: 6),

                  const CustomeText(
                    text: "Issuer • Year",
                    color: Colors.black54,
                  ),
                ],
              ),
            );
          },
        );
      }).toList(),
    );
  }
}

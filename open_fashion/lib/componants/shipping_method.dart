import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:open_fashion/componants/customeText.dart';
import 'package:open_fashion/componants/input_order_field.dart';

class ShippingMethod extends StatelessWidget {
  const ShippingMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          const Custometext(
            text: "SHIPPING METHOD",
            color: Colors.grey,
          ),
          const Gap(10),
          const InputOrderField(
            text: "Pickup at store",
            icon: Icons.arrow_drop_down,
            isFree: true,
          ),
      ],
    );
  }
}
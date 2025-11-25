import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:open_fashion/componants/customeText.dart';

class AddressDisplay extends StatelessWidget {
  const AddressDisplay({super.key, this.savedAddress, this.onTap});
  final dynamic savedAddress;
  final void Function()? onTap;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
         onTap: onTap
         ,
        child:Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:  [
                Custometext(
                  text: "${savedAddress['first'] + savedAddress['last']}",
                  color: Colors.black,
                ),
                const Gap(8),
                Custometext(
                  text: "${savedAddress['address']}",
                  color: Colors.grey,
                ),
                Gap(8),
                Custometext(
                  text: "${savedAddress['city']}",
                  color: Colors.grey,
                ),
                const Gap(8),
                Custometext(
                 text: "${savedAddress['state']}",
                 color: Colors.grey,
               )
              ],
            ),
            const Spacer(),
            SvgPicture.asset("assets/svgs/Forward.svg"),
          ],
        ),
        
        );
  }
}
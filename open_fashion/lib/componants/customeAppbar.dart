import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gap/flutter_gap.dart';
class CustomeAppBar extends StatelessWidget implements PreferredSizeWidget{
  const CustomeAppBar({super.key, required this.isBlackk});
  final bool isBlackk;
  @override
  Widget build(BuildContext context) {
  bool isBlack = isBlackk;
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: AppBar(
      backgroundColor: isBlack ? Colors.black : Colors.white,
      centerTitle: true,
      leadingWidth: 25,
      leading: SvgPicture.asset(
        'assets/svgs/Menu (1).svg',
        colorFilter: ColorFilter.mode(
          isBlack ? Colors.white : Colors.black,
          BlendMode.srcIn,
        ),
      ),
      title: SvgPicture.asset(
        'assets/logo/Group.svg',
        colorFilter: ColorFilter.mode(
          isBlack ? Colors.white : Colors.black,
          BlendMode.srcIn,
        ),
      ),
      actions: [
        SvgPicture.asset(
          'assets/svgs/Search.svg',
          colorFilter: ColorFilter.mode(
            isBlack ? Colors.white : Colors.black,
            BlendMode.srcIn,
          ),
        ),
        const Gap(20),
        SvgPicture.asset(
          'assets/svgs/shopping bag.svg',
          colorFilter: ColorFilter.mode(
            isBlack ? Colors.white : Colors.black,
            BlendMode.srcIn,
          ),
        ),
      ],
    ),
  );
}

  
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  

}
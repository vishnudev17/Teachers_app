import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:goethe_teachers_mobile_app/utils/colors.dart';

// ignore: must_be_immutable
class Logo extends StatelessWidget {
  double height;
  Logo({super.key, this.height = 80});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/logo/goethe_logo.svg',
      height: height,
      color: primaryColor,
    );
  }
}

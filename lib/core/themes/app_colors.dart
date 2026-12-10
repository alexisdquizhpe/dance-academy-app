import 'package:flutter/animation.dart';

final class AppColors {
  const AppColors._();

  static const ink = Color(0xff191427);
  static const violet = Color(0xff5C27C8);
  static const lavender = Color(0xffEDE4FF); // ojo: "lavanderColor" tiene typo
  static const background = Color(0xffF8F6FA);
  static const white = Color(0xffFFFFFF);
  static const inStudio = Color(0xff231439);

  // No están en la paleta, son valores míos para textos secundarios y bordes.
  // Ajústalos a tu Figma.
  static const muted = Color(0xff6B6578);
  static const border = Color(0xffE6E0EE);

  // Estados semánticos (Inscrita / Completa).
  static const successBg = Color(0xffDDF5E6);
  static const success = Color(0xff1E7A46);
  static const warningBg = Color(0xffFFE9D6);
  static const warning = Color(0xffB85A12);
}

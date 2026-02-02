import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rin/src/core/constants/app_colors.dart';

class AppTextStyles {
  static final _mainFont = GoogleFonts.poppins; //Poppins
  static final _subFont = GoogleFonts.nunitoSans; //Nunito Sans
  static final _vietFont = GoogleFonts.roboto;

  static TextStyle h1 = _mainFont(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textColor,
  );

  static TextStyle h2 = _vietFont(
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: AppColors.textColor,
  );

  static TextStyle title = _mainFont(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: AppColors.textColor,
  );

  static TextStyle body = _subFont(
    fontSize: 18,
    fontWeight: FontWeight.w300,
    color: AppColors.textColor,
  );

  static TextStyle label = _subFont(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textColor,
  );
}

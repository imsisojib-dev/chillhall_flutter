import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/dimensions.dart';
import 'package:flutter/cupertino.dart';
class TextDecorations{
  static TextStyle getNormalTextStyle(BuildContext context,{var color, var fontSize,var letterSpacing}){
    return TextStyle(
      fontFamily: 'Manrope',

      fontSize: fontSize ?? Dimensions.FONT_SIZE_DEFAULT,
      fontWeight: FontWeight.w200,
      color: color ?? AppColors.white50,
      letterSpacing: letterSpacing??0.0,
    );
  }

  static TextStyle getBoldTextStyle(BuildContext context,{var color, var fontSize}){
    return TextStyle(
        fontFamily: 'Manrope',
        fontSize: fontSize ?? Dimensions.FONT_SIZE_DEFAULT,
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.white50,
    );
  }

  static TextStyle geSemiBoldTextStyle(BuildContext context,{var color, var fontSize}){
    return TextStyle(
      fontFamily: 'Manrope',
      fontSize: fontSize ?? Dimensions.FONT_SIZE_DEFAULT,
      fontWeight: FontWeight.w600,
      color: color ?? AppColors.white50,
    );
  }

}
import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? height;
  final double? letterSpacing;
  final TextDecoration? decoration;
  final FontStyle? fontStyle;
  final String fontFamily;
  final bool softWrap;

  const AppText(
      this.text, {
        super.key,
        this.fontSize,
        this.fontWeight = FontWeight.w400,
        this.color,
        this.textAlign,
        this.overflow,
        this.maxLines,
        this.height,
        this.letterSpacing,
        this.decoration,
        this.fontStyle,
        this.fontFamily = 'Inter',
        this.softWrap = true,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,
      softWrap: softWrap,
      style: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
        decoration: decoration,
        fontStyle: fontStyle,
      ),
    );
  }
}
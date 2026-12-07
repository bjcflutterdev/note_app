import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.style,
    this.fontsize = 14,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.decoration,
    this.fontStyle,
    this.fontFamily,
    this.height,
    this.letterspacing,
    this.wordspacing,
    this.backgroundColor,
  });

  final String text;
  final TextStyle? style;
  final double fontsize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final FontStyle? fontStyle;
  final String? fontFamily;
  final double? height;
  final double? letterspacing;
  final double? wordspacing;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      child: Text(
        text,
        style:
            style ??
            TextStyle(
              color:
                  color ??
                  (Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black),
              fontSize: fontsize,
              fontStyle: fontStyle ?? FontStyle.normal,
              fontWeight: fontWeight,
              decoration: decoration,
              fontFamily: fontFamily,
              height: height,
              letterSpacing: letterspacing,
              wordSpacing: wordspacing,
              backgroundColor: backgroundColor,
            ),
        textAlign: TextAlign.start,
      ),
    );
  }
}

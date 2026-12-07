import 'package:flutter/material.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text.dart';

class CustomListile extends StatelessWidget {
  const CustomListile({
    super.key,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.textColor,
    this.iconColor,
    this.titleStyle,
  });

  final Widget? leading;
  final String? title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? textColor;
  final Color? iconColor;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      titleTextStyle: titleStyle,
      textColor: textColor,
      iconColor: iconColor,
      minVerticalPadding: 15,

      onTap: onTap,
      leading: leading == null
          ? null
          : IconTheme(
              data: IconThemeData(
                color:
                    iconColor ??
                    (Theme.of(context).brightness == Brightness.light
                        ? Colors.black
                        : Colors.white),
              ),
              child: leading!,
            ),
      title: title == null ? null : CustomText(text: title!.trim()),
      subtitle: subtitle == null ? null : CustomText(text: subtitle!.trim()),
      trailing: trailing,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text.dart';

class CustomDateTime extends StatelessWidget {
  const CustomDateTime({
    super.key,
    required this.title,
    required this.icons,
    required this.value,
    required this.onTap,
  });

  final String title;
  final IconData icons;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10),
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(child: CustomText(text: title)),
            Icon(icons),
            SizedBox(width: 10),
            CustomText(text: value),
          ],
        ),
      ),
    );
  }
}

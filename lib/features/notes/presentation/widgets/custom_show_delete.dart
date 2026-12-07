import 'package:flutter/material.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text_button.dart';

Future<bool> showdeleteDiolog(BuildContext context) async {
  return await showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: CustomText(text: 'Delete Note'),
      content: CustomText(
        text: 'are you sure do you want to delete this Note?',
      ),
      actions: [
        CustomTextButton(
          icon: Icon(Icons.cancel),
          text: 'Cancel',
          onTap: () {
            Navigator.pop(context, false);
          },
        ),

        CustomTextButton(
          icon: Icon(Icons.delete),
          text: 'Delete',
          onTap: () {
            Navigator.pop(context, true);
          },
        ),
      ],
    ),
  );
}

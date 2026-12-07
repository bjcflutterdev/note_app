import 'package:flutter/material.dart';

class CustomDropdownButton<T> extends StatelessWidget {
  const CustomDropdownButton({
    super.key,
    this.value,
    required this.items,
    required this.onChange,
    this.padding,
    required this.isExpended,
  });

  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChange;
  final EdgeInsetsGeometry? padding;
  final bool isExpended;

  @override
  Widget build(BuildContext context) {
    return DropdownButton(
      value: value,
      padding: padding,
      isExpanded: isExpended,
      items: items,
      onChanged: onChange,
    );
  }
}

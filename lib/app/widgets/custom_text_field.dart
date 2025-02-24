import 'package:flutter/material.dart';

import '../Theme/colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField(
      {super.key,
      required this.text,
      this.onPress,
      this.onChanged,
      this.textController,
      this.icon,
      this.maxline,
      this.errorText,
      this.validator,
      this.fieldKey,
      this.obsecured,
      this.keyboardType,
      this.readOnly,
      this.contentPadding,
      this.suffixIcon});

  final String text;
  final Function()? onPress;
  final Function(String)? onChanged;
  final TextEditingController? textController;
  final Widget? icon;
  final int? maxline;
  final String? errorText;
  final String? Function(String?)? validator;
  final Key? fieldKey;
  final bool? obsecured;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly ?? false,
      keyboardType: keyboardType ?? TextInputType.text,
      obscureText: obsecured ?? false,
      key: fieldKey,
      controller: textController,
      onTap: onPress,
      onChanged: onChanged,
      maxLines: maxline ?? 1,
      style: Theme.of(context).textTheme.bodyMedium,
      decoration: InputDecoration(
        contentPadding: contentPadding,
        suffixIconConstraints: const BoxConstraints(
          minWidth: 14,
          minHeight: 14,
        ),
        prefixIcon: icon,
        suffixIcon: suffixIcon,
        prefixIconColor: darkGreyColor,
        hintText: text,
        errorText: errorText,
      ),
      validator: validator,
    );
  }
}

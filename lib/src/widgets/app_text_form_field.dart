import 'package:erp_atcolab/src/constants/app_colors.dart';
import 'package:flutter/material.dart';

enum AppFormFieldType {
  text,
  dropdown,
}

class AppFormField<T> extends StatelessWidget {
  final AppFormFieldType fieldType;

  // =========================
  // Common properties
  // =========================

  final String hintText;
  final IconData prefixIcon;
  final Widget? suffixIcon;

  final bool enabled;

  final Color fieldBackgroundColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color errorBorderColor;
  final Color prefixIconColor;
  final Color textColor;
  final Color hintColor;

  final double borderRadius;
  final double fontSize;
  final FontWeight fontWeight;
  final String fontFamily;

  final EdgeInsetsGeometry contentPadding;

  // =========================
  // Text field properties
  // =========================

  final TextEditingController? controller;
  final FocusNode? focusNode;

  final bool obscureText;
  final bool readOnly;
  final bool autocorrect;
  final bool enableSuggestions;

  final TextInputType keyboardType;
  final TextInputAction textInputAction;

  final List<String>? autofillHints;

  final FormFieldValidator<String>? textValidator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onTap;

  final int maxLines;
  final int? minLines;
  final int? maxLength;

  // =========================
  // Dropdown properties
  // =========================

  final T? dropdownValue;
  final List<DropdownMenuItem<T>>? dropdownItems;
  final ValueChanged<T?>? onDropdownChanged;
  final FormFieldValidator<T>? dropdownValidator;

  final Widget? dropdownIcon;
  final Color dropdownColor;
  final double? menuMaxHeight;
  final bool isExpanded;

  // =========================
  // Text constructor
  // =========================

  const AppFormField.text({
    super.key,
    required TextEditingController this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.focusNode,
    this.suffixIcon,
    this.enabled = true,
    this.obscureText = false,
    this.readOnly = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.autofillHints,
    this.textValidator,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.fieldBackgroundColor =  AppColors.fieldBackground,
    this.borderColor =  AppColors.fieldBorder,
    this.focusedBorderColor = AppColors.primaryGreen,
    this.errorBorderColor = AppColors.error,
    this.prefixIconColor = AppColors.primaryGreen,
    this.textColor = AppColors.darkBlue,
    this.hintColor = AppColors.fieldHint,
    this.borderRadius = 13,
    this.fontSize = 13.5,
    this.fontWeight = FontWeight.w500,
    this.fontFamily = 'Inter',
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 14,
      vertical: 13,
    ),
  })  : fieldType = AppFormFieldType.text,
        dropdownValue = null,
        dropdownItems = null,
        onDropdownChanged = null,
        dropdownValidator = null,
        dropdownIcon = null,
        dropdownColor = Colors.white,
        menuMaxHeight = null,
        isExpanded = true;

  // =========================
  // Dropdown constructor
  // =========================

  const AppFormField.dropdown({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    required this.dropdownItems,
    this.dropdownValue,
    this.onDropdownChanged,
    this.dropdownValidator,
    this.enabled = true,
    this.dropdownIcon,
    this.dropdownColor = AppColors.white,
    this.menuMaxHeight = 260,
    this.isExpanded = true,
    this.fieldBackgroundColor = AppColors.fieldBackground,
    this.borderColor = AppColors.fieldBorder,
    this.focusedBorderColor = AppColors.primaryGreen,
    this.errorBorderColor = AppColors.error,
    this.prefixIconColor = AppColors.primaryGreen,
    this.textColor = AppColors.darkBlue,
    this.hintColor = AppColors.fieldHint,
    this.borderRadius = 13,
    this.fontSize = 13.5,
    this.fontWeight = FontWeight.w500,
    this.fontFamily = 'Inter',
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 14,
      vertical: 13,
    ),
  })  : fieldType = AppFormFieldType.dropdown,
        controller = null,
        focusNode = null,
        suffixIcon = null,
        obscureText = false,
        readOnly = false,
        autocorrect = true,
        enableSuggestions = true,
        keyboardType = TextInputType.text,
        textInputAction = TextInputAction.next,
        autofillHints = null,
        textValidator = null,
        onChanged = null,
        onFieldSubmitted = null,
        onTap = null,
        maxLines = 1,
        minLines = null,
        maxLength = null;

  @override
  Widget build(BuildContext context) {
    switch (fieldType) {
      case AppFormFieldType.text:
        return _buildTextField();

      case AppFormFieldType.dropdown:
        return _buildDropdownField();
    }
  }

  Widget _buildTextField() {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      readOnly: readOnly,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      validator: textValidator,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      onTap: onTap,
      maxLines: obscureText ? 1 : maxLines,
      minLines: minLines,
      maxLength: maxLength,
      style: _fieldTextStyle(),
      decoration: _buildDecoration(
        suffixIcon: suffixIcon,
      ),
    );
  }

  Widget _buildDropdownField() {
    return ButtonTheme(
      alignedDropdown: true,
      child: DropdownButtonFormField<T>(
        value: dropdownValue,
        isExpanded: isExpanded,
        menuMaxHeight: menuMaxHeight,
        dropdownColor: dropdownColor,
        borderRadius: BorderRadius.circular(
          borderRadius,
        ),
        icon: dropdownIcon ??
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: textColor,
              size: 22,
            ),
        decoration: _buildDecoration(),
        items: dropdownItems,
        onChanged: enabled ? onDropdownChanged : null,
        validator: dropdownValidator,
        style: _fieldTextStyle(),
      ),
    );
  }

  TextStyle _fieldTextStyle() {
    return TextStyle(
      fontFamily: fontFamily,
      color: textColor,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  InputDecoration _buildDecoration({
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      counterText: '',
      hintStyle: TextStyle(
        fontFamily: fontFamily,
        color: hintColor,
        fontSize: fontSize - 1,
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: Icon(
        prefixIcon,
        color: prefixIconColor,
        size: 20,
      ),
      prefixIconConstraints: const BoxConstraints(
        minWidth: 45,
        minHeight: 45,
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: fieldBackgroundColor,
      isDense: true,
      contentPadding: contentPadding,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          borderRadius,
        ),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          borderRadius,
        ),
        borderSide: BorderSide(
          color: borderColor,
        ),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          borderRadius,
        ),
        borderSide: BorderSide(
          color: borderColor,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          borderRadius,
        ),
        borderSide: BorderSide(
          color: focusedBorderColor,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          borderRadius,
        ),
        borderSide: BorderSide(
          color: errorBorderColor,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          borderRadius,
        ),
        borderSide: BorderSide(
          color: errorBorderColor,
          width: 1.5,
        ),
      ),
      errorStyle: TextStyle(
        fontFamily: fontFamily,
        color: errorBorderColor,
        fontSize: 10,
        height: 1,
      ),
    );
  }
}
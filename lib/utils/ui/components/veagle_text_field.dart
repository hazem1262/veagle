import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class VeagleTextField extends StatelessWidget {
  const VeagleTextField({
    super.key,
    this.onChange,
    this.onTap,
    this.onSubmit,
    this.label,
    this.hint,
    this.keyboardType,
    this.obscureText = false,
    this.controller,
    this.suffixIcon,
    this.prefixIcon,
    this.initialValue,
    this.maxLines = 1,
    this.readOnly = false,
    this.inputFormatters,
    this.autofocus = false,
    this.textCapitalization = TextCapitalization.none,
    this.unFocusOnTapOutside = true,
    this.textInputAction,
    this.contentPadding,
    this.alignLabelWithHint = true,
    this.enabled = true,
    this.textAlign = TextAlign.start,
    this.textDirection,
    this.filled = true,
    this.fillColor = AppColors.onIsland,
    this.suffixIconConstraints,
    this.height = 56,
  });

  final Function(String)? onChange;
  final VoidCallback? onTap;
  final Function(String)? onSubmit;
  final String? label;
  final String? hint;
  final TextInputType? keyboardType;
  final bool obscureText;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final BoxConstraints? suffixIconConstraints;
  final Widget? prefixIcon;
  final String? initialValue;
  final int? maxLines;
  final bool readOnly;
  final List<TextInputFormatter>? inputFormatters;
  final bool autofocus;
  final TextCapitalization textCapitalization;
  final bool unFocusOnTapOutside;
  final TextInputAction? textInputAction;
  final EdgeInsetsGeometry? contentPadding;
  final bool alignLabelWithHint;
  final bool enabled;
  final TextAlign textAlign;
  final TextDirection? textDirection;
  final bool? filled;
  final Color fillColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: maxLines == 1 ? height : null,
      child: TextFormField(
        enabled: enabled,
        expands: false,
        onTap: onTap,
        onTapOutside: unFocusOnTapOutside ? (v) => FocusManager.instance.primaryFocus!.unfocus() : null,
        onChanged: onChange,
        controller: controller,
        decoration: InputDecoration(
          filled: filled,
          isDense: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.white, width: 2), borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          alignLabelWithHint: alignLabelWithHint,
          fillColor: fillColor,
          label: label == null
              ? null
              : Text(
            label!,
          ),
          hintText: hint,
          hintStyle: dmSansRegular(color: AppColors.textTertiary, fontSize: 17),
          suffixIcon: suffixIcon,
          suffixIconConstraints: suffixIconConstraints,
          contentPadding: contentPadding,
          prefixIcon: prefixIcon,
        ),
        obscureText: obscureText,
        textAlign: textAlign,
        textDirection: textDirection,
        keyboardType: keyboardType,
        initialValue: initialValue,
        maxLines: maxLines,
        readOnly: readOnly,
        autofocus: autofocus,
        inputFormatters: inputFormatters,
        onFieldSubmitted: onSubmit,
        textInputAction: textInputAction,
        textCapitalization: textCapitalization,
        style: dmSansRegular(color: readOnly ? Colors.grey : Colors.white, fontSize: 17),
      ),
    );
  }
}

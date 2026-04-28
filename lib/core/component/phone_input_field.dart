import 'package:eazifly_student/core/extensions/num_extentions.dart';
import 'package:eazifly_student/core/theme/colors/main_colors.dart';
import 'package:eazifly_student/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';

class PhoneInputField extends StatefulWidget {
  final String titleText;
  final String? hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? countryCode;
  final bool enabled;
  final String? labelText;
  final String? errorText;

  const PhoneInputField({
    super.key,
    required this.titleText,
    this.hintText,
    required this.controller,
    this.validator,
    this.countryCode,
    this.enabled = true,
    this.labelText,
    this.errorText,
  });

  @override
  State<PhoneInputField> createState() => _PhoneInputFieldState();
}

class _PhoneInputFieldState extends State<PhoneInputField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.titleText,
              style: MainTextStyle.boldTextStyle(
                fontSize: 14,
                color: MainColors.onSecondary,
              ),
            ),
            8.pw,
            if (widget.labelText != null)
              Container(
                height: 26.h,
                width: 66.w,
                decoration: BoxDecoration(
                  color: MainColors.surface,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Text(
                    widget.labelText ?? '',
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 11,
                      color: MainColors.primary,
                    ),
                  ),
                ),
              )
            else
              0.ph,
          ],
        ),
        8.ph,
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          enabled: widget.enabled,
          decoration: InputDecoration(
            hintText: widget.hintText ?? 'Enter phone number',
            hintStyle: MainTextStyle.boldTextStyle(
              fontSize: 12,
              color: MainColors.onSurfaceVariant,
            ),
            errorText: widget.errorText,
            errorStyle: MainTextStyle.regularTextStyle(
              fontSize: 12,
              color: MainColors.onError,
            ),
            filled: true,
            fillColor: MainColors.inputFill,
            enabled: widget.enabled,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1.5.w,
                color: MainColors.outline,
              ),
              borderRadius: 12.cr,
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1.5.w,
                color: MainColors.surfaceVariant,
              ),
              borderRadius: 12.cr,
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(width: 1.5.w),
              borderRadius: 12.cr,
            ),
            contentPadding: EdgeInsets.symmetric(
              vertical: 16.h,
              horizontal: 9.w,
            ),
            counterText: '',
          ),
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.onPrimary,
          ),
          cursorColor: MainColors.primary,
          inputFormatters: [
            LengthLimitingTextInputFormatter(15),
            FilteringTextInputFormatter.digitsOnly,
          ],
          keyboardType: TextInputType.phone,
        ),
      ],
    );
  }
}

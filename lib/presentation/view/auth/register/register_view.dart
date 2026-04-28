import 'dart:developer';
import 'dart:io';

import 'package:eazifly_student/core/component/custom_drop_down.dart';
import 'package:eazifly_student/core/component/titled_form_field.dart';
import 'package:eazifly_student/presentation/controller/auth/register/register_cubit.dart';
import 'package:eazifly_student/presentation/controller/auth/register/register_state.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';
import 'package:image_picker/image_picker.dart';

import 'country_codes_list.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  late RegisterCubit cubit;

  // Profile image state
  File? _selectedImage;
  final ImagePicker _imagePicker = ImagePicker();

  // Password visibility state
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Country code dropdown state
  String _selectedPhoneCountryCode = '+20';

  // WhatsApp phone sync state
  bool _useSameAsPhone = false;

  // Full country list with flag emoji

  @override
  void initState() {
    cubit = context.read<RegisterCubit>();
    super.initState();
  }

  /// Pick profile image from gallery
  Future<void> _pickProfileImage() async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        final file = File(pickedFile.path);

        // Validate file type
        final extension = pickedFile.path.toLowerCase().split('.').last;
        if (!['jpg', 'jpeg', 'png'].contains(extension)) {
          if (!mounted) return;
          delightfulToast(
            message: 'يرجى اختيار صورة بصيغة jpg أو jpeg أو png فقط',
            context: context,
            toastColor: MainColors.onError,
          );
          return;
        }

        // Validate file size (max 2MB)
        final fileSize = await file.length();
        if (fileSize > 2 * 1024 * 1024) {
          if (!mounted) return;
          delightfulToast(
            message: 'حجم الصورة يجب ألا يتجاوز 2 ميجابايت',
            context: context,
            toastColor: MainColors.onError,
          );
          return;
        }

        setState(() {
          _selectedImage = file;
        });
      }
    } catch (e) {
      log('Error picking image: $e');
      if (!mounted) return;
      delightfulToast(
        message: 'حدث خطأ أثناء اختيار الصورة',
        context: context,
        toastColor: MainColors.onError,
      );
    }
  }

  void _toggleUseSameAsPhone(bool? value) {
    setState(() {
      _useSameAsPhone = value ?? false;
    });
    if (value == true) {
      // Copy phone number including country code to WhatsApp
      cubit.whatsAppController.text =
          '${cubit.selectedCountryPhoneCode}${cubit.phoneController.text}';
      cubit.selectedCountryWhatsappCode = cubit.selectedCountryPhoneCode;
    } else {
      cubit.whatsAppController.text = '';
    }
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        context,
        onLeadinTap: () => Navigator.pop(context),
        mainTitle: lang.createNewAccount,
        leadingText: lang.back,
        isCenterTitle: true,
        leadingIcon: Icons.arrow_back_ios,
      ),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: cubit.formKey,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                children: [
                  24.ph,

                  // Profile image
                  // Center(
                  //   child: GestureDetector(
                  //     onTap: _pickProfileImage,
                  //     child: CircleAvatar(
                  //       radius: 50.r,
                  //       backgroundColor: MainColors.primary.withValues(
                  //         alpha: 0.1,
                  //       ),
                  //       backgroundImage: _selectedImage != null
                  //           ? FileImage(_selectedImage!)
                  //           : null,
                  //       child: _selectedImage == null
                  //           ? Icon(
                  //               Icons.person_add,
                  //               size: 40.sp,
                  //               color: MainColors.primary,
                  //             )
                  //           : null,
                  //     ),
                  //   ),
                  // ),

                  // 12.ph,
                  //
                  // Center(
                  //   child: Text(
                  //     lang.profileImageOptional,
                  //     style: MainTextStyle.regularTextStyle(
                  //       fontSize: 12,
                  //       color: MainColors.onSurfaceVariant,
                  //     ),
                  //   ),
                  // ),
                  // 32.ph,

                  16.ph,

                  // First Name
                  TitledFormFieldItem(
                    maxLines: 1,
                    controller: cubit.firstNameController,
                    validator: (value) =>
                        cubit.validateField(value, lang.firstName),
                    formfieldHintText: lang.firstName,
                    titleText: "${lang.firstName} *",
                    iconWidget: 0.ph,
                  ),
                  16.ph,

                  // Last Name
                  TitledFormFieldItem(
                    maxLines: 1,
                    titleText: "${lang.lastName} *",
                    validator: (value) =>
                        cubit.validateField(value, lang.lastName),
                    formfieldHintText: lang.lastName,
                    controller: cubit.lastNameController,
                    iconWidget: 0.ph,
                  ),
                  16.ph,

                  // Email
                  TitledFormFieldItem(
                    maxLines: 1,
                    titleText: "${lang.email} *",
                    formfieldHintText: lang.emailHint,
                    controller: cubit.emailController,
                    validator: (value) =>
                        cubit.validateField(value, lang.email, isEmail: true),
                    iconWidget: 0.ph,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  16.ph,


                  // Phone Number
                  8.ph,
                  Row(
                    children: [
                      Text(
                        "${lang.phoneNumber} *",
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 14,
                          color: MainColors.onSecondary,
                        ),
                      ),
                      8.pw,
                      Container(
                        height: 26.h,
                        width: 66.w,
                        decoration: BoxDecoration(
                          color: MainColors.surface,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Center(
                          child: Text(
                            _selectedPhoneCountryCode ,
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 11,
                              color: MainColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        flex: 2,
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedPhoneCountryCode,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: MainColors.inputFill,
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5.w,
                                color: MainColors.outline,
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.r),
                                bottomLeft: Radius.circular(12.r),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5.w,
                                color: MainColors.surfaceVariant,
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.r),
                                bottomLeft: Radius.circular(12.r),
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(width: 1.5.w),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.r),
                                bottomLeft: Radius.circular(12.r),
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 16.h,
                              horizontal: 8.w,
                            ),
                            isDense: true,
                          ),
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 13,
                            color: MainColors.onPrimary,
                          ),
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            color: MainColors.onSurfaceVariant,
                            size: 20.sp,
                          ),
                          items: countryCodes.map((country) {
                            return DropdownMenuItem<String>(
                              value: country['code'],
                              child: Row(
                                children: [
                                  Text(
                                    country['flag']!,
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    country['code']!,
                                    style: MainTextStyle.boldTextStyle(
                                      fontSize: 12,
                                      color: MainColors.onPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedPhoneCountryCode = value!;
                              cubit.selectedCountryPhoneCode = value;
                              if (_useSameAsPhone) {
                                cubit.selectedCountryWhatsappCode = value;
                              }
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Flexible(
                        flex: 3,
                        child: CustomTextFormField(
                          controller: cubit.phoneController,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return lang.phoneHint;
                            }
                            return null;
                          },
                          // labelText: _selectedPhoneCountryCode,
                          // titleText: "${lang.phoneNumber} *",
                          hintText: lang.phoneHint,
                          enabled: true,
                        ),
                      ),
                    ],
                  ),
                  16.ph,

                  // WhatsApp Number
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: _useSameAsPhone,
                            onChanged: _toggleUseSameAsPhone,
                            activeColor: MainColors.primary,
                          ),
                          Text(
                            lang.useSameAsPhone,
                            style: MainTextStyle.regularTextStyle(
                              fontSize: 14,
                              color: MainColors.onPrimary,
                            ),
                          ),
                        ],
                      ),
                      if (!_useSameAsPhone) ...[
                        8.ph,
                        Row(
                          children: [
                            Text(
                              "${lang.whatsappNumber} *",
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 14,
                                color: MainColors.onSecondary,
                              ),
                            ),
                            8.pw,
                            Container(
                              height: 26.h,
                              width: 66.w,
                              decoration: BoxDecoration(
                                color: MainColors.surface,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Center(
                                child: Text(
                                  cubit.selectedCountryWhatsappCode,
                                  style: MainTextStyle.boldTextStyle(
                                    fontSize: 11,
                                    color: MainColors.primary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                            flex: 2,
                            child: DropdownButtonFormField<String>(
                              initialValue: cubit.selectedCountryWhatsappCode,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: MainColors.inputFill,
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1.5.w,
                                    color: MainColors.outline,
                                  ),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12.r),
                                    bottomLeft: Radius.circular(12.r),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1.5.w,
                                    color: MainColors.surfaceVariant,
                                  ),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12.r),
                                    bottomLeft: Radius.circular(12.r),
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(width: 1.5.w),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12.r),
                                    bottomLeft: Radius.circular(12.r),
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 16.h,
                                  horizontal: 8.w,
                                ),
                                isDense: true,
                              ),
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 13,
                                color: MainColors.onPrimary,
                              ),
                              icon: Icon(
                                Icons.keyboard_arrow_down,
                                color: MainColors.onSurfaceVariant,
                                size: 20.sp,
                              ),
                              items: countryCodes.map((country) {
                                return DropdownMenuItem<String>(
                                  value: country['code'],
                                  child: Row(
                                    children: [
                                      Text(
                                        country['flag']!,
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        country['code']!,
                                        style: MainTextStyle.boldTextStyle(
                                          fontSize: 12,
                                          color: MainColors.onPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  cubit.selectedCountryWhatsappCode = value!;
                                });
                              },
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Flexible(
                            flex: 3,
                            child: CustomTextFormField(
                              controller: cubit.whatsAppController,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return lang.whatsappHint;
                                }
                                return null;
                              },

                              hintText: lang.whatsappHint,
                              enabled: !_useSameAsPhone,
                            ),
                          ),
                        ],
                      ),
                      ],
                    ],
                  ),
                  if (!_useSameAsPhone) 16.ph,

                  // Username
                  TitledFormFieldItem(
                    maxLines: 1,
                    titleText: "${lang.username} *",
                    formfieldHintText: lang.username,
                    controller: cubit.userNameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return lang.usernameRequired;
                      }
                      if (value.length < 3) {
                        return lang.usernameMinLength;
                      }
                      return null;
                    },
                    iconWidget: 0.ph,
                  ),
                  16.ph,

                  // Gender
                  Text(
                    "${lang.gender} *",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 14,
                      color: MainColors.onSecondary,
                    ),
                  ),
                  8.ph,
                  BlocBuilder<RegisterCubit, RegisterState>(
                    buildWhen: (previous, current) =>
                        current is GenderChangedState,
                    builder: (context, state) {
                      return CustomizedDropdownWidget<String>(
                        initialValue: cubit.selectedGender,
                        onChanged: (val) {
                          if (val != null) {
                            cubit.changeGender(val);
                          }
                        },
                        hintText: lang.chooseGender,
                        items: [
                          DropdownMenuItem<String>(
                            value: "male",
                            child: Text(
                              lang.male,
                              style: MainTextStyle.boldTextStyle(fontSize: 14),
                            ),
                          ),
                          DropdownMenuItem<String>(
                            value: "female",
                            child: Text(
                              lang.female,
                              style: MainTextStyle.boldTextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  16.ph,

                  // Password
                  TitledFormFieldItem(
                    titleText: "${lang.password} *",
                    formfieldHintText: lang.password,
                    controller: cubit.passwordController,
                    validator: (value) => cubit.validatePassword(value),
                    iconWidget: 0.ph,
                    maxLines: 1,
                    isPassword: true,
                    obscureText: _isPasswordVisible,
                    suffIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: MainColors.onSurfaceVariant,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                  ),
                  16.ph,

                  // Confirm Password
                  TitledFormFieldItem(
                    maxLines: 1,
                    titleText: "${lang.confirmPassword} *",
                    formfieldHintText: lang.confirmPassword,
                    controller: cubit.passwordConfirmationController,
                    validator: (value) =>
                        cubit.validatePasswordConfirmation(value),
                    iconWidget: 0.ph,
                    isPassword: true,
                    obscureText: _isConfirmPasswordVisible,
                    suffIcon: IconButton(
                      icon: Icon(
                        _isConfirmPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: MainColors.onSurfaceVariant,
                      ),
                      onPressed: () {
                        setState(() {
                          _isConfirmPasswordVisible =
                              !_isConfirmPasswordVisible;
                        });
                      },
                    ),
                  ),
                  16.ph,

                  // Actions
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: [
                        BlocBuilder<RegisterCubit, RegisterState>(
                          buildWhen: (previous, current) =>
                              current is RegisterLoadingState ||
                              current is RegisterSuccessState ||
                              current is RegisterFailedState,
                          builder: (context, state) {
                            return CustomElevatedButton(
                              text: lang.createAccount,
                              onPressed: cubit.registerLoader
                                  ? () {}
                                  : () {
                                      FocusScope.of(context).unfocus();
                                      cubit.register(
                                        context,
                                        profileImage: _selectedImage,
                                      );
                                    },
                              color: MainColors.primary,
                              radius: 16.r,
                              height: 48.h,
                              width: double.infinity,
                              child: cubit.registerLoader
                                  ? SizedBox(
                                      width: 20.w,
                                      height: 20.h,
                                      child:
                                          const CircularProgressIndicator.adaptive(
                                            strokeWidth: 2,
                                          ),
                                    )
                                  : null,
                            );
                          },
                        ),
                        16.ph,

                        BlocBuilder<RegisterCubit, RegisterState>(
                          buildWhen: (previous, current) =>
                              current is RegisterFailedState,
                          builder: (context, state) {
                            if (state is RegisterFailedState) {
                              return Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(12.w),
                                    decoration: BoxDecoration(
                                      color: Colors.red.shade50,
                                      borderRadius: BorderRadius.circular(8.r),
                                      border: Border.all(
                                        color: Colors.red.shade200,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.error_outline,
                                          color: Colors.red.shade600,
                                          size: 16.sp,
                                        ),
                                        8.pw,
                                        Expanded(
                                          child: Text(
                                            state.message,
                                            style:
                                                MainTextStyle.regularTextStyle(
                                                  fontSize: 12,
                                                  color: Colors.red.shade600,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  12.ph,
                                  CustomElevatedButton(
                                    text: lang.retry,
                                    onPressed: () {
                                      cubit.registerWithRetry(context);
                                    },
                                    color: Colors.orange,
                                    radius: 16.r,
                                    height: 40.h,
                                    width: double.infinity,
                                  ),
                                  8.ph,
                                ],
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              lang.alreadyHaveAccount,
                              style: MainTextStyle.regularTextStyle(
                                fontSize: 14,
                                color: MainColors.onPrimary,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacementNamed(
                                  context,
                                  RoutePaths.loginPath,
                                );
                              },
                              child: Text(
                                lang.login,
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 14,
                                  color: MainColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        32.ph,
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

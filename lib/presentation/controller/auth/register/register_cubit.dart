import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:eazifly_student/core/exceptions/exceptions.dart';
import 'package:eazifly_student/domain/entities/auth/register_entities.dart';
import 'package:eazifly_student/domain/use_cases/register_usecase.dart';
import 'package:eazifly_student/presentation/controller/auth/register/register_state.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../core/enums/storage_enum.dart';
import '../../../../core/fire_base_helper/firebase_notifiction.dart';
import '../../../../core/network/handle_token.dart';
import '../../../../data/models/auth/register_tojson.dart';
import '../../layout/layout_cubit.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit({required this.registerUsecase}) : super(RegisterInitial());

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController whatsAppController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordConfirmationController =
      TextEditingController();

  String selectedGender = "female";

  String selectedCountryPhoneCode = "+20";
  String selectedCountryWhatsappCode = "+20";

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  RegisterEntity? registerEntity;
  RegisterUsecase registerUsecase;
  bool registerLoader = false;

  void changeGender(String gender) {
    selectedGender = gender;
    emit(GenderChangedState(selectedGender));
  }

  void setCountryPhoneCode(String isoCode, String countryCode) {
    selectedCountryPhoneCode = '+$countryCode';
  }

  void setCountryWhatsappCode(String isoCode, String countryCode) {
    selectedCountryWhatsappCode = '+$countryCode';
  }

  bool validatePasswordMatch() {
    return passwordController.text == passwordConfirmationController.text;
  }

  String? validateField(
    String? value,
    String fieldName, {
    bool isEmail = false,
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName مطلوب';
    }

    if (isEmail) {
      final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
      if (!emailRegex.hasMatch(value)) {
        return 'البريد الإلكتروني غير صالح';
      }
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'كلمة المرور مطلوبة';
    }
    if (value.length < 6) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }
    return null;
  }

  String? validatePasswordConfirmation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'تأكيد كلمة المرور مطلوب';
    }
    if (value != passwordController.text) {
      return 'كلمة المرور غير متطابقة';
    }
    return null;
  }

  Future<void> register(BuildContext context, {File? profileImage}) async {
    try {
      registerLoader = true;
      emit(RegisterLoadingState());

      if (!formKey.currentState!.validate()) {
        registerLoader = false;
        emit(RegisterValidationErrorState("يرجى التحقق من البيانات المدخلة"));
        return;
      }

      if (!validatePasswordMatch()) {
        registerLoader = false;
        emit(RegisterValidationErrorState("كلمة المرور غير متطابقة"));
        delightfulToast(
          message: "كلمة المرور غير متطابقة",
          context: context,
          toastColor: MainColors.onError,
        );
        return;
      }

      log("📤 بدء عملية التسجيل...");

      final registrationData = RegisterToJson(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim().isEmpty
            ? null
            : '$selectedCountryPhoneCode${phoneController.text.trim()}',
        whatsApp: whatsAppController.text.trim().isEmpty
            ? null
            : '$selectedCountryWhatsappCode${whatsAppController.text.trim()}',
        gender: selectedGender,
        password: passwordController.text,
        userName: userNameController.text.trim(),
        passwordConfirmation: passwordConfirmationController.text,
      );

      final data = await registerUsecase.call(
        parameter: RegisterParameters(data: registrationData),
      );

      data.fold(
        (failure) {
          log("❌ فشل التسجيل: ${failure.toString()}");
          registerLoader = false;
          emit(RegisterFailedState(failure.message));
          delightfulToast(
            message: failure.message,
            context: context,
            toastColor: MainColors.onError,
          );
        },

        (response) async {
          log("✅ تم التسجيل بنجاح");

          if (response.data != null) {
            if (response.data?.token != null &&
                response.data!.token!.isNotEmpty) {
              TokenUtil.saveToken(response.data!.token!);
              log("🔐 تم حفظ التوكن: ${response.data!.token}");
            }

            GetStorage().write(
              StorageEnum.loginModel.name,
              jsonEncode(response.data),
            );

            String fcmToken =
                await NotificationService.instance.getFcmToken() ?? "";
            log("📱 FCM Token: $fcmToken");

            if (fcmToken.isNotEmpty && context.mounted) {
              context.read<HomeCubit>().updateFcmToken(fcmToken: fcmToken);
            }

            registerLoader = false;
            registerEntity = response;

            emit(RegisterSuccessState());

            if (!context.mounted) return;

            delightfulToast(
              message: response.message ?? "تم التسجيل بنجاح!",
              context: context,
              toastColor: MainColors.success,
            );

            clearControllers();

            Future.delayed(Duration.zero, () {
              if (context.mounted) {
                context.read<LayoutCubit>().changeIndex(0);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  RoutePaths.layoutPath,
                  (route) => false,
                );
              }
            });
          } else {
            log("⚠️ استجابة فارغة من الخادم");
            registerLoader = false;
            emit(RegisterFailedState("حدث خطأ غير متوقع"));
            delightfulToast(
              message: response.message ?? "حدث خطأ غير متوقع",
              context: context,
              toastColor: MainColors.accent,
            );
          }
        },
      );
    } catch (e) {
      log("💥 خطأ غير متوقع في التسجيل: $e");
      registerLoader = false;
      if (e is ServerException) {
        emit(RegisterFailedState(e.message));
        if (!context.mounted) return;
        delightfulToast(
          message: e.message,
          context: context,
          toastColor: MainColors.onError,
        );
      } else {
        emit(RegisterFailedState("حدث خطأ غير متوقع"));
        if (!context.mounted) return;
        delightfulToast(
          message: "حدث خطأ غير متوقع، يرجى المحاولة مرة أخرى",
          context: context,
          toastColor: MainColors.onError,
        );
      }
    }
  }

  Future<void> registerWithRetry(
    BuildContext context, {
    int maxRetries = 3,
  }) async {
    int attemptCount = 0;

    while (attemptCount < maxRetries) {
      attemptCount++;
      log("🔄 محاولة التسجيل رقم $attemptCount من $maxRetries");
      if (!context.mounted) return;

      await register(context);

      if (state is RegisterSuccessState) {
        break;
      }

      if (attemptCount < maxRetries) {
        await Future.delayed(Duration(seconds: attemptCount * 2));
      }
    }
  }

  void clearControllers() {
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    phoneController.clear();
    whatsAppController.clear();
    passwordController.clear();
    userNameController.clear();
    passwordConfirmationController.clear();
    selectedGender = "female";
  }

  @override
  Future<void> close() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    whatsAppController.dispose();
    passwordController.dispose();
    userNameController.dispose();
    passwordConfirmationController.dispose();
    return super.close();
  }
}

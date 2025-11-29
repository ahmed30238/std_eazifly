import 'dart:convert';
import 'dart:developer';

import 'package:eazifly_student/core/enums/storage_enum.dart';
import 'package:eazifly_student/core/fire_base_helper/firebase_notifiction.dart';
import 'package:eazifly_student/core/helper_methods/helper_methods.dart';
import 'package:eazifly_student/core/network/handle_token.dart';
import 'package:eazifly_student/core/routes/paths.dart';
import 'package:eazifly_student/core/theme/colors/main_colors.dart';
import 'package:eazifly_student/domain/entities/login_entities.dart';
import 'package:eazifly_student/domain/use_cases/login_usecase.dart';
import 'package:eazifly_student/presentation/controller/auth/login/login_state.dart';
import 'package:eazifly_student/presentation/controller/home_controller/home_cubit.dart';
import 'package:eazifly_student/presentation/controller/layout/layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.loginUsecase}) : super(LoginInitial());

  static LoginCubit get(context) => BlocProvider.of(context);

  final LoginUseCase loginUsecase;

  // Controllers
  final TextEditingController loginController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  bool isVisible = true;
  bool loginLoader = false;
  LoginEntity? entities;

  void changeVisibility() {
    isVisible = !isVisible;
    emit(ChangePasswordVisibility());
  }

  String detectInputType(String input) {
    final trimmedInput = input.trim();

    final emailRegExp = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (emailRegExp.hasMatch(trimmedInput)) {
      return 'email';
    }

    final phoneRegExp = RegExp(r'^[\+]?[0-9\s\-\(\)]{8,15}$');
    if (phoneRegExp.hasMatch(trimmedInput)) {
      return 'phone';
    }

    return 'username';
  }

  String getInputTypeDisplayText() {
    final inputValue = loginController.text.trim();
    if (inputValue.isEmpty) return "رقم الهاتف / الإيميل / اسم المستخدم";

    final inputType = detectInputType(inputValue);
    switch (inputType) {
      case 'email':
        return "الإيميل";
      case 'phone':
        return "رقم الهاتف";
      case 'username':
        return "اسم المستخدم";
      default:
        return "رقم الهاتف / الإيميل / اسم المستخدم";
    }
  }

  //! ##################### Login ##########################

  Future<void> tryToLogin(BuildContext context) async {
    if (loginLoader) return;

    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      loginLoader = true;
      emit(LoginLoadingState());

      final inputValue = loginController.text.trim();
      final inputType = detectInputType(inputValue);

      final loginParams = LoginParameter(
        email: inputType == 'email' ? inputValue : null,
        phone: inputType == 'phone' ? inputValue : null,
        userName: inputType == 'username' ? inputValue : null,
        password: passwordController.text,
      );

      final result = await loginUsecase.call(parameter: loginParams);

      result.fold(
        (failure) {
          loginLoader = false;
          emit(LoginFailedState());

          if (!context.mounted) return;

          delightfulToast(
            message: failure.message,
            context: context,
            toastColor: MainColors.onError,
          );
        },

        (loginEntity) async {
          if (loginEntity.data == null) {
            loginLoader = false;
            emit(LoginFailedState());

            if (!context.mounted) return;

            delightfulToast(
              message: loginEntity.message ?? "فشل تسجيل الدخول",
              context: context,
              toastColor: MainColors.onError,
            );
            return;
          }

          await TokenUtil.saveToken(loginEntity.data?.token ?? "");
          await GetStorage().write(
            StorageEnum.loginModel.name,
            jsonEncode(loginEntity.data),
          );

          final String fcmToken =
              await NotificationService.instance.getFcmToken() ?? "noFcmToken";
          log("FCM Token: $fcmToken");

          if (!context.mounted) return;

          await HomeCubit.get(context).updateFcmToken(fcmToken: fcmToken);
          if (!context.mounted) return;

          context.read<LayoutCubit>().changeIndex(0);
          loginLoader = false;
          entities = loginEntity;
          emit(LoginSuccessState());

          if (!context.mounted) return;

          delightfulToast(
            message: loginEntity.message ?? "تم تسجيل الدخول بنجاح",
            context: context,
          );

          Future.delayed(Duration.zero, () {
            if (context.mounted) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                RoutePaths.layoutPath,
                (route) => false,
              );
            }
          });
        },
      );
    } catch (e) {
      loginLoader = false;
      emit(LoginFailedState());

      if (!context.mounted) return;

      delightfulToast(
        message: "حدث خطأ غير متوقع",
        context: context,
        toastColor: MainColors.onError,
      );

      log("Login Error: $e");
    }
  }

  @override
  Future<void> close() {
    loginController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    return super.close();
  }
}

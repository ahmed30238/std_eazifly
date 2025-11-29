import 'package:dartz/dartz.dart';
import 'package:eazifly_student/data/models/auth/login_tojson.dart';
import 'package:eazifly_student/domain/base_repo/repo.dart';
import 'package:equatable/equatable.dart';

import '../../core/base_usecase/base_usecase.dart';
import '../../core/general_failure/failure.dart';
import '../entities/login_entities.dart';

class LoginUseCase extends BaseUsecase<LoginEntity, LoginParameter> {
  final BaseRepository baseRepository;

  LoginUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, LoginEntity>> call({
    required LoginParameter parameter,
  }) async {
    final validationResult = _validateCredentials(parameter);
    if (validationResult != null) {
      return Left(Failure(message: validationResult));
    }

    final credential = _getLoginCredential(parameter);
    if (credential == null) {
      return const Left(
        Failure(message: 'يجب إدخال رقم الهاتف أو الإيميل أو اسم المستخدم'),
      ); //
    }

    final requestModel = LoginToJson(
      phone: parameter.phone,
      email: parameter.email,
      userName: parameter.userName,
      password: parameter.password,
    );

    return await baseRepository.login(data: requestModel);
  }

  String? _validateCredentials(LoginParameter params) {
    final hasCredential =
        (params.phone?.trim().isNotEmpty ?? false) ||
        (params.email?.trim().isNotEmpty ?? false) ||
        (params.userName?.trim().isNotEmpty ?? false);

    if (!hasCredential) {
      return 'يجب إدخال طريقة تسجيل دخول واحدة على الأقل';
    }

    if (params.password.isEmpty) {
      return 'كلمة المرور مطلوبة';
    }

    if (params.password.length < 6) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }

    if (params.email != null &&
        params.email!.isNotEmpty &&
        !_isValidEmail(params.email!)) {
      return 'البريد الإلكتروني غير صحيح';
    }

    if (params.phone != null &&
        params.phone!.isNotEmpty &&
        !_isValidPhone(params.phone!)) {
      return 'رقم الهاتف غير صحيح';
    }

    return null;
  }

  MapEntry<String, String>? _getLoginCredential(LoginParameter params) {
    if (params.phone?.trim().isNotEmpty == true) {
      return MapEntry("phone", params.phone!.trim());
    }
    if (params.email?.trim().isNotEmpty == true) {
      return MapEntry("email", params.email!.trim());
    }
    if (params.userName?.trim().isNotEmpty == true) {
      return MapEntry("user_name", params.userName!.trim());
    }
    return null;
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    return RegExp(r'^01[0-2,5]{1}[0-9]{8}$').hasMatch(phone);
  }
}

class LoginParameter extends Equatable {
  final String? phone;
  final String? email;
  final String? userName;
  final String password;

  const LoginParameter({
    this.phone,
    this.email,
    this.userName,
    required this.password,
  });

  @override
  List<Object?> get props => [phone, email, userName, password];
}

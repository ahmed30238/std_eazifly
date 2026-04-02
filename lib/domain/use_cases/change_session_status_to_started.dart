import 'package:dartz/dartz.dart';
import '../../core/base_usecase/base_usecase.dart';
import '../../core/general_failure/failure.dart';
import '../base_repo/repo.dart';
import '../entities/my_programs/change_session_status_to_started_entity.dart';
import 'change_session_status_usecase.dart';

class ChangeSessionStatusToStartedUseCase
    extends
        BaseUsecase<
          ChangeSessionStatusToStartedEntity,
          ChangeSessionStatusParameters
        > {
  final BaseRepository baseRepository;

  ChangeSessionStatusToStartedUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, ChangeSessionStatusToStartedEntity>> call({
    required ChangeSessionStatusParameters parameter,
  }) async {
    return await baseRepository.changeSessionStatusToStarted(
      data: parameter.data,
    );
  }
}

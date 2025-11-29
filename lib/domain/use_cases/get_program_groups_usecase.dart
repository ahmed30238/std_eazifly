import 'package:dartz/dartz.dart';
import 'package:eazifly_student/core/base_usecase/base_usecase.dart';
import 'package:eazifly_student/core/general_failure/failure.dart';
import 'package:eazifly_student/domain/base_repo/repo.dart';
import 'package:eazifly_student/domain/entities/group_programs/get_program_group_entity.dart';

class GetProgramGroupsUseCase
    extends BaseUsecase<GetProgramGroupsEntity, GetProgramGroupsParameters> {
  final BaseRepository baseRepository;

  GetProgramGroupsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetProgramGroupsEntity>> call({
    required GetProgramGroupsParameters parameter,
  }) async {
    return await baseRepository.getProgramGroups(
      programPlanId: parameter.programPlanId,
    );
  }
}

class GetProgramGroupsParameters {
  final int programPlanId;

  GetProgramGroupsParameters({required this.programPlanId});
}

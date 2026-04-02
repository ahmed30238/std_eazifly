import 'package:dartz/dartz.dart';

import '../../core/base_usecase/base_usecase.dart';
import '../../core/general_failure/failure.dart';
import '../base_repo/repo.dart';
import '../entities/my_programs/get_meeting_url_entity.dart';

class GetMeetingUrlUseCase
    extends BaseUsecase<GetMeetingUrlEntity, GetMeetingUrlParameters> {
  final BaseRepository baseRepository;

  GetMeetingUrlUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetMeetingUrlEntity>> call({
    required GetMeetingUrlParameters parameter,
  }) async {
    return await baseRepository.getMeetingUrl(sessionId: parameter.sessionId);
  }
}

class GetMeetingUrlParameters {
  final int sessionId;

  GetMeetingUrlParameters({required this.sessionId});
}

// ignore_for_file: unrelated_type_equality_checks

import 'dart:developer';

import 'package:eazifly_student/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly_student/presentation/view/layout/home_page/current_session/widgets/session_cards_widget.dart';
import 'package:eazifly_student/presentation/view/lecture/widgets/lecture_stats_row.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../controller/chats/chats_state.dart';
import '../../../../controller/my_programs/myprograms_cubit.dart';
import '../../../lecture/widgets/lecture_state_helper.dart';

class CurrentSession extends StatefulWidget {
  const CurrentSession({super.key});

  @override
  State<CurrentSession> createState() => _CurrentSessionState();
}

class _CurrentSessionState extends State<CurrentSession> {
  late HomeCubit cubit;
  late ChatsCubit chatsCubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<HomeCubit>();
    chatsCubit = context.read<ChatsCubit>();
    _initSequentially();
  }

  Future<void> _initSequentially() async {
    await cubit.getHomeCurrentSession();
    await cubit.checkChat();
  }

  // ─── Shimmer Helpers ───────────────────────────────────────────

  /// مستطيل shimmer عام — بنستخدمه جوه كل skeleton
  Widget _shimmerBox({
    required double height,
    double? width,
    double radius = 8,
  }) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  /// Wrapper واحد للـ shimmer colors عشان منكررش
  Widget _shimmer({required Widget child}) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFE0E0E0),
      highlightColor: const Color(0xFFF5F5F5),
      child: child,
    );
  }

  // ─── AppBar Skeleton ───────────────────────────────────────────
  Widget _appBarSkeleton() {
    return _shimmer(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _shimmerBox(height: 18.h, width: 60.w, radius: 6),
              _shimmerBox(height: 18.h, width: 120.w, radius: 6),
              _shimmerBox(height: 18.h, width: 40.w, radius: 6),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Program Card Skeleton ─────────────────────────────────────
  Widget _programCardSkeleton() {
    return _shimmer(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        height: 78.h,
        width: double.infinity,
        decoration: BoxDecoration(borderRadius: 12.cr, color: Colors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _shimmerBox(height: 11.h, width: 70.w, radius: 4),
            10.5.ph,
            _shimmerBox(height: 12.h, width: 140.w, radius: 4),
          ],
        ),
      ),
    );
  }

  // ─── LectureStats Skeleton (3 columns) ────────────────────────
  Widget _lectureStatsSkeleton() {
    return _shimmer(
      child: Row(
        children: List.generate(3, (i) {
          return Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 6.w),
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: MainColors.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // العنوان الصغير
                  _shimmerBox(height: 10.h, width: 50.w, radius: 4),
                  8.ph,
                  // القيمة
                  _shimmerBox(height: 14.h, radius: 4),
                  6.ph,
                  // تفصيلة اضافية (حالة الجلسة فيها chip)
                  if (i == 2)
                    _shimmerBox(height: 24.h, width: 60.w, radius: 12),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // ─── Buttons Skeleton ──────────────────────────────────────────
  Widget _buttonsSkeleton() {
    return _shimmer(
      child: Row(
        children: [
          Container(
            height: 48.h,
            width: 196.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
          8.pw,
          Container(
            height: 45.h,
            width: 138.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight.w),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            if (cubit.getHomeCurrentSessionEntity == null) {
              return _appBarSkeleton(); // ✅ skeleton
            }
            return CustomAppBar(
              context,
              mainTitle:
                  cubit.getHomeCurrentSessionEntity?.data?.programTitle ?? "",
              leadingText: "المواعيد",
              isCenterTitle: true,
            );
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            16.ph,

            // ── Program Card ──────────────────────────────────────
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                if (cubit.getHomeCurrentSessionLoader ||
                    cubit.getHomeCurrentSessionEntity == null) {
                  return _programCardSkeleton(); // ✅ skeleton
                }
                final title =
                    cubit.getHomeCurrentSessionEntity?.data?.programTitle ?? "";
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  height: 78.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: 12.cr,
                    color: MainColors.inputFill,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: SizedBox(
                      width: 216.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "إسم البرنامج",
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 11,
                              color: MainColors.onSurfaceSecondary,
                            ),
                          ),
                          10.5.ph,
                          Text(
                            title,
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 12,
                              color: MainColors.onSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            8.ph,

            // ── LectureStats ──────────────────────────────────────
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                if (cubit.getHomeCurrentSessionLoader ||
                    cubit.getHomeCurrentSessionEntity == null) {
                  return _lectureStatsSkeleton(); // ✅ skeleton
                }
                final item = cubit.getHomeCurrentSessionEntity?.data;
                log("key: ${item?.status?.key}");
                return LectureStats(
                  horizontalPadding: 0,
                  status: LectureStatesEnum.pending,
                  reJoin: item?.status?.key == "started",
                  statusLabel: item?.status?.label,
                  statusContainerColor: MainColors.surface,
                  statusTextColor: MainColors.primary,
                  nextLecture: "${item?.sessionTime?.substring(0, 5)}",
                  onRejoinTap: () {},
                  duration: "${item?.duration} دقيقة",
                  titleText: const [
                    "المحاضرة التالية",
                    "مدة الجلسة",
                    "حالة الجلسة",
                  ],
                );
              },
            ),
            8.ph,

            SessionCardsWidget(cubit: cubit, stdTitleList: stdTitleList),
            24.ph,

            // ── Late Warning ──────────────────────────────────────
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                final item = cubit.getHomeCurrentSessionEntity?.data;
                if (item?.status?.key == "started") {
                  return Row(
                    children: [
                      SvgPicture.asset(
                        height: 24.h,
                        width: 24.w,
                        Assets.iconsRejectRequest,
                        fit: BoxFit.scaleDown,
                      ),
                      4.pw,
                      Expanded(
                        child: Text(
                          "انت متاخر علي المحاضرة قم بالتوجة الي المحاضرة بالضغط علي الرابط المرفق",
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 12,
                            color: MainColors.onError,
                          ),
                        ),
                      ),
                    ],
                  );
                }
                return 0.ph;
              },
            ),

            const Spacer(),

            // ── Action Buttons ────────────────────────────────────
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                final item = cubit.getHomeCurrentSessionEntity?.data;

                // لو البيانات لسه بتتحمل نشيل skeleton للأزرار
                if (cubit.getHomeCurrentSessionLoader ||
                    cubit.getHomeCurrentSessionEntity == null) {
                  return _buttonsSkeleton(); // ✅ skeleton
                }

                return Row(
                  children: [
                    // ── زرار المحاضرة ───────────────────────────
                    CustomElevatedButton(
                      height: 48.h,
                      width: 196.w,
                      color: MainColors.primary,
                      radius: 16.r,
                      text: "التوجهة الي المحاضرة",
                      onPressed: () {
                        final sessionStartTime = item?.sessionDatetime;
                        final duration =
                            int.tryParse(item?.duration ?? "0") ?? 0;
                        final sessionId = item?.id ?? 0;
                        final meetingUrl = item?.meetingUrl;
                        final lectureState = LectureStateHelper.getLectureState(
                          nextSession: item?.sessionDatetime.toString(),
                          nextSessionDuration: int.tryParse(
                            item?.duration ?? "0",
                          ),
                        );
                        handleJoinSession(
                          context: context,
                          cubit: context.read<MyProgramsCubit>(),
                          sessionId: sessionId,
                          meetingUrl: meetingUrl,
                          sessionStartTime: sessionStartTime,
                          duration: duration,
                          lectureState: lectureState,
                        );
                      },
                    ),
                    8.pw,

                    BlocConsumer<HomeCubit, HomeState>(
                      listener: (context, state) {},
                      builder: (context, homeState) {
                        return BlocSelector<ChatsCubit, ChatsState, bool>(
                          selector: (state) =>
                              context.read<ChatsCubit>().getMyChatsLoader,
                          builder: (context, isChatsLoading) {
                            return CustomElevatedButton(
                              height: 45.h,
                              width: 138.w,
                              color: MainColors.background,
                              textColor: MainColors.primary,
                              borderColor: MainColors.primary,
                              radius: 16.r,
                              text: "تواصل مع المعلم",
                              textSize: 14,
                              onPressed: () async {
                                var checkChatData = cubit.checkChatEntity?.data;

                                if (checkChatData == null) {
                                  await cubit.checkChat();
                                  checkChatData = cubit.checkChatEntity?.data;
                                  if (checkChatData == null) return;
                                }

                                final int chatId = checkChatData.id ?? 0;

                                // ✅ لو getMyChats لسه شغالة نستنى — لو خلصت مش هتعمل حاجة
                                // if (chatsCubit.getMyChatsLoader) {
                                //   await chatsCubit.getMyChats();
                                // }

                                log(
                                  "partic1 name is ${checkChatData.participant1?.name}",
                                );
                                chatsCubit.fillReceiverData(
                                  participant1: checkChatData.participant1,
                                  participant2: checkChatData.participant2,
                                );
                                log(
                                  "instructor: ${chatsCubit.currentInstructor?.name}",
                                );
                                if (!context.mounted) return;

                                Navigator.pushNamed(
                                  context,
                                  RoutePaths.dmViewPath,
                                  arguments: {
                                    "cubit": chatsCubit,
                                    "chatId": chatId.toString(),
                                  },
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                );
              },
            ),
            32.ph,
          ],
        ),
      ),
    );
  }
}

var stdTitleList = ["الطلاب الاخرين", "بينات المحاضرة", "الرابط"];

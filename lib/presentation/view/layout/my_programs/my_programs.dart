import 'dart:developer';

import 'package:eazifly_student/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly_student/core/component/suffix_menu_form_field.dart';
import 'package:eazifly_student/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly_student/presentation/controller/my_programs/myprograms_cubit.dart';
import 'package:eazifly_student/presentation/controller/my_programs/myprograms_state.dart';
import 'package:eazifly_student/presentation/controller/programs_under_review/programs_under_review_cubit.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/widgets/my_programs_loder.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/widgets/program_item.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/widgets/program_navigation.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class MyProgramsView extends StatefulWidget {
  const MyProgramsView({super.key});

  @override
  State<MyProgramsView> createState() => _MyProgramsViewState();
}

class _MyProgramsViewState extends State<MyProgramsView> {
  late MyProgramsCubit cubit;
  final GetStorage storage = GetStorage();

  static const String _tutorialCompletedKey = 'my_programs_tutorial_completed';

  GlobalKey keyReviewButton = GlobalKey();
  late TutorialCoachMark tutorialCoachMark;
  List<TargetFocus> targets = [];

  @override
  void initState() {
    cubit = context.read<MyProgramsCubit>();
    context.read<ProgramsUnderReviewCubit>().getUserOrders();
    cubit.getMyPrograms();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (!_isTutorialCompleted()) {
          showTutorial();
        }
      });
    });

    super.initState();
  }

  bool _isTutorialCompleted() {
    return storage.read(_tutorialCompletedKey) ?? false;
  }

  void _markTutorialCompleted() {
    storage.write(_tutorialCompletedKey, true);
  }

  void showTutorial() {
    var lang = context.loc!;
    initTargets();
    tutorialCoachMark = TutorialCoachMark(
      targets: targets,
      textSkip: lang.skip,
      paddingFocus: 10,
      colorShadow: Colors.black.withValues(alpha: 0.8),
      onFinish: () {
        log(lang.tutorialFinished);
        _markTutorialCompleted();
      },
      onSkip: () {
        log(lang.tutorialSkipped);
        _markTutorialCompleted();
        return true;
      },
    )..show(context: context);
  }

  void initTargets() {
    var lang = context.loc!;
    targets.clear();
    targets.add(
      TargetFocus(
        identify: "review_button",
        keyTarget: keyReviewButton,
        contents: [
          TargetContent(
            align: ContentAlign.bottom,
            child: Text(
              lang.reviewProgramsTutorial,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  void resetTutorial() {
    storage.remove(_tutorialCompletedKey);
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;

    return Scaffold(
      appBar: CustomAppBar(
        context,
        mainTitle: lang.myPrograms,
        leadingText: "",
        leadingCustomWidth: 10.w,
        customAction: [
          InkWell(
            key: keyReviewButton,
            onTap: () => Navigator.pushNamed(
              context,
              RoutePaths.programsUnderReviewView,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: SvgPicture.asset(Assets.iconsMyProgramAppbar),
            ),
          ),
        ],
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          16.ph,
          CustomTextFormField(
            prefixIconWidget: const PrefixSearchFormField(),
            controller: TextEditingController(),
            hintText: lang.search,
            suffixIconWidget: const SuffixMenuFormField(),
          ),
          16.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              final programsUnderReview = context
                  .select<ProgramsUnderReviewCubit, List?>(
                    (cubit) => cubit.getUserOrdersEntity?.data,
                  );

              // ── Loading ──────────────────────────────────
              if (cubit.getMyProgramsLoader) {
                return const MyProgramsLoader();
              }

              // ── Error ────────────────────────────────────
              if (state is GetMyProgramsErrorState) {
                return Center(child: Text(state.errorMessage));
              }

              // ── Success ──────────────────────────────────
              final myPrograms = cubit.getMyProgramsEntity?.data;
              final hasUnderReview = programsUnderReview?.isNotEmpty == true;
              final hasPrograms = myPrograms?.isNotEmpty == true;

              // Empty state — nothing at all
              if (!hasPrograms && !hasUnderReview) {
                return Column(
                  children: [
                    NoDataAnimatedImageWidget(message: lang.noSubscriptions),
                    24.ph,
                    GestureDetector(
                      onTap: () => context.read<LayoutCubit>().changeIndex(1),
                      child: Text(
                        lang.subscribeNow,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: MainColors.primary,
                        ),
                      ),
                    ),
                  ],
                );
              }

              // Only under-review programs, no active ones
              if (!hasPrograms && hasUnderReview) {
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context,
                    RoutePaths.programsUnderReviewView,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      270.ph,
                      Center(
                        child: Text(
                          lang.programsUnderReview,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 16,
                            color: MainColors.primary,
                          ),
                        ),
                      ),
                      8.ph,
                      Center(
                        child: Text(
                          lang.tapToAddSessions,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 16,
                            color: MainColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              // ── Main list ─────────────────────────────────
              return ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: myPrograms!.length,
                separatorBuilder: (_, __) => 20.ph,
                itemBuilder: (context, index) {
                  final item = myPrograms[index];

                  // حساب الـ duration من الـ plan
                  final duration =
                      "${item.plan?.duration ?? ""} ${lang.minutes}";

                  // عدد الجلسات في الأسبوع كـ nextLec بدل الجلسة القادمة
                  final sessionsPerWeek =
                      "${item.plan?.numberOfSessionPerWeek ?? ""} ${lang.sessionPerWeek}";

                  // حالة الاشتراك
                  final statusKey = item.subscriptionStatus?.key ?? "";

                  // أيام المتبقية
                  final daysLeft = item.daysToExpire ?? 0;
                  final daysLeftText = daysLeft > 0
                      ? item.expireDate ?? ""
                      : lang.expired;

                  return ProgramItem(
                    image: item.plan?.program != null ? "" : "",
                    title: item.program ?? "",
                    desc: item.plan?.subscriptionPlan ?? "",
                    nextLec: sessionsPerWeek,
                    duration: duration,
                    status: statusKey,
                    isRejoin: false,
                    // مفيش current_session في الداتا الجديدة
                    timeDiff: daysLeftText,
                    onRejoinTap: () {},
                    onTap: cubit.getAssignedChildrenLoader
                        ? () {}
                        : () async {
                            await cubit
                                .getAssignedChildrenToProgram(
                                  subscriptionId: item.mainSubscriptionId ?? -1,
                                )
                                .then((value) {
                                  if (!context.mounted) return;

                                  onMyProgramTap(
                                    context: context,
                                    cubit: cubit,
                                    item: item,
                                    programId: item.programId ?? -1,
                                    noOfChildren:
                                        cubit
                                            .getAssignedChildrenToProgramEntity
                                            ?.data
                                            ?.length ??
                                        0,
                                  );
                                });
                          },
                  );
                },
              );
            },
          ),
          20.ph,
        ],
      ),
    );
  }
}

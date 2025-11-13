import 'dart:developer';

import 'package:eazifly_student/presentation/controller/my_account_controllers/subscriptionmanagement_cubit.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/subscriptions_management_view/general_confirm_payment_view%20copy/widgets/confirm_payment_button.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/subscriptions_management_view/general_confirm_payment_view%20copy/widgets/plan_subscription_details_container.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/subscriptions_management_view/general_confirm_payment_view%20copy/widgets/the_example_image.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/subscriptions_management_view/general_confirm_payment_view%20copy/widgets/transfer_section_example_step_one_widget.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/subscriptions_management_view/general_confirm_payment_view%20copy/widgets/transfer_section_example_step_two_widget.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class GeneralConfirmPaymentView extends StatefulWidget {
  final bool isUpgrade;
  final int methodId;

  const GeneralConfirmPaymentView({
    super.key,
    required this.methodId,
    required this.isUpgrade,
  });

  @override
  State<GeneralConfirmPaymentView> createState() =>
      _GeneralConfirmPaymentViewState();
}

class _GeneralConfirmPaymentViewState extends State<GeneralConfirmPaymentView> {
  late SubscriptionManagementCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = SubscriptionManagementCubit.get(context);
    _initializePaymentDetails();
  }

  void _initializePaymentDetails() {
    _cubit.getPamyentMethodDetails(methodId: widget.methodId);
  }

  dynamic get _currentData {
    if (widget.isUpgrade) {
      return _cubit.filterPlansEntity?.data;
    }
    return _cubit.planDetailsEntity?.data;
  }

  Map<String, dynamic> get _priceInfo {
    final data = _currentData;
    final price = int.tryParse(data?.price ?? "0") ?? 0;
    final discountPrice = int.tryParse(data?.discountPrice ?? "0") ?? 0;
    final discountAmount = price - discountPrice;
    final currency = data?.currency ?? "";

    return {
      'price': price,
      'discountPrice': discountPrice,
      'discountAmount': discountAmount,
      'currency': currency,
      'values': [
        "$price $currency",
        "$discountAmount $currency",
        "$discountPrice $currency",
      ],
    };
  }

  @override
  Widget build(BuildContext context) {
    log("isUpgrade: ${widget.isUpgrade}");
    final lang = context.loc!;
    final priceInfo = _priceInfo;

    return Scaffold(
      appBar: CustomAppBar(
        context,
        mainTitle: lang.confirmPaymentProcess,
        leadingText: "",
        isCenterTitle: true,
      ),
      body: _buildBody(context, lang, priceInfo),
    );
  }

  Widget _buildBody(
    BuildContext context,
    dynamic lang,
    Map<String, dynamic> priceInfo,
  ) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        _buildPlanDetails(priceInfo['values'], widget.isUpgrade),
        20.ph,
        _buildTransferMethodTitle(),
        8.ph,
        _buildStepOne(priceInfo['currency']),
        16.ph,
        _buildStepTwo(),
        16.ph,
        const TheExampleImage(),
        28.37.ph,
        _buildConfirmButton(),
        32.ph,
      ],
    );
  }

  Widget _buildPlanDetails(List<String> values, bool isUpgrade) {
    return PlanSubscriptionDetailsContainer(
      isUpgrade: isUpgrade,
      currentData: _currentData,
      subscriptionManagementCubit: _cubit,
      values: values,
    );
  }

  Widget _buildTransferMethodTitle() {
    return Text(
      "طريقة التحويل",
      style: MainTextStyle.boldTextStyle(
        fontSize: 12,
        color: MainColors.primary,
      ),
    );
  }

  Widget _buildStepOne(String currency) {
    return TransferSectionExampleStepOneWidget(
      subscriptionmanagementCubit: _cubit,
      currentData: _currentData,
      currency: currency,
    );
  }

  Widget _buildStepTwo() {
    return TransferSectionExampleStepTwoWidget(
      isUpgrade: widget.isUpgrade,
      subscriptionmanagementCubit: _cubit,
    );
  }

  Widget _buildConfirmButton() {
    return ConfirmPaymentButton(
      subscriptionmanagementCubit: _cubit,
      isUpgrade: widget.isUpgrade,
    );
  }
}

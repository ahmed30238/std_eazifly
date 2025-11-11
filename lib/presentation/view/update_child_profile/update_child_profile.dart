import 'dart:developer';

import 'package:eazifly_student/core/component/custom_drop_down.dart';
import 'package:eazifly_student/core/component/titled_form_field.dart';
import 'package:eazifly_student/core/enums/gender_enum.dart';
import 'package:eazifly_student/data/models/auth/login_model.dart';
import 'package:eazifly_student/presentation/controller/account_data/update_child_profile_controller/updatechildprofile_cubit.dart';
import 'package:eazifly_student/presentation/view/account_data/widgets/profile_image_widget.dart';
import 'package:eazifly_student/presentation/view/account_data/widgets/user_name_text.dart';
import 'package:eazifly_student/presentation/view/layout/home_page/home_page.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

import '../../controller/account_data/update_child_profile_controller/updatechildprofile_state.dart';

class UpdateChildProfile extends StatefulWidget {
  final int userId;
  final bool fromSettings;

  const UpdateChildProfile({
    super.key,
    required this.userId,
    this.fromSettings = false,
  });

  @override
  State<UpdateChildProfile> createState() => _UpdateChildProfileState();
}

class _UpdateChildProfileState extends State<UpdateChildProfile> {
  late UpdatechildprofileCubit _cubit;
  DataModel? _childData;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<UpdatechildprofileCubit>();
    _initializeChildData();
  }

  void _initializeChildData() {
    _childData = _getChildData();
    _fillCubitData(_childData);
  }

  DataModel? _getChildData() {
    if (loginData?.childrens != null && loginData!.childrens!.isNotEmpty) {
      try {
        return loginData!.childrens!.firstWhere(
          (element) => element.id == widget.userId,
        );
      } catch (e) {
        log('Child not found with id: ${widget.userId}');
        return loginData;
      }
    }
    return loginData;
  }

  void _fillCubitData(DataModel? data) {
    if (data == null) return;

    _cubit.fillData(
      firstName: data.firstName ?? "",
      lastName: data.lastName ?? "",
      gender: data.gender ?? "",
      age: data.age?.toString() ?? "0",
      whatsApp: data.whatsApp ?? "",
      phone: data.phone ?? "",
      userName: data.userName ?? "",
      email: data.email ?? "",
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context, lang),
      body: _buildBody(context, lang),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, dynamic lang) {
    return CustomAppBar(
      context,
      onLeadinTap: () => back(context),
      mainTitle: lang.accountData,
      leadingText: lang.settings,
      isCenterTitle: true,
      leadingIcon: Icons.arrow_back_ios,
    );
  }

  Widget _buildBody(BuildContext context, dynamic lang) {
    return Column(
      children: [
        Expanded(
          child: Form(
            key: _cubit.formKey,
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                24.ph,
                _buildProfileImage(),
                18.ph,
                _buildUserName(),
                32.ph,
                ..._buildFormFields(lang),
              ],
            ),
          ),
        ),
        40.ph,
        _buildSubmitButton(lang),
        32.ph,
      ],
    );
  }

  Widget _buildProfileImage() {
    return Center(
      child: BlocBuilder<UpdatechildprofileCubit, UpdatechildprofileState>(
        bloc: _cubit,
        builder: (context, state) {
          if (_cubit.profileImage != null) {
            return _buildLocalProfileImage();
          }
          return ProfileImageWidget(
            image: _childData?.image ?? "",
            onEditTap: _cubit.pickProfileImageFroGallery,
          );
        },
      ),
    );
  }

  Widget _buildLocalProfileImage() {
    return GestureDetector(
      onTap: _cubit.pickProfileImageFroGallery,
      child: Container(
        width: 100.w,
        height: 100.h,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade300, width: 2.w),
        ),
        child: Image.file(_cubit.profileImage!, fit: BoxFit.cover),
      ),
    );
  }

  Widget _buildUserName() {
    final fullName =
        "${_childData?.firstName ?? ''} ${_childData?.lastName ?? ''}".trim();
    return UserNameText(name: fullName.isEmpty ? "User" : fullName);
  }

  List<Widget> _buildFormFields(dynamic lang) {
    return [
      _buildFormField(
        controller: _cubit.firstNameController,
        title: lang.firstName,
        hint: lang.firstNameHint,
      ),
      16.ph,
      _buildFormField(
        controller: _cubit.lastNameController,
        title: lang.lastName,
        hint: lang.lastNameHint,
      ),
      16.ph,
      _buildFormField(
        controller: _cubit.phoneController,
        title: lang.phoneNumber,
        hint: lang.phoneHint,
      ),
      16.ph,
      _buildFormField(
        controller: _cubit.whatsAppController,
        title: lang.whatsappNumber,
        hint: lang.whatsappHint,
      ),
      16.ph,
      _buildFormField(
        controller: _cubit.ageController,
        title: lang.age,
        hint: "",
      ),
      16.ph,
      _buildFormField(
        controller: _cubit.emailController,
        title: lang.email,
        hint: lang.emailHint,
      ),
      16.ph,
      _buildFormField(
        controller: _cubit.userNameController,
        title: lang.username,
        hint: lang.usernameHint,
      ),
      16.ph,
      _buildGenderDropdown(lang),
    ];
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String title,
    required String hint,
  }) {
    return TitledFormFieldItem(
      controller: controller,
      validator: customValidation,
      formfieldHintText: hint,
      titleText: title,
      iconWidget: 0.ph,
    );
  }

  Widget _buildGenderDropdown(dynamic lang) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          lang.gender,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.onSecondary,
          ),
        ),
        8.ph,
        CustomizedDropdownWidget<GenderEnum>(
          initialValue: _cubit.gender,
          onChanged: (val) {
            if (val != null) {
              _cubit.onGenderChange(val);
              log("Selected gender: $val");
            }
          },
          hintText: lang.chooseGender,
          items: GenderEnum.values
              .map(
                (e) => DropdownMenuItem<GenderEnum>(
                  value: e,
                  child: Text(
                    e.title,
                    style: MainTextStyle.boldTextStyle(fontSize: 14),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(dynamic lang) {
    return BlocBuilder<UpdatechildprofileCubit, UpdatechildprofileState>(
      bloc: _cubit,
      builder: (context, state) {
        final isLoading = _cubit.updateProfileLoader;

        return CustomElevatedButton(
          text: lang.edit,
          onPressed: isLoading ? null : _onSubmit,
          color: MainColors.primary,
          radius: 16.r,
          height: 48.h,
          width: 343.w,
          child: isLoading ? const CircularProgressIndicator.adaptive() : null,
        );
      },
    );
  }

  void _onSubmit() {
    if (_cubit.formKey.currentState?.validate() ?? false) {
      log("Updating profile for user id: ${widget.userId}");
      _cubit.updateProfile(
        userId: widget.userId,
        context: context,
        fromSettings: widget.fromSettings,
      );
    }
  }
}

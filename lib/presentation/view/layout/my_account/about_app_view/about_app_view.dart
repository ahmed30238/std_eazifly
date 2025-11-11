import 'dart:developer';
import 'package:eazifly_student/core/extensions/num_extentions.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../../../core/component/custom_appbar.dart';
import '../../../../../core/helper_methods/helper_methods.dart';
import '../../../../../core/theme/text_styles.dart/styles.dart';
import '../../home_page/home_page.dart';

class AboutAppView extends StatefulWidget {
  const AboutAppView({super.key});

  @override
  State<AboutAppView> createState() => _AboutAppViewState();
}

class _AboutAppViewState extends State<AboutAppView> {
  PackageInfo? packageInfo;
  bool isDeveloper = false;

  @override
  void initState() {
    log("email ${loginData?.email}");
    super.initState();
    _loadAppInfo();
    _checkIfDeveloper();
  }

  Future<void> _loadAppInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      packageInfo = info;
    });
  }

  Future<void> _checkIfDeveloper() async {
    final email = loginData?.email ?? "";

    if (email == 'shetamira@gmail.com') {
      log(email);
      setState(() {
        isDeveloper = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        context,
        isCenterTitle: true,
        onLeadinTap: () => back(context),
        mainTitle: "عن التطبيق",
        leadingText: "عودة",
      ),
      body: packageInfo == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow("📱 اسم التطبيق:", packageInfo!.appName),
                  10.ph,
                  _infoRow("🏷️ رقم الإصدار:", packageInfo!.version),
                  10.ph,
                  _infoRow("⚙️ رقم البناء:", packageInfo!.buildNumber),

                  if (isDeveloper) ...[
                    const Divider(height: 30),
                    _infoRow("📦 اسم الحزمة:", packageInfo!.packageName),
                    10.ph,
                    _infoRow(
                      "الإصدار الكامل:",
                      '${packageInfo!.version}+${packageInfo!.buildNumber}',
                    ),
                    10.ph,
                    _infoRow(
                      "📂 مسار التطبيق:",
                      packageInfo!.installerStore ?? "N/A",
                    ),
                    10.ph,
                    _infoRow(
                      "🧩 Build Signature:",
                      packageInfo!.buildSignature.isEmpty
                          ? "غير متوفر"
                          : packageInfo!.buildSignature,
                    ),
                  ],
                  20.ph,
                  Center(
                    child: Text(
                      isDeveloper ? '👨‍💻 وضع المطوّر مفعّل' : '👤',
                      style: TextStyle(
                        color: isDeveloper ? Colors.red : Colors.grey,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(title, style: MainTextStyle.boldTextStyle(fontSize: 14)),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
      ],
    );
  }
}

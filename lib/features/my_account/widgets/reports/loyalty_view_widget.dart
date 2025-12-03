import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:sixam_mart_delivery/features/my_account/controllers/my_account_controller.dart';
import 'package:sixam_mart_delivery/features/my_account/widgets/reports/earning_report_card.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/util/styles.dart';
class LoyaltyViewWidget extends StatelessWidget {
  final MyAccountController myAccountController;
  const LoyaltyViewWidget({super.key, required this.myAccountController});

  @override
  Widget build(BuildContext context) {
    return myAccountController.loyalityPoints != null ? myAccountController.loyalityPoints!.isNotEmpty ? ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: myAccountController.loyalityPoints!.length,
      itemBuilder: (context, index) {
        return EarningReportCard(
          index: index,
          myAccountController: myAccountController,
          earning: null,
          refrealEarnings: null,
          loyalityPoints: myAccountController.loyalityPoints![index],
          createdAt: myAccountController.loyalityPoints![index].createdAt!,
          showDivider: index != myAccountController.loyalityPoints!.length - 1,
        );
      },
    ) : Center(
      child: Padding(
        padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
        child: Text(
          'no_earning_found'.tr,
          style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
        ),
      ),
    ) : Center(child: CircularProgressIndicator());
  }
}

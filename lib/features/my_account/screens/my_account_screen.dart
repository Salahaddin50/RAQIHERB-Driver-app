import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_asset_image_widget.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_bottom_sheet_widget.dart';
import 'package:sixam_mart_delivery/features/my_account/widgets/empty_state_bottom_sheet.dart';
import 'package:sixam_mart_delivery/features/my_account/widgets/withdrawal_bottomsheet.dart';
import 'package:sixam_mart_delivery/features/profile/controllers/profile_controller.dart';
import 'package:sixam_mart_delivery/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart_delivery/features/my_account/controllers/my_account_controller.dart';
import 'package:sixam_mart_delivery/helper/price_converter_helper.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/util/images.dart';
import 'package:sixam_mart_delivery/util/styles.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_app_bar_widget.dart';
import 'package:sixam_mart_delivery/features/my_account/widgets/payment_method_bottom_sheet_widget.dart';
import 'package:sixam_mart_delivery/features/my_account/widgets/wallet_attention_alert_widget.dart';

class MyAccountScreen extends StatefulWidget {
  const MyAccountScreen({super.key});

  @override
  State<MyAccountScreen> createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends State<MyAccountScreen> {

  @override
  void initState() {
    Get.find<ProfileController>().getProfile();
    Get.find<MyAccountController>().getWithdrawRequestList();
    Get.find<MyAccountController>().getWalletPaymentList();
    Get.find<MyAccountController>().getWalletProvidedEarningList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(title: 'my_account'.tr),

      body: GetBuilder<MyAccountController>(builder: (myAccountController) {
        return GetBuilder<ProfileController>(builder: (profileController) {

          bool isPayable = profileController.profileModel != null && profileController.profileModel!.showPayNowButton == true;

          return (profileController.profileModel != null && myAccountController.transactions != null) ? RefreshIndicator(
            onRefresh: () async {
              profileController.getProfile();
              Get.find<MyAccountController>().getWalletPaymentList();
              Get.find<MyAccountController>().getWalletProvidedEarningList();
            },
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              child: Column(children: [

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(children: [

                      Container(
                        width: context.width,
                        padding: EdgeInsets.all(Dimensions.paddingSizeSmall),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          color: Theme.of(context).disabledColor.withValues(alpha: 0.1),
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                          Text(isPayable ? 'pay_able_balance'.tr : 'withdrawable_balance'.tr, style: robotoSemiBold),
                          const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                          Text('you_can_send_withdraw_request_to_admin'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor)),
                          const SizedBox(height: Dimensions.paddingSizeSmall),

                          Container(
                            padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              color: Theme.of(context).cardColor,
                            ),
                            child: Row(children: [

                              CustomAssetImageWidget(
                                image: Images.balanceIcon, width: 40, height: 40,
                              ),
                              const SizedBox(width: Dimensions.paddingSizeSmall),

                              Expanded(
                                child: Text(
                                  PriceConverterHelper.convertPrice(isPayable ? profileController.profileModel!.payableBalance : profileController.profileModel!.withDrawableBalance),
                                  style: robotoSemiBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge),
                                  textDirection: TextDirection.ltr,
                                ),
                              ),
                              const SizedBox(width: Dimensions.paddingSizeSmall),

                              isPayable ? InkWell(
                                onTap: () {
                                  if(Get.find<SplashController>().configModel!.activePaymentMethodList!.isEmpty || !Get.find<SplashController>().configModel!.digitalPayment!){
                                    showCustomBottomSheet(child: EmptyStateBottomSheet(noPaymentMethod: Get.find<SplashController>().configModel!.activePaymentMethodList!.isEmpty || !Get.find<SplashController>().configModel!.digitalPayment!));
                                  }else if(Get.find<SplashController>().configModel!.minAmountToPayDm! > profileController.profileModel!.payableBalance!){
                                    showCustomBottomSheet(child: const EmptyStateBottomSheet());
                                  }else{
                                    showCustomBottomSheet(child: const PaymentMethodBottomSheetWidget());
                                  }
                                },
                                child: Container(
                                  width: 100,
                                  padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.paddingSizeDefault),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(Dimensions.radiusMedium),
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  child: Text('pay_now'.tr, textAlign: TextAlign.center, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).cardColor)),
                                ),
                              ) : InkWell(
                                onTap: () {
                                  showCustomBottomSheet(child: WithdrawBottomSheet(withdrawAmount: profileController.profileModel?.withDrawableBalance ?? 0));
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.paddingSizeSmall),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(Dimensions.radiusMedium),
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  child: Icon(Icons.arrow_forward_ios_rounded, color: Theme.of(context).cardColor, size: 20)
                                ),
                              ),

                            ]),
                          ),

                        ]),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(top: Dimensions.paddingSizeLarge),
                        child: Row(children: [

                          Expanded(
                            child: InkWell(
                              onTap: () {
                                if(myAccountController.selectedIndex != 0) {
                                  myAccountController.setIndex(0);
                                }
                              },
                              hoverColor: Colors.transparent,
                              child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [

                                Text('withdraw_history'.tr, style: robotoMedium.copyWith(
                                  color: myAccountController.selectedIndex == 0 ? Theme.of(context).textTheme.bodyLarge?.color : Theme.of(context).disabledColor,
                                  fontWeight: myAccountController.selectedIndex == 0 ? FontWeight.w600 : FontWeight.normal,
                                )),
                                const SizedBox(height: 3),

                                Container(
                                  height: 3, width: 110,
                                  margin: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                    color: myAccountController.selectedIndex == 0 ? Theme.of(context).primaryColor : null,
                                  ),
                                ),

                              ]),
                            ),
                          ),
                          const SizedBox(width: Dimensions.paddingSizeLarge),

                          Expanded(
                            child: InkWell(
                              onTap: () {
                                if(myAccountController.selectedIndex != 1) {
                                  myAccountController.setIndex(1);
                                }
                              },
                              child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [

                                Text('payment_history'.tr, style: robotoMedium.copyWith(
                                  color: myAccountController.selectedIndex == 1 ? Theme.of(context).textTheme.bodyLarge?.color : Theme.of(context).disabledColor,
                                  fontWeight: myAccountController.selectedIndex == 1 ? FontWeight.w600 : FontWeight.normal,
                                )),
                                const SizedBox(height: 3),

                                Container(
                                  height: 3, width: 150,
                                  margin: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                    color: myAccountController.selectedIndex == 1 ? Theme.of(context).primaryColor : null,
                                  ),
                                ),

                              ]),
                            ),
                          ),

                          Expanded(
                            child: InkWell(
                              onTap: () {
                                if(myAccountController.selectedIndex != 2) {
                                  myAccountController.setIndex(2);
                                }
                              },
                              child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [

                                Text('wallet_earning'.tr, style: robotoMedium.copyWith(
                                  color: myAccountController.selectedIndex == 2 ? Theme.of(context).textTheme.bodyLarge?.color : Theme.of(context).disabledColor,
                                  fontWeight: myAccountController.selectedIndex == 2 ? FontWeight.w600 : FontWeight.normal,
                                )),
                                const SizedBox(height: 3),

                                Container(
                                  height: 3, width: 150,
                                  margin: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                    color: myAccountController.selectedIndex == 2 ? Theme.of(context).primaryColor : null,
                                  ),
                                ),

                              ]),
                            ),
                          ),

                        ]),
                      ),

                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                            child: Row( spacing: 10, children: [

                              AmountCardWidget(
                                title: 'pending_withdraw'.tr,
                                amount: profileController.profileModel?.pendingWithdraw ?? 0,
                                image: Images.pendingWithdrawIcon,
                                borderColor: Theme.of(context).primaryColor,
                              ),

                              AmountCardWidget(
                                title: 'total_withdrawn'.tr,
                                amount: profileController.profileModel?.totalWithdrawn ?? 0,
                                image: Images.alreadyWithdrawIcon,
                                borderColor: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                              ),

                              AmountCardWidget(
                                title: 'cash_in_hand'.tr,
                                amount: profileController.profileModel?.cashInHands ?? 0,
                                image: Images.pendingWithdrawIcon,
                                borderColor: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                              ),

                            ]),
                          ),
                        ),
                        SizedBox(height: Dimensions.paddingSizeDefault),

                        Align(alignment: Alignment.centerLeft, child: Text(
                            myAccountController.selectedIndex == 0 ? 'withdraw_request'.tr : 'transaction_history'.tr, style: robotoSemiBold)),

                      if(myAccountController.selectedIndex == 0)
                        myAccountController.withdrawRequestList != null ? myAccountController.withdrawRequestList!.isNotEmpty ? ListView.builder(
                          itemCount: myAccountController.withdrawRequestList!.length > 25 ? 25 : myAccountController.withdrawRequestList!.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Column(children: [

                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                                child: Row(children: [
                                  Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                      Text(PriceConverterHelper.convertPrice(myAccountController.withdrawRequestList![index].amount), style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault), textDirection: TextDirection.ltr,),
                                      const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                      Text('${'withdraw_via'.tr} ${myAccountController.withdrawRequestList![index].bankName?.replaceAll('_', ' ').capitalize??''}', style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).hintColor,
                                      )),
                                    ]),
                                  ),
                                  Text(myAccountController.withdrawRequestList![index].requestedAt.toString(),
                                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor),
                                  ),
                                ]),
                              ),

                              const Divider(height: 1),
                            ]);
                          },
                        ) : Center(child: Padding(padding: const EdgeInsets.only(top: 250), child: Text('no_transaction_found'.tr)))
                            : const Center(child: Padding(padding: EdgeInsets.only(top: 250), child: CircularProgressIndicator())),

                      if(myAccountController.selectedIndex == 1)
                        myAccountController.transactions != null ? myAccountController.transactions!.isNotEmpty ? ListView.builder(
                          itemCount: myAccountController.transactions!.length > 25 ? 25 : myAccountController.transactions!.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Column(children: [

                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                                child: Row(children: [
                                  Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                      Text(PriceConverterHelper.convertPrice(myAccountController.transactions![index].amount), style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault), textDirection: TextDirection.ltr,),
                                      const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                      Text('${'paid_via'.tr} ${myAccountController.transactions![index].method?.replaceAll('_', ' ').capitalize??''}', style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).hintColor,
                                      )),
                                    ]),
                                  ),
                                  Text(myAccountController.transactions![index].paymentTime.toString(),
                                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor),
                                  ),
                                ]),
                              ),

                              const Divider(height: 1),
                            ]);
                          },
                        ) : Center(child: Padding(padding: const EdgeInsets.only(top: 250), child: Text('no_transaction_found'.tr)))
                            : const Center(child: Padding(padding: EdgeInsets.only(top: 250), child: CircularProgressIndicator())),

                      if(myAccountController.selectedIndex == 2)
                        myAccountController.walletProvidedTransactions != null ? myAccountController.walletProvidedTransactions!.isNotEmpty ? ListView.builder(
                          itemCount: myAccountController.walletProvidedTransactions!.length > 25 ? 25 : myAccountController.walletProvidedTransactions!.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Column(children: [

                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge),
                                child: Row(children: [
                                  Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                      Text(PriceConverterHelper.convertPrice(myAccountController.walletProvidedTransactions![index].amount), style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault), textDirection: TextDirection.ltr,),
                                      const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                      Text('${'wallet'.tr} ${myAccountController.walletProvidedTransactions![index].method?.replaceAll('_', ' ').capitalize??''}', style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor,
                                      )),
                                    ]),
                                  ),
                                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                    Text(myAccountController.walletProvidedTransactions![index].paymentTime.toString(),
                                      style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor),
                                    ),
                                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                    Text(myAccountController.walletProvidedTransactions![index].status!.tr, style: robotoRegular.copyWith(
                                      fontSize: Dimensions.fontSizeSmall,
                                      color: myAccountController.walletProvidedTransactions![index].status == 'approved' ? Theme.of(context).primaryColor : myAccountController.walletProvidedTransactions![index].status == 'denied'
                                          ? Theme.of(context).colorScheme.error : Colors.blue,
                                    )),
                                  ]),
                                ]),
                              ),

                              const Divider(height: 1),
                            ]);
                          },
                        ) : Center(child: Padding(padding: const EdgeInsets.only(top: 250), child: Text('no_transaction_found'.tr)))
                            : const Center(child: Padding(padding: EdgeInsets.only(top: 250), child: CircularProgressIndicator())),

                      /*//Todo: Pervious UI
                      SizedBox(height: 50,),
                      Container(
                        width: context.width, height: 129,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          color: const Color(0xff334257),
                          image: const DecorationImage(
                            image: AssetImage(Images.cashInHandBg),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                                Row(
                                  children: [
                                    Image.asset(Images.walletIcon, width: 40, height: 40),
                                    const SizedBox(width: Dimensions.paddingSizeSmall),
                                    Text('payable_amount'.tr, style: robotoMedium.copyWith(color: Theme.of(context).cardColor)),
                                  ],
                                ),
                                const SizedBox(height: Dimensions.paddingSizeDefault),

                                Text(PriceConverterHelper.convertPrice(profileController.profileModel!.payableBalance), style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge, color: Theme.of(context).cardColor)),
                              ]),
                            ),

                            Column(mainAxisAlignment: MainAxisAlignment.center, children: [

                              profileController.profileModel!.adjustable! ? InkWell(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return GetBuilder<MyAccountController>(builder: (myAccountController) {
                                        return AlertDialog(
                                          title: Center(child: Text('cash_adjustment'.tr)),
                                          content: Text('cash_adjustment_description'.tr, textAlign: TextAlign.center),
                                          actions: [

                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Row(children: [

                                                Expanded(
                                                  child: SizedBox(
                                                    height: 45,
                                                    child: CustomButtonWidget(
                                                      onPressed: () => Get.back(),
                                                      backgroundColor: Theme.of(context).disabledColor.withValues(alpha: 0.5),
                                                      buttonText: 'cancel'.tr,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: Dimensions.paddingSizeExtraLarge),

                                                Expanded(
                                                  child: InkWell(
                                                    onTap: () {
                                                      myAccountController.makeWalletAdjustment();
                                                    },
                                                    child: Container(
                                                      height: 45,
                                                      alignment: Alignment.center,
                                                      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                                        color: Theme.of(context).primaryColor,
                                                      ),
                                                      child: !myAccountController.isLoading ? Text('ok'.tr, style: robotoBold.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeLarge),)
                                                        : const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white)),
                                                    ),
                                                  ),
                                                ),

                                              ]),
                                            ),

                                          ],
                                        );
                                      });
                                    }
                                  );
                                },
                                child: Container(
                                  width: 115,
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  child: Text('adjust_payments'.tr, textAlign: TextAlign.center, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).cardColor)),
                                ),
                              ) : const SizedBox(),
                              SizedBox(height: profileController.profileModel!.adjustable! ? Dimensions.paddingSizeLarge : 0),

                              InkWell(
                                onTap: () {
                                  if(profileController.profileModel!.showPayNowButton!) {
                                    showCustomBottomSheet(child: const PaymentMethodBottomSheetWidget());
                                  } else {
                                    if(Get.find<SplashController>().configModel!.activePaymentMethodList!.isEmpty || !Get.find<SplashController>().configModel!.digitalPayment!){
                                      showCustomBottomSheet(child: EmptyStateBottomSheet(noPaymentMethod: Get.find<SplashController>().configModel!.activePaymentMethodList!.isEmpty || !Get.find<SplashController>().configModel!.digitalPayment!));
                                    }else if(Get.find<SplashController>().configModel!.minAmountToPayDm! > profileController.profileModel!.payableBalance!){
                                      showCustomBottomSheet(child: const EmptyStateBottomSheet());
                                    }
                                  }
                                },
                                child: Container(
                                  width: profileController.profileModel!.adjustable! ? 115 : null,
                                  padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.paddingSizeDefault),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                    color: profileController.profileModel!.showPayNowButton! ? Theme.of(context).primaryColor : Theme.of(context).disabledColor.withValues(alpha: 0.8),
                                  ),
                                  child: Text('pay_now'.tr, textAlign: TextAlign.center, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).cardColor)),
                                ),
                              ),

                            ]),
                          ]),
                        ),

                      ),
                      const SizedBox(height: Dimensions.paddingSizeDefault),

                      Row(children: [

                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              color: Theme.of(context).cardColor,
                              boxShadow: Get.isDarkMode ? null : [BoxShadow(color: Colors.grey[200]!, spreadRadius: 0.5, blurRadius: 5)],
                            ),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [

                              Text(
                                PriceConverterHelper.convertPrice(profileController.profileModel!.cashInHands),
                                style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor),
                              ),
                              const SizedBox(height: Dimensions.paddingSizeSmall),

                              Text('cash_in_hand'.tr, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                            ]),
                          ),
                        ),
                        const SizedBox(width: Dimensions.paddingSizeDefault),

                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              color: Theme.of(context).cardColor,
                              boxShadow: Get.isDarkMode ? null : [BoxShadow(color: Colors.grey[200]!, spreadRadius: 0.5, blurRadius: 5)],
                            ),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [

                              Text(
                                PriceConverterHelper.convertPrice(profileController.profileModel!.totalWithdrawn),
                                style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor),
                              ),
                              const SizedBox(height: Dimensions.paddingSizeSmall),

                              Text('total_withdrawn'.tr, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                            ]),
                          ),
                        ),

                      ]),

                      Padding(
                        padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraLarge),
                        child: Row(children: [

                          InkWell(
                            onTap: () {
                              if(myAccountController.selectedIndex != 0) {
                                myAccountController.setIndex(0);
                              }
                            },
                            hoverColor: Colors.transparent,
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                              Text('payment_history'.tr, style: robotoMedium.copyWith(
                                color: myAccountController.selectedIndex == 0 ? Colors.blue : Theme.of(context).disabledColor,
                              )),
                              const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                              Container(
                                height: 3, width: 110,
                                margin: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                  color: myAccountController.selectedIndex == 0 ? Colors.blue : null,
                                ),
                              ),

                            ]),
                          ),
                          const SizedBox(width: Dimensions.paddingSizeSmall),

                          InkWell(
                            onTap: () {
                              if(myAccountController.selectedIndex != 1) {
                                myAccountController.setIndex(1);
                              }
                            },
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                              Text('wallet_provided_earning'.tr, style: robotoMedium.copyWith(
                                color: myAccountController.selectedIndex == 1 ? Colors.blue : Theme.of(context).disabledColor,
                              )),
                              const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                              Container(
                                height: 3, width: 150,
                                margin: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                  color: myAccountController.selectedIndex == 1 ? Colors.blue : null,
                                ),
                              ),

                            ]),
                          ),
                        ]),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeSmall),

                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                        Text("transaction_history".tr, style: robotoMedium),

                        (myAccountController.selectedIndex == 0 && myAccountController.transactions!.isEmpty) ||
                        (myAccountController.selectedIndex == 1 && myAccountController.walletProvidedTransactions!.isEmpty) ? const SizedBox() : InkWell(
                          onTap: () {
                            if(myAccountController.selectedIndex == 0) {
                              Get.toNamed(RouteHelper.getTransactionHistoryRoute());
                            }
                            if(myAccountController.selectedIndex == 1) {
                              Get.toNamed(RouteHelper.getWalletProvidedEarningRoute());
                            }

                          },
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 10, 0, 10),
                            child: Text('view_all'.tr, style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).primaryColor,
                            )),
                          ),
                        ),

                      ]),
                      const SizedBox(height: Dimensions.paddingSizeSmall),

                      if(myAccountController.selectedIndex == 0)
                        myAccountController.transactions != null ? myAccountController.transactions!.isNotEmpty ? ListView.builder(
                          itemCount: myAccountController.transactions!.length > 25 ? 25 : myAccountController.transactions!.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                          return Column(children: [

                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge),
                              child: Row(children: [
                                Expanded(
                                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                    Text(PriceConverterHelper.convertPrice(myAccountController.transactions![index].amount), style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault), textDirection: TextDirection.ltr,),
                                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                    Text('${'paid_via'.tr} ${myAccountController.transactions![index].method?.replaceAll('_', ' ').capitalize??''}', style: robotoRegular.copyWith(
                                      fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor,
                                    )),
                                  ]),
                                ),
                                Text(myAccountController.transactions![index].paymentTime.toString(),
                                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor),
                                ),
                              ]),
                            ),

                            const Divider(height: 1),
                          ]);
                        },
                      ) : Center(child: Padding(padding: const EdgeInsets.only(top: 250), child: Text('no_transaction_found'.tr)))
                          : const Center(child: Padding(padding: EdgeInsets.only(top: 250), child: CircularProgressIndicator())),

                      if(myAccountController.selectedIndex == 1)
                        myAccountController.walletProvidedTransactions != null ? myAccountController.walletProvidedTransactions!.isNotEmpty ? ListView.builder(
                          itemCount: myAccountController.walletProvidedTransactions!.length > 25 ? 25 : myAccountController.walletProvidedTransactions!.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Column(children: [

                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge),
                                child: Row(children: [
                                  Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                      Text(PriceConverterHelper.convertPrice(myAccountController.walletProvidedTransactions![index].amount), style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault), textDirection: TextDirection.ltr,),
                                      const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                      Text('${'wallet'.tr} ${myAccountController.walletProvidedTransactions![index].method?.replaceAll('_', ' ').capitalize??''}', style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor,
                                      )),
                                    ]),
                                  ),
                                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                    Text(myAccountController.walletProvidedTransactions![index].paymentTime.toString(),
                                      style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor),
                                    ),
                                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                    Text(myAccountController.walletProvidedTransactions![index].status!.tr, style: robotoRegular.copyWith(
                                      fontSize: Dimensions.fontSizeSmall,
                                      color: myAccountController.walletProvidedTransactions![index].status == 'approved' ? Theme.of(context).primaryColor : myAccountController.walletProvidedTransactions![index].status == 'denied'
                                          ? Theme.of(context).colorScheme.error : Colors.blue,
                                    )),
                                  ]),
                                ]),
                              ),

                              const Divider(height: 1),
                            ]);
                          },
                        ) : Center(child: Padding(padding: const EdgeInsets.only(top: 250), child: Text('no_transaction_found'.tr)))
                            : const Center(child: Padding(padding: EdgeInsets.only(top: 250), child: CircularProgressIndicator())),*/

                    ]),

                  ),
                ),

                (profileController.profileModel!.overFlowWarning! || profileController.profileModel!.overFlowBlockWarning!)
                  ? WalletAttentionAlertWidget(isOverFlowBlockWarning: profileController.profileModel!.overFlowBlockWarning!) : const SizedBox(),

              ]),
            ),
          ) : const Center(child: CircularProgressIndicator());
        });
      }),
    );
  }
}

class AmountCardWidget extends StatelessWidget {
  final String title;
  final double amount;
  final String image;
  final Color borderColor;
  const AmountCardWidget({super.key,  required this.title, required this.amount, required this.image, required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        color: Theme.of(context).cardColor,
        border: Border.all(color: borderColor),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

        CustomAssetImageWidget(
          image: image,
          height: 25, width: 25,
        ),
        const SizedBox(height: Dimensions.paddingSizeDefault),

        Text(
          PriceConverterHelper.convertPrice(amount),
          style: robotoSemiBold,
        ),
        //const SizedBox(height: Dimensions.paddingSizeExtraSmall),

        Text(title.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),

      ]),
    );
  }
}
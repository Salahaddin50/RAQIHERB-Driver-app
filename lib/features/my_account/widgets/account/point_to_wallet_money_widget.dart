import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_button_widget.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_snackbar_widget.dart';
import 'package:sixam_mart_delivery/features/my_account/controllers/my_account_controller.dart';
import 'package:sixam_mart_delivery/features/profile/controllers/profile_controller.dart';
import 'package:sixam_mart_delivery/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart_delivery/helper/price_converter_helper.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/util/images.dart';
import 'package:sixam_mart_delivery/util/styles.dart';

class PointToWalletMoneyWidget extends StatefulWidget {
  const PointToWalletMoneyWidget({super.key});

  @override
  State<PointToWalletMoneyWidget> createState() => _PointToWalletMoneyWidgetState();
}

class _PointToWalletMoneyWidgetState extends State<PointToWalletMoneyWidget> {
  int selectedIndex = -1;
  final List<int> _suggestedAmount = [100,200,300,400,500];
  TextEditingController amountController = TextEditingController();

  @override
  void initState() {
    amountController.text = Get.find<ProfileController>().profileModel?.loyaltyPoint.toString() ?? '0';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      surfaceTintColor: Theme.of(context).cardColor,
      insetPadding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault)),
      child: GetBuilder<MyAccountController>(builder: (myAccountController){
        return Container(
          padding:  const EdgeInsets.all(Dimensions.paddingSizeDefault),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: InkWell(onTap: ()=> Get.back(), child: Container(
                  decoration: BoxDecoration(color: Theme.of(context).hintColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  child: Image.asset(
                    Images.crossIcon,
                    height: Dimensions.paddingSizeSmall,
                    width: Dimensions.paddingSizeSmall,
                    color: Theme.of(context).textTheme.bodyMedium!.color,
                  ),
                )),
              ),

              Padding(
                padding:const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                child: Text('convert_point_to_wallet_money'.tr,
                  style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraLarge),
                ),
              ),

              Padding(padding:const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                child: Text('${'conversion_rate_is'.tr}: '
                    '${Get.find<SplashController>().configModel?.dmLoyalityPointData?.dmLoyalityPointConversionRate??'0'}pt = '
                    '${Get.find<SplashController>().configModel?.currencySymbol}1',
                  style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall,
                    color: Theme.of(context).hintColor,
                  ),
                ),
              ),

              IntrinsicWidth(child: TextFormField(
                textAlign: TextAlign.center,
                controller: amountController,
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
                decoration: InputDecoration(
                  prefixStyle: TextStyle(color: Theme.of(context).primaryColor),
                  hintText: 'enter_point'.tr,
                  hintStyle: robotoRegular.copyWith(
                    color: Theme.of(context).hintColor.withValues(alpha: .5),
                  ),
                  enabledBorder: UnderlineInputBorder(
                      borderSide:  BorderSide(width: 0.5,
                          color: Theme.of(context).hintColor.withValues(alpha: 0.0))),
                  focusedBorder: UnderlineInputBorder(
                    borderSide:  BorderSide(width: 0.5,
                        color: Theme.of(context).hintColor.withValues(alpha: 0.0)),
                  ),
                ),
                style: robotoBold.copyWith(
                  color:(Get.find<ProfileController>().profileModel?.loyaltyPoint ?? 0) >=
                      _convertDouble(amountController.text) ?
                  Theme.of(context).primaryColor :
                  Theme.of(context).colorScheme.error,
                ),
                onChanged: (String value) {
                  selectedIndex = -1;
                  setState(() {});
                },

              )),

              Divider(color: Theme.of(context).primaryColor.withValues(alpha: .25)),

              Text('${'convertible_amount'.tr}: '
                  '${PriceConverterHelper.convertPrice(
                  _convertDouble(amountController.text) / Get.find<SplashController>().configModel!.dmLoyalityPointData!.dmLoyalityPointConversionRate!)}',
                style: robotoRegular,
                textAlign: TextAlign.center,
              ),

              Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,
                  bottom: Dimensions.paddingSizeDefault,
                ),
                child: SizedBox(height: 60, child: ListView.builder(itemCount: _suggestedAmount.length,
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemBuilder: (amountContext, index){
                    return GestureDetector(
                      onTap: (){
                        amountController.text = '${_suggestedAmount[index]}';
                        selectedIndex = index;
                        setState(() {});

                      },
                      child: Padding(
                        padding:const EdgeInsets.symmetric(
                          horizontal : Dimensions.paddingSizeExtraSmall,
                          vertical: Dimensions.paddingSizeSmall,
                        ),
                        child: Container(height: Get.height * 0.15,width: Get.width * 0.2,
                          decoration: BoxDecoration(
                            color:index == selectedIndex ? Theme.of(context).primaryColor :
                            Theme.of(context).cardColor, borderRadius: BorderRadius.circular(30),
                            border: Border.all(color:Get.isDarkMode ?
                            Theme.of(context).hintColor.withValues(alpha: .25) :
                            Theme.of(context).primaryColor.withValues(alpha: .35),
                            ),
                          ),
                          child: Center(
                            child: Text('${_suggestedAmount[index]}',
                              style: robotoRegular.copyWith(
                                color: index == selectedIndex ?
                                Colors.white :
                                Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                )),
              ),

              (int.tryParse(amountController.text) ?? 0) < Get.find<SplashController>().configModel!.dmLoyalityPointData!.dmMinLoyalityPointToConvert! ?
              Text('${'conversion_point_must_be_at_least'.tr} ${Get.find<SplashController>().configModel!.dmLoyalityPointData!.dmMinLoyalityPointToConvert}',
                style: robotoRegular.copyWith(color: Colors.red, fontSize: Dimensions.fontSizeSmall),
                textAlign: TextAlign.center,
              ) : (int.tryParse(amountController.text) ?? 0) > (Get.find<ProfileController>().profileModel?.loyaltyPoint ?? 0) ?
              Text('${'you_can_convert_up_to'.tr} ${Get.find<ProfileController>().profileModel?.loyaltyPoint} ${'points'.tr}',
                style: robotoRegular.copyWith(color: Colors.red, fontSize: Dimensions.fontSizeSmall),
                textAlign: TextAlign.center,
              ) : SizedBox(),

              Container(
                padding:const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault,
                  top: Dimensions.paddingSizeExtraLarge,
                ),
                margin: const EdgeInsets.symmetric(horizontal: 50),
                child: CustomButtonWidget(
                  buttonText: 'convert_point'.tr,
                  isLoading: myAccountController.isLoading,
                  backgroundColor: Theme.of(context).primaryColor,
                  disabledColor: Theme.of(context).primaryColor.withValues(alpha: 0.5),
                  disabledFontColor: Colors.white,
                  isBold: false,
                  radius: 10,
                  onPressed: (Get.find<ProfileController>().profileModel?.loyaltyPoint ?? 0) >= _convertDouble(amountController.text) ? (){
                    String point = amountController.text;
                    if((Get.find<ProfileController>().profileModel?.loyaltyPoint ?? 0) >= 0){
                      if(point.isEmpty) {
                        showCustomSnackBar('please_input_point'.tr,);
                      }else if((int.tryParse(point) ?? 0) < Get.find<SplashController>().configModel!.dmLoyalityPointData!.dmMinLoyalityPointToConvert!) {
                        showCustomSnackBar('${'minimum_conversion_point'.tr}: '
                            '${Get.find<SplashController>().configModel!.dmLoyalityPointData!.dmMinLoyalityPointToConvert!}',
                        );
                      }else{
                        myAccountController.convertPoint(point).then((value) {
                          if(value.statusCode == 200){
                            Get.back();
                            showCustomSnackBar('pont_converted_successfully'.tr, isError: false);
                          }
                        });
                      }
                    }
                  } : null,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  double _convertDouble(String text){
    try{
      return double.parse(text);
    }catch (e) {
      return 0;
    }
  }
}

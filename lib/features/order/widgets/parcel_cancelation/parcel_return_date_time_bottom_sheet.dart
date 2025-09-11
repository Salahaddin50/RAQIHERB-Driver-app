import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_button_widget.dart';
import 'package:sixam_mart_delivery/features/order/widgets/parcel_cancelation/time_picker_widget.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/util/styles.dart';

class ParcelReturnDateTimeBottomSheet extends StatelessWidget {
  const ParcelReturnDateTimeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {

    List<String> hour = [];
    for(int i = 1; i <= 12 ; i++){
      hour.add(i.toString());
    }

    List<String> min = [];
    for(int i = 1; i <= 60 ; i++){
      min.add(i.toString());
    }

    return Container(
      width: context.width,
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      decoration: BoxDecoration(
        color: Get.isDarkMode ? Theme.of(context).scaffoldBackgroundColor : Theme.of(context).cardColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(Dimensions.radiusExtraLarge), topRight: Radius.circular(Dimensions.radiusExtraLarge),
        ),
      ),
      child: Stack(children: [
        Padding(
          padding: const EdgeInsets.only(left: Dimensions.paddingSizeSmall, right: Dimensions.paddingSizeSmall),
          child: Column(mainAxisSize: MainAxisSize.min, children: [

            Center(
              child: Container(
                height: 5, width: 40,
                decoration: BoxDecoration(
                  color: Theme.of(context).disabledColor.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                ),
              ),
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            Text(
              'set_return_date_and_estimated_time'.tr,
              style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            Text(
              'please_select_a_suitable_return_date_and_estimated_delivery_time_for_your_parcel'.tr,
              style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            Container(
              width: context.width,
              padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                border: Border.all(color: Theme.of(context).disabledColor.withValues(alpha: 0.3)),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                
                Text('date'.tr, style: robotoMedium),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 7,
                    itemBuilder: (context, index) {
                      return Container(
                        alignment: Alignment.center,
                        margin: EdgeInsets.only(right: index == 6 ? 0 : Dimensions.paddingSizeSmall),
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeExtraSmall),
                        decoration: BoxDecoration(
                          color: Theme.of(context).disabledColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(Dimensions.radiusMedium),
                        ),
                        child: Text('Aug 12', style: robotoRegular),
                      );
                    },
                  ),
                ),
                
              ]),
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            Container(
              width: context.width,
              padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                border: Border.all(color: Theme.of(context).disabledColor.withValues(alpha: 0.3)),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                Text('estimated_delivery_time'.tr, style: robotoMedium),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                Row(children: [

                  TimePickerWidget(
                    times: hour,
                    onChanged: (int index) {

                    },
                    initialPosition: 10,
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                    child: Text(':', style: robotoBold),
                  ),

                  TimePickerWidget(
                    times: min,
                    onChanged: (int index) {

                    },
                    initialPosition: 10,
                  ),
                  const SizedBox(width: Dimensions.paddingSizeDefault),

                  Expanded(
                    child: Container(
                      height: 70,
                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeExtraSmall),
                      decoration: BoxDecoration(
                        color: Theme.of(context).disabledColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(Dimensions.radiusMedium),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(
                            child: Container(
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                //color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                              ),
                              child: Text('AM', style: robotoRegular),
                            ),
                          ),
                          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                          Expanded(
                            child: Container(
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                              ),
                              child: Text('PM', style: robotoSemiBold.copyWith(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),


                ]),

              ]),
            ),
            const SizedBox(height: 40),

            Row(children: [
              Expanded(
                child: CustomButtonWidget(
                  buttonText: 'cancel'.tr,
                  backgroundColor: Theme.of(context).disabledColor.withValues(alpha: 0.3),
                  fontColor: Theme.of(context).textTheme.bodyLarge!.color,
                  onPressed: () {
                    Get.back();
                  },
                ),
              ),
              const SizedBox(width: Dimensions.paddingSizeSmall),

              Expanded(
                child: CustomButtonWidget(
                  buttonText: 'okay'.tr,
                  onPressed: () {

                  },
                ),
              ),
            ]),

          ]),
        ),

        Positioned(
          top: 0, right: 0,
          child: InkWell(
            onTap: () => Get.back(),
            child: Icon(Icons.clear, color: Theme.of(context).disabledColor, size: 20),
          ),
        ),
      ]),
    );
  }
}

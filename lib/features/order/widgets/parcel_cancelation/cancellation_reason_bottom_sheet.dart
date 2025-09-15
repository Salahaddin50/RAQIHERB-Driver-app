import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_bottom_sheet_widget.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_button_widget.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_text_field_widget.dart';
import 'package:sixam_mart_delivery/features/order/widgets/parcel_cancelation/custom_check_box_widget.dart';
import 'package:sixam_mart_delivery/features/order/widgets/parcel_cancelation/parcel_return_date_time_bottom_sheet.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/util/styles.dart';

class CancellationReasonBottomSheet extends StatefulWidget {
  const CancellationReasonBottomSheet({super.key});

  @override
  State<CancellationReasonBottomSheet> createState() => _CancellationReasonBottomSheetState();
}

class _CancellationReasonBottomSheetState extends State<CancellationReasonBottomSheet> {

  TextEditingController commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [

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

            Text('please_select_cancellation_reason'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),

            Flexible(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                shrinkWrap: true,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return CustomCheckBoxWidget(
                    title: 'Cancellation reason ${index+1}',
                    value: false,
                    onClick: () {

                    },
                  );
                },
              ),
            ),

            Text(
              'comments'.tr,
              style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge),
            ),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            CustomTextFieldWidget(
              controller: commentController,
              hintText: 'type_here_your_cancel_reason'.tr,
              showLabelText: false,
              maxLines: 2,
              inputType: TextInputType.multiline,
              inputAction: TextInputAction.done,
              capitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            CustomButtonWidget(
              buttonText: 'submit'.tr,
              onPressed: () {
                showCustomBottomSheet(
                  child: ParcelReturnDateTimeBottomSheet(),
                );
              }
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge),
              child: InkWell(
                onTap: () => Get.back(),
                child: Center(
                  child: Text(
                    'continue_delivery'.tr,
                    style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge, decoration: TextDecoration.underline),
                  ),
                ),
              ),
            ),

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

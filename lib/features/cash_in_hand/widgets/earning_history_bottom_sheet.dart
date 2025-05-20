import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/helper/price_converter_helper.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/util/styles.dart';

class EarningHistoryBottomSheet extends StatelessWidget {
  const EarningHistoryBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(Dimensions.radiusLarge)),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [

        Container(
          height: 5, width: 50,
          margin: const EdgeInsets.only(top: Dimensions.paddingSizeSmall, bottom: Dimensions.paddingSizeDefault),
          decoration: BoxDecoration(
            color: Theme.of(context).disabledColor.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          ),
        ),

        Text(
          'earning'.tr,
          style: robotoBold.copyWith(color: const Color(0xff313F38), fontSize: Dimensions.fontSizeExtraLarge)
        ),
        const SizedBox(height: Dimensions.paddingSizeDefault),

        Text(PriceConverterHelper.convertPrice(1000), style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge + 2, color: Theme.of(context).primaryColor)),

        Text('28 April 2021, 01:15 PM', style: robotoRegular.copyWith(color: Theme.of(context).hintColor)),

        Text('${'pay_by'.tr}: Bkash', style: robotoRegular.copyWith(color: Theme.of(context).hintColor)),

        Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
          child: Column(children: [
            Container(
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              decoration: BoxDecoration(
                color: const Color(0xff313F38).withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              ),
              child: Row(children: [

                Expanded(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(text: 'order_id'.tr, style: robotoRegular.copyWith(color: Theme.of(context).textTheme.bodyLarge!.color?.withValues(alpha: 0.5))),
                        TextSpan(text: ': ', style: robotoRegular.copyWith(color: Theme.of(context).textTheme.bodyLarge!.color?.withValues(alpha: 0.5))),
                        TextSpan(text: '125008', style: robotoBold.copyWith(color: Theme.of(context).textTheme.bodyLarge!.color)),
                      ],
                    ),
                  ),
                ),

                Container(
                  width: 1, height: 20,
                  margin: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                  color: Theme.of(context).disabledColor.withValues(alpha: 0.3),
                ),

                Expanded(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(text: 'trx_id'.tr, style: robotoRegular.copyWith(color: Theme.of(context).textTheme.bodyLarge!.color?.withValues(alpha: 0.5))),
                        TextSpan(text: ': ', style: robotoRegular.copyWith(color: Theme.of(context).textTheme.bodyLarge!.color?.withValues(alpha: 0.5))),
                        TextSpan(text: PriceConverterHelper.convertPrice(1000), style: robotoBold.copyWith(color: Theme.of(context).textTheme.bodyLarge!.color)),
                      ],
                    ),
                  ),
                ),

              ]),
            ),
            const SizedBox(height: Dimensions.paddingSizeDefault),

            Container(
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              decoration: BoxDecoration(
                color: const Color(0xff313F38).withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              ),
              child: Column(children: [

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('delivery_fee'.tr, style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeLarge)),

                  Text(PriceConverterHelper.convertPrice(1000), style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeLarge)),
                ]),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('delivery_tips'.tr, style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeLarge)),

                  Text(PriceConverterHelper.convertPrice(1000), style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeLarge)),
                ]),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('admin_incentive'.tr, style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeLarge)),

                  Text(PriceConverterHelper.convertPrice(1000), style: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.fontSizeLarge)),
                ]),

                Container(
                  width: double.infinity, height: 1,
                  margin: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                  color: Theme.of(context).disabledColor.withValues(alpha: 0.3),
                ),

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('total'.tr, style: robotoBold.copyWith(color: const Color(0xff313F38), fontSize: Dimensions.fontSizeLarge)),

                  Text(PriceConverterHelper.convertPrice(1000), style: robotoBold.copyWith(color: const Color(0xff313F38), fontSize: Dimensions.fontSizeLarge)),
                ]),

              ]),
            ),
          ]),
        ),

      ]),
    );
  }
}

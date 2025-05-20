import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_app_bar_widget.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_bottom_sheet_widget.dart';
import 'package:sixam_mart_delivery/features/cash_in_hand/widgets/earning_history_bottom_sheet.dart';
import 'package:sixam_mart_delivery/helper/price_converter_helper.dart';
import 'package:sixam_mart_delivery/helper/route_helper.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/util/styles.dart';

class MyEarningScreen extends StatefulWidget {
  const MyEarningScreen({super.key});

  @override
  State<MyEarningScreen> createState() => _MyEarningScreenState();
}

class _MyEarningScreenState extends State<MyEarningScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(
        title: 'my_earning'.tr,
        actionWidget: Row(children: [

          Container(
            padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
            ),
            child: Icon(Icons.download, size: 20,
              color: Theme.of(context).cardColor,
            ),
          ),
          const SizedBox(width: Dimensions.paddingSizeSmall + 2),

          InkWell(
            onTap: () {
              Get.toNamed(RouteHelper.getMyEarningFilterRoute());
            },
            child: Container(
              padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              ),
              child: Icon(Icons.filter_list_sharp, size: 20,
                color: Theme.of(context).cardColor,
              ),
            ),
          ),

        ]),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          SizedBox(
            height: 90,
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: 3,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  width: 170,
                  margin: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  decoration: BoxDecoration(
                    color: const Color(0xff313F38).withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  ),
                  child: Column(children: [
                    Text(PriceConverterHelper.convertPrice(1000), style: robotoBold.copyWith(color: const Color(0xff313F38), fontSize: Dimensions.fontSizeExtraLarge)),
                    const SizedBox(height: Dimensions.paddingSizeExtraSmall - 2),

                    Text('total_earning'.tr, style: robotoMedium.copyWith(color: Theme.of(context).hintColor)),
                  ]),
                );
              },
            ),
          ),
          const SizedBox(height: Dimensions.paddingSizeExtraLarge),

          Text('earning_statement'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraLarge, color: Theme.of(context).hintColor)),
          const SizedBox(height: Dimensions.paddingSizeSmall),

          Container(
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 1)],
            ),
            child: Column(children: [
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      showCustomBottomSheet(child: const EarningHistoryBottomSheet());
                    },
                    child: Column(children: [
                      Container(
                        margin: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                        child: Row(children: [

                          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(PriceConverterHelper.convertPrice(1000), style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
                            const SizedBox(height: Dimensions.paddingSizeExtraSmall - 2),

                            Text('Delivery Tips'.tr, style: robotoMedium.copyWith(color: Theme.of(context).hintColor)),
                          ]),
                          const Spacer(),

                          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                            Text('28 April 2021, 01:15 PM', style: robotoMedium.copyWith(color: const Color(0xff313F38).withValues(alpha: 0.7))),
                            const SizedBox(height: Dimensions.paddingSizeExtraSmall - 2),

                            Container(
                              padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                              decoration: BoxDecoration(
                                color: Theme.of(context).hintColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              ),
                              child: Icon(Icons.arrow_forward_ios, size: 12,
                                color: Theme.of(context).hintColor,
                              ),
                            ),
                          ]),

                        ]),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall, bottom: Dimensions.paddingSizeDefault),
                        child: DottedBorder(
                          color: Theme.of(context).hintColor.withValues(alpha: 0.2), strokeWidth: 1, dashPattern: const [4, 8],
                          padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault),
                          child: Container(),
                        ),
                      ),
                    ]),
                  );
                },
              ),
            ]),
          ),

        ]),
      ),
    );
  }
}

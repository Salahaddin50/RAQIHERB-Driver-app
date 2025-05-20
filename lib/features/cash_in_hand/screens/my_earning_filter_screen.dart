import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_app_bar_widget.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_button_widget.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_drop_down_button.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_text_field_widget.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';

class MyEarningFilterScreen extends StatefulWidget {
  const MyEarningFilterScreen({super.key});

  @override
  State<MyEarningFilterScreen> createState() => _MyEarningFilterScreenState();
}

class _MyEarningFilterScreenState extends State<MyEarningFilterScreen> {

  final TextEditingController _priceFromController = TextEditingController();
  TextEditingController _priceToController = TextEditingController();

  FocusNode _priceFromFocus = FocusNode();
  FocusNode _priceToFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(title: 'filter_by'.tr),

      body: Column(children: [

        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            child: Column(children: [

              Row(
                children: [
                  Expanded(
                    child: CustomTextFieldWidget(
                      hintText: 'price_from'.tr,
                      controller: _priceFromController,
                      focusNode: _priceFromFocus,
                      nextFocus: _priceToFocus,
                      inputType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: Dimensions.paddingSizeSmall),

                  Expanded(
                    child: CustomTextFieldWidget(
                      hintText: 'price_to'.tr,
                      controller: _priceToController,
                      focusNode: _priceToFocus,
                      inputType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraLarge),

              CustomDropdownButton(
                items: const ['All', 'Cash', 'Wallet'],
                hintText: 'select_earning_types'.tr,
                isBorder: true,
                backgroundColor: Theme.of(context).cardColor,
                onChanged: (value) {

                },
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraLarge),

              CustomDropdownButton(
                items: const ['All', 'Pending', 'Completed'],
                hintText: 'select_date_range'.tr,
                isBorder: true,
                backgroundColor: Theme.of(context).cardColor,
                onChanged: (value) {

                },
              ),


            ]),
          ),
        ),

        Container(
          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 1)],
          ),
          child: Row(children: [

            Expanded(
              child: CustomButtonWidget(
                buttonText: 'reset'.tr,
                backgroundColor: Theme.of(context).disabledColor.withValues(alpha: 0.25),
                fontColor: Theme.of(context).textTheme.bodyLarge!.color,
                onPressed: () {

                },
              ),
            ),
            const SizedBox(width: Dimensions.paddingSizeSmall),

            Expanded(
              child: CustomButtonWidget(
                buttonText: 'apply_filter'.tr,
                onPressed: () {

                },
              ),
            ),

          ]),
        ),

      ]),
    );
  }
}

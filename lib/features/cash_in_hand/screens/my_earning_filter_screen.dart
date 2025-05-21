import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_app_bar_widget.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_button_widget.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_drop_down_button.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_text_field_widget.dart';
import 'package:sixam_mart_delivery/features/cash_in_hand/controllers/cash_in_hand_controller.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/util/styles.dart';

class MyEarningFilterScreen extends StatefulWidget {
  const MyEarningFilterScreen({super.key});

  @override
  State<MyEarningFilterScreen> createState() => _MyEarningFilterScreenState();
}

class _MyEarningFilterScreenState extends State<MyEarningFilterScreen> {

  final TextEditingController _priceFromController = TextEditingController();
  final TextEditingController _priceToController = TextEditingController();

  final FocusNode _priceFromFocus = FocusNode();
  final FocusNode _priceToFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(title: 'filter_by'.tr),

      body: GetBuilder<CashInHandController>(builder: (cashInHandController) {
        return Column(children: [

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
                const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                Container(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    border: Border.all(color: Theme.of(context).disabledColor.withValues(alpha: 0.3)),
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                    cashInHandController.from != null && cashInHandController.to != null ? Text(
                      '${cashInHandController.from} - ${cashInHandController.to}', style: robotoRegular,
                    ) : Text('custom_date_range'.tr, style: robotoRegular.copyWith(color: Theme.of(context).textTheme.bodyLarge!.color?.withValues(alpha: 0.5))),

                    InkWell(
                      onTap: () {
                        cashInHandController.showDatePicker(context);
                      },
                      child: Icon(Icons.calendar_month_rounded, color: Theme.of(context).hintColor),
                    ),

                  ]),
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

        ]);
      }),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:sixam_mart_delivery/common/models/storage_model.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/common/widgets/custom_image_widget.dart';

class ImageDialogWidget extends StatelessWidget {
  final String imageUrl;
  final String? imageType;
  final Storage? storage;
  const ImageDialogWidget({super.key, required this.imageUrl, this.imageType, this.storage});

  @override
  Widget build(BuildContext context) {
    return Dialog(

      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [

          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Theme.of(context).primaryColor.withOpacity(0.20)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
             child: CustomImageWidget(
               image: imageUrl,
               imageType: imageType ?? '',
               storage: storage,
               fit: BoxFit.contain,
             ),
            ),
          ),
          const SizedBox(height: Dimensions.paddingSizeLarge),

        ]),
      ),
    );
  }
}

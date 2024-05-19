import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/common/models/storage_model.dart';
import 'package:sixam_mart_delivery/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart_delivery/util/images.dart';
import 'package:flutter/cupertino.dart';

class CustomImageWidget extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit fit;
  final bool isNotification;
  final Storage? storage;
  final String? imageType;
  const CustomImageWidget({super.key, required this.image, this.height, this.width, this.fit = BoxFit.cover, this.isNotification = false, this.storage, this.imageType});

  @override
  Widget build(BuildContext context) {

    final imageBaseUrl = _decideImageType(storage, imageType);

    //print('Image_URL==============================>>: $imageBaseUrl/$image');

    return CachedNetworkImage(
      imageUrl: '$imageBaseUrl/$image', height: height, width: width, fit: fit,
      placeholder: (context, url) => Image.asset(isNotification ? Images.notificationPlaceholder : Images.placeholder, height: height, width: width, fit: fit),
      errorWidget: (context, url, error) => Image.asset(isNotification ? Images.notificationPlaceholder : Images.placeholder, height: height, width: width, fit: fit),
    );
  }

  String _decideImageType(Storage? storage, String? imageType) {
    final baseUrls = Get.find<SplashController>().configModel!;
    if (storage != null && storage.value == 's3') {
      return baseUrls.s3BaseUrls?.toJson()[imageType] ?? '';
    } else {
      return baseUrls.baseUrls?.toJson()[imageType] ?? '';
    }
  }

}

enum ImageType{
  // ignore: constant_identifier_names
  item_image_url,
  // ignore: constant_identifier_names
  customer_image_url,
  // ignore: constant_identifier_names
  banner_image_url,
  // ignore: constant_identifier_names
  category_image_url,
  // ignore: constant_identifier_names
  review_image_url,
  // ignore: constant_identifier_names
  notification_image_url,
  // ignore: constant_identifier_names
  vendor_image_url,
  // ignore: constant_identifier_names
  store_image_url,
  // ignore: constant_identifier_names
  store_cover_photo_url,
  // ignore: constant_identifier_names
  delivery_man_image_url,
  // ignore: constant_identifier_names
  chat_image_url,
  // ignore: constant_identifier_names
  campaign_image_url,
  // ignore: constant_identifier_names
  module_image_url,
  // ignore: constant_identifier_names
  order_attachment_url,
  // ignore: constant_identifier_names
  gateway_image_url,
  // ignore: constant_identifier_names
  parcel_category_image_url,
}
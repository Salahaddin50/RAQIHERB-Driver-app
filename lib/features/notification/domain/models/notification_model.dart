import 'package:sixam_mart_delivery/common/models/storage_model.dart';

class NotificationModel {
  int? id;
  String? title;
  String? description;
  String? image;
  String? createdAt;
  String? updatedAt;
  Storage? storage;

  NotificationModel({
    this.id,
    this.title,
    this.description,
    this.image,
    this.createdAt,
    this.updatedAt,
    this.storage,
  });

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    image = json['image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    storage = json['storage'] != null ? Storage.fromJson(json['storage']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['image'] = image;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (storage != null) {
      data['storage'] = storage!.toJson();
    }
    return data;
  }
}

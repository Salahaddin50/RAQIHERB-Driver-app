import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sixam_mart_delivery/data/api/api_checker.dart';
import 'package:sixam_mart_delivery/data/api/api_client.dart';
import 'package:sixam_mart_delivery/data/model/response/chat_model.dart';
import 'package:sixam_mart_delivery/data/repository/chat_repo.dart';
import 'package:sixam_mart_delivery/view/base/custom_snackbar.dart';

class ChatController extends GetxController implements GetxService{

  final ChatRepo chatRepo;
  ChatController({@required this.chatRepo});
  List<Messages>  _messages = [];
  List<Messages> get messages => _messages;
  bool _isSendButtonActive = false;
  bool get isSendButtonActive => _isSendButtonActive;
  List <XFile> _imageFile;
  List <XFile> get imageFile => _imageFile;
  List <XFile>_chatImage = [];
  List<XFile> get chatImage => _chatImage;

  bool _isLoading= false;
  bool get isLoading => _isLoading;

  Future<void> getChatMessages(int userId) async {
    Response response = await chatRepo.getMessage(userId, 1);

    if (response != null && response.body['messages'] != {} && response.statusCode == 200) {
      _messages = [];
      _messages.addAll(ChatModel.fromJson(response.body).messages);
      print(_messages.toString());
    } else {
      ApiChecker.checkApi(response);
    }
    update();
  }

  void pickImage(bool isRemove) async {
    final ImagePicker _picker = ImagePicker();
    if(isRemove) {
      _imageFile = [];
      _chatImage = [];
    }else {
      _imageFile = await _picker.pickMultiImage(imageQuality: 30);
      if (_imageFile != null) {
        _chatImage.addAll(_imageFile);
      }
    }
    _isSendButtonActive = true;
    update();
  }
  void removeImage(int index){
    chatImage.removeAt(index);
    update();
  }

  void toggleSendButtonActivity() {
    _isSendButtonActive = !_isSendButtonActive;
    update();
  }

  Future<Response> sendMessage(String message, List<XFile> file, int orderId, int userId) async {
    _isLoading = true;
    update();

    List<MultipartBody> _myImages = [];
    file.forEach((image) {
      File f = File(image.path);
      Uint8List byte = f.readAsBytesSync();
      _myImages.add(MultipartBody('images[]', byte));
    });
    Response response = await chatRepo.sendMessage(message: message, orderId: orderId, file: _myImages, userId: userId);
    if (response.statusCode == 200) {
      _imageFile = [];
      _chatImage = [];
      file =[];
      getChatMessages(userId);
      _isLoading= false;
    } else {
      showCustomSnackBar('write_some_thing'.tr);
    }
    _imageFile = [];
    _isLoading= false;
    update();

    return response;
  }
}
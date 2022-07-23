import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart_delivery/data/api/api_client.dart';
import 'package:sixam_mart_delivery/util/app_constants.dart';


class ChatRepo {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  ChatRepo({@required this.apiClient, @required this.sharedPreferences});

  String getUserToken() {
    return sharedPreferences.getString(AppConstants.TOKEN) ?? "";
  }

  Future<Response> getMessage(int userId, int offset) async {
    return await apiClient.getData('${AppConstants.GET_MESSAGE_URI}?token=${getUserToken()}&user_id=$userId&offset=$offset&limit=100');
  }

  Future<Response> sendMessage({@required String message, @required List<MultipartBody> file, @required int orderId, @required int userId}) async {
    return apiClient.postMultipartData(AppConstants.SEND_MESSAGE_URI,{'message': message, 'token': getUserToken(), 'user_id': userId.toString()}, file);
  }

}

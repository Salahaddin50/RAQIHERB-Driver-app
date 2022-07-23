import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/controller/chat_controller.dart';
import 'package:sixam_mart_delivery/controller/splash_controller.dart';
import 'package:sixam_mart_delivery/data/model/response/order_model.dart';
import 'package:sixam_mart_delivery/util/dimensions.dart';
import 'package:sixam_mart_delivery/util/images.dart';
import 'package:sixam_mart_delivery/util/styles.dart';
import 'package:sixam_mart_delivery/view/base/custom_image.dart';
import 'package:sixam_mart_delivery/view/base/custom_snackbar.dart';
import 'package:sixam_mart_delivery/view/screens/chat/widget/message_bubble.dart';

class ChatScreen extends StatefulWidget {
  final OrderModel orderModel;
  const ChatScreen({Key key,@required this.orderModel}) : super(key: key);
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with WidgetsBindingObserver{
  final TextEditingController _inputMessageController = TextEditingController();
  StreamSubscription _stream;

  @override
  void initState() {
    super.initState();
    Get.find<ChatController>().getChatMessages(widget.orderModel.customer.id);

    _stream = FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Message get from user: ${message.data}");
      Get.find<ChatController>().getChatMessages(widget.orderModel.customer.id);
    });
  }

  @override
  void dispose() {
    super.dispose();
    _stream.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.orderModel.customer.fName+' '+widget.orderModel.customer.lName), backgroundColor: Theme.of(context).primaryColor,
        actions: <Widget>[Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(width: 40, height: 40,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                border: Border.all(width: 2,color: Theme.of(context).cardColor),
                color: Theme.of(context).cardColor),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: CustomImage(
                image: '${Get.find<SplashController>().configModel.baseUrls.customerImageUrl}/${widget.orderModel.customer.image ?? ''}',
              ),
            ),
          ),
        )],
      ),

      body: Column(children: [
          GetBuilder<ChatController>(builder: (chatController) {
            return Expanded(
              child: chatController.messages != null ? chatController.messages.length > 0 ? ListView.builder(
                  reverse: true,
                  physics: AlwaysScrollableScrollPhysics(),
                  itemCount: chatController.messages.length,
                  itemBuilder: (context, index){
                    return MessageBubble(messages: chatController.messages[index], orderModel: widget.orderModel);
                  }) : SizedBox() : Center(child: CircularProgressIndicator()),
            );
          }),

          Container(
            color: Theme.of(context).cardColor,
            child: Column(
              children: [
                GetBuilder<ChatController>(builder: ( chatController) {
                  return chatController.chatImage.length > 0 ? Container(height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: chatController.chatImage.length,
                      itemBuilder: (BuildContext context, index){
                        return  chatController.chatImage.length > 0 ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Stack(
                            children: [
                              Container(width: 100, height: 100,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.all(Radius.circular(Dimensions.PADDING_SIZE_DEFAULT)),
                                  child: Image.file(File(chatController.chatImage[index].path), width: 100, height: 100, fit: BoxFit.cover,
                                  ),
                                ) ,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(Radius.circular(20)),
                                ),
                              ),
                              Positioned(top:0, right:0,
                                child: InkWell(
                                  onTap :() => chatController.removeImage(index),
                                  child: Container(
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.all(Radius.circular(Dimensions.PADDING_SIZE_DEFAULT))
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: Icon(Icons.clear,color: Colors.red,size: 15),
                                      ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ) : SizedBox();
                      }),
                  ) : SizedBox();
                }),

                Row(children: [
                  InkWell(
                    onTap: () async {
                      Get.find<ChatController>().pickImage(false);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(width: 25,height: 25,
                        child: Image.asset(Images.image, color: Theme.of(context).highlightColor),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 25,
                    child: VerticalDivider(width: 0, thickness: 1, color: Theme.of(context).hintColor),
                  ),
                  SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT),
                  Expanded(
                    child: TextField(
                      controller: _inputMessageController,
                      textCapitalization: TextCapitalization.sentences,
                      style: robotoRegular.copyWith(fontSize: Dimensions.FONT_SIZE_LARGE),
                      keyboardType: TextInputType.multiline,
                      maxLines: null,
                      onChanged: (newText){
                        if(newText.trim().isNotEmpty && !Get.find<ChatController>().isSendButtonActive) {
                          Get.find<ChatController>().toggleSendButtonActivity();
                        }else if(newText.isEmpty && Get.find<ChatController>().isSendButtonActive) {
                          Get.find<ChatController>().toggleSendButtonActivity();
                        }
                      },
                      onSubmitted: (String newText) {
                        if(newText.trim().isNotEmpty && !Get.find<ChatController>().isSendButtonActive) {
                          Get.find<ChatController>().toggleSendButtonActivity();
                        }else if(newText.isEmpty && Get.find<ChatController>().isSendButtonActive) {
                          Get.find<ChatController>().toggleSendButtonActivity();
                        }
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Type here'.tr,
                        hintStyle: robotoRegular.copyWith(color: Theme.of(context).hintColor, fontSize: Dimensions.FONT_SIZE_LARGE),
                      ),
                    ),
                  ),

                  GetBuilder<ChatController>(builder: (chatController) {
                      return InkWell(
                        onTap: () async {
                          if(chatController.isSendButtonActive){
                            chatController.sendMessage(_inputMessageController.text.trim(), chatController.chatImage, widget.orderModel.id, widget.orderModel.userId).then((value){
                              if(value.statusCode==200){
                                _inputMessageController.clear();
                                Get.find<ChatController>().toggleSendButtonActivity();
                              }
                            });
                          }else{
                            showCustomSnackBar('write_some_thing'.tr);
                          }
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_DEFAULT),
                          child: chatController.isLoading ? SizedBox(
                            width: 25, height: 25,
                            child: CircularProgressIndicator(),
                          ) : Image.asset(Images.send, width: 25, height: 25,
                            color: Get.find<ChatController>().isSendButtonActive ? Theme.of(context).primaryColor : Theme.of(context).hintColor,
                          ),
                        ),
                      );
                  }),
                ]),
              ]),
          ),
        ],
      ),
    );
  }
}
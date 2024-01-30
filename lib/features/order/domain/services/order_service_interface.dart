import 'package:image_picker/image_picker.dart';
import 'package:sixam_mart_delivery/api/api_client.dart';
import 'package:sixam_mart_delivery/features/order/domain/models/ignore_model.dart';
import 'package:sixam_mart_delivery/features/order/domain/models/order_model.dart';
import 'package:sixam_mart_delivery/features/order/domain/models/update_status_body_model.dart';

abstract class OrderServiceInterface{
  Future<dynamic> getCancelReasons();
  Future<dynamic> getOrderWithId(int? orderId);
  Future<dynamic> getCompletedOrderList(int offset);
  Future<dynamic> getCurrentOrders();
  Future<dynamic> getLatestOrders();
  Future<dynamic> updateOrderStatus(UpdateStatusBodyModel updateStatusBody, List<MultipartBody> proofAttachment);
  Future<dynamic> getOrderDetails(int? orderID);
  Future<dynamic> acceptOrder(int? orderID);
  List<IgnoreModel> getIgnoreList();
  void setIgnoreList(List<IgnoreModel> ignoreList);
  List<OrderModel> processLatestOrders(List<OrderModel> latestOrderList, List<int?> ignoredIdList);
  List<int?> prepareIgnoreIdList(List<IgnoreModel> ignoredRequests);
  List<IgnoreModel> tempList(DateTime currentTime, List<IgnoreModel> ignoredRequests);
  List<MultipartBody> prepareOrderProofImages(List<XFile> pickedPrescriptions);
}
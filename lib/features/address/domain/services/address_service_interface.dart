import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart_delivery/features/address/domain/models/zone_model.dart';
import 'package:sixam_mart_delivery/features/address/domain/models/zone_response_model.dart';

abstract class AddressServiceInterface {
  Future<dynamic> getZoneList();
  Future<dynamic> getZone(String lat, String lng);
  String? getUserAddress();
  Future<bool> saveUserAddress(String address, List<int>? zoneIDs);
  LatLng? setRestaurantLocation(ZoneResponseModel response, LatLng location);
  List<int>? setZoneIds(ZoneResponseModel response);
  int? setSelectedZoneIndex(ZoneResponseModel response, List<int>? zoneIds, int? selectedZoneIndex, List<ZoneModel>? zoneList);
}
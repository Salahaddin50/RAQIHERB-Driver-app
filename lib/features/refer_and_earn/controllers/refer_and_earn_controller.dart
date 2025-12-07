  import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_delivery/features/refer_and_earn/domain/models/refer_and_earn_model.dart';
import 'package:sixam_mart_delivery/features/refer_and_earn/domain/models/transaction_model.dart';
  import '../domain/services/refer_and_earn_service_interface.dart';

  class ReferAndEarnController extends GetxController implements GetxService{
    final ReferEarnServiceInterface referEarnServiceInterface;
    ReferAndEarnController({required this.referEarnServiceInterface});

    List<String> referralType =['referral_details', 'earning'];
    int referralTypeIndex = 0;
    ScrollController scrollController = ScrollController();
    ReferEarningModel? referralModel;
    // ReferralDetailsModel? referralDetails;
    bool isLoading = false;

    String? _dateRange = 'this_year';
    String? get dateRange => _dateRange;

    String _startDate = '';
    String get startDate => _startDate;

    String _end_date = '';
    String get endDate => _end_date;

    void setReferralTypeIndex(int index, {bool isUpdate = false}){
      referralTypeIndex = index;
      if(isUpdate){
        update();
      }
    }

    void setDateRange(String dateRange, {String? startDate, String? endDate}){
      _dateRange = dateRange;
      _startDate = startDate?.split(' ').first??'';
      _end_date = endDate?.split(' ').first??'';
    }

    Future<Response> getEarningHistoryList (int offset) async{
      isLoading = true;
      Response response = await referEarnServiceInterface.getEarningHistoryList(offset, _dateRange??'this_year', _startDate, _end_date);
      if (response.statusCode == 200) {
        isLoading = false;
        if(offset == 1){
          referralModel = ReferEarningModel.fromJson(response.body);
        }else{
          referralModel!.refrealEarnings!.addAll(ReferEarningModel.fromJson(response.body).refrealEarnings!);
          referralModel!.offset = ReferEarningModel.fromJson(response.body).offset;
          referralModel!.total = ReferEarningModel.fromJson(response.body).total;
        }

      }else{
        isLoading = false;
        // ApiChecker.checkApi(response);
      }
      update();
      return response;
    }

    // Future<void> getReferralDetails() async{
    //   isLoading = true;
    //   Response response = await referEarnServiceInterface.getReferralDetails();
    //   if(response.statusCode == 200){
    //     referralDetails = ReferralDetailsModel.fromJson(response.body);
    //     isLoading = false;
    //   }else{
    //     isLoading = false;
    //     // ApiChecker.checkApi(response);
    //   }
    //   update();
    // }
  }
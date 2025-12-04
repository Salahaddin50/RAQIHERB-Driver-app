class LoyaltyReportModel {
  List<LoyalityPoints>? loyalityPoints;
  int? total;
  double? totalLoyaltyPointEarning;
  double? totalReferal;
  double? totalDmTips;
  double? totalDeliveryCharge;
  double? totalAdminCommission;
  String? type;
  String? limit;
  String? offset;

  LoyaltyReportModel(
      {this.loyalityPoints,
        this.total,
        this.totalLoyaltyPointEarning,
        this.totalReferal,
        this.totalDmTips,
        this.totalDeliveryCharge,
        this.totalAdminCommission,
        this.type,
        this.limit,
        this.offset});

  LoyaltyReportModel.fromJson(Map<String, dynamic> json) {
    if (json['loyalityPoints'] != null) {
      loyalityPoints = <LoyalityPoints>[];
      json['loyalityPoints'].forEach((v) {
        loyalityPoints!.add(new LoyalityPoints.fromJson(v));
      });
    }
    total = json['total'];
    totalLoyaltyPointEarning = json['total_loyalty_point_earning']?.toDouble();
    totalReferal = json['total_referal']?.toDouble();
    totalDmTips = json['total_dm_tips']?.toDouble();
    totalDeliveryCharge = json['total_delivery_charge']?.toDouble();
    totalAdminCommission = json['total_admin_commission']?.toDouble();
    type = json['type'];
    limit = json['limit'];
    offset = json['offset'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.loyalityPoints != null) {
      data['loyalityPoints'] =
          this.loyalityPoints!.map((v) => v.toJson()).toList();
    }
    data['total'] = this.total;
    data['total_loyalty_point_earning'] = this.totalLoyaltyPointEarning;
    data['total_referal'] = this.totalReferal;
    data['total_dm_tips'] = this.totalDmTips;
    data['total_delivery_charge'] = this.totalDeliveryCharge;
    data['total_admin_commission'] = this.totalAdminCommission;
    data['type'] = this.type;
    data['limit'] = this.limit;
    data['offset'] = this.offset;
    return data;
  }
}

class LoyalityPoints {
  int? id;
  String? transactionId;
  String? transactionType;
  double? convertedAmount;
  int? point;
  String? createdAt;

  LoyalityPoints(
      {this.id,
        this.transactionId,
        this.transactionType,
        this.convertedAmount,
        this.point,
        this.createdAt});

  LoyalityPoints.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    transactionId = json['transaction_id'];
    transactionType = json['transaction_type'];
    convertedAmount = json['converted_amount'];
    point = json['point'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['transaction_id'] = this.transactionId;
    data['transaction_type'] = this.transactionType;
    data['converted_amount'] = this.convertedAmount;
    data['point'] = this.point;
    data['created_at'] = this.createdAt;
    return data;
  }
}
class ReferralReportModel {
  List<RefrealEarnings>? refrealEarnings;
  double? totalLoyaltyPointEarning;
  double? totalReferal;
  double? totalDmTips;
  double? totalDeliveryCharge;
  double? totalAdminCommission;
  String? type;
  String? limit;
  String? offset;
  int? total;

  ReferralReportModel(
      {this.refrealEarnings,
        this.totalLoyaltyPointEarning,
        this.totalReferal,
        this.totalDmTips,
        this.totalDeliveryCharge,
        this.totalAdminCommission,
        this.type,
        this.limit,
        this.offset,
        this.total,
      });

  ReferralReportModel.fromJson(Map<String, dynamic> json) {
    if (json['refrealEarnings'] != null) {
      refrealEarnings = <RefrealEarnings>[];
      json['refrealEarnings'].forEach((v) {
        refrealEarnings!.add(new RefrealEarnings.fromJson(v));
      });
    }
    totalLoyaltyPointEarning = json['total_loyalty_point_earning']?.toDouble();
    totalReferal = json['total_referal']?.toDouble();
    totalDmTips = json['total_dm_tips']?.toDouble();
    totalDeliveryCharge = json['total_delivery_charge']?.toDouble();
    totalAdminCommission = json['total_admin_commission']?.toDouble();
    type = json['type'];
    limit = json['limit'];
    offset = json['offset'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.refrealEarnings != null) {
      data['refrealEarnings'] =
          this.refrealEarnings!.map((v) => v.toJson()).toList();
    }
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

class RefrealEarnings {
  int? id;
  String? transactionId;
  double? amount;
  String? createdAt;

  RefrealEarnings({this.id, this.transactionId, this.amount, this.createdAt});

  RefrealEarnings.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    transactionId = json['transaction_id'];
    amount = json['amount']?.toDouble();
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['transaction_id'] = this.transactionId;
    data['amount'] = this.amount;
    data['created_at'] = this.createdAt;
    return data;
  }
}
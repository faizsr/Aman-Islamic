import 'package:aman_mobile/src/features/store/data/models/address_model.dart';

class OrderModel {
  final String id;
  final String paymentMethod;
  final num grandTotal;
  final num deliveryCharge;
  final String paymentStatus;
  final DateTime? createdAt;
  final OrderStatus? orderStatus;
  final String userOrderId;
  final String productId;
  final String orderedItemId;
  final String productName;
  final String productThumbnail;
  final int quantity;
  final num listPrice;
  final num totalListPrice;
  final AddressModel? address;

  OrderModel({
    this.id = '',
    this.paymentMethod = '',
    this.grandTotal = 0,
    this.deliveryCharge = 0,
    this.paymentStatus = '',
    this.createdAt,
    this.orderStatus,
    this.userOrderId = '',
    this.productId = '',
    this.orderedItemId = '',
    this.productName = '',
    this.productThumbnail = '',
    this.quantity = 0,
    this.listPrice = 0,
    this.totalListPrice = 0,
    this.address,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['_id'] ?? '',
      paymentMethod: json['paymentMethod'] ?? '',
      grandTotal: json['grandTotal'] ?? 0,
      deliveryCharge: json['deliveryCharge'] ?? 0,
      paymentStatus: json['paymentStatus'] ?? '',
        createdAt:
            DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      orderStatus: OrderStatus.fromJson(json['orderStatus'] ?? {}),
      userOrderId: json['userOrderId'] ?? '',
      productId: json['productId'] ?? '',
      orderedItemId: json['orderedItemId'] ?? '',
      productName: json['productName'] ?? '',
      quantity: json['quantity'] ?? 0,
      listPrice: json['listPrice'] ?? 0,
      totalListPrice: json['totalListPrice'] ?? 0,
      productThumbnail: json['thumbnail'] ?? '',
      address: json['address'] != null
          ? AddressModel.fromJson(json['address'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'paymentMethod': paymentMethod,
      'grandTotal': grandTotal,
      'deliveryCharge': deliveryCharge,
      'paymentStatus': paymentStatus,
      'createdAt': createdAt?.toIso8601String(),
      'orderStatus': orderStatus?.toJson(),
      'userOrderId': userOrderId,
      'productId': productId,
      'orderedItemId': orderedItemId,
      'productName': productName,
      'quantity': quantity,
      'listPrice': listPrice,
      'totalListPrice': totalListPrice,
    };
  }
}

class OrderStatus {
  final String id;
  final String orderId;
  final String orderedItemId;
  final OrderStatusDetail pending;
  final OrderStatusDetail initiated;
  final OrderStatusDetail shipped;
  final OrderStatusDetail outForDelivery;
  final OrderStatusDetail delivered;
  final CancelledStatus cancelled;
  final ReturnRefundStatus return_;
  final ReturnRefundStatus refund;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  OrderStatus({
    required this.id,
    required this.orderId,
    required this.orderedItemId,
    required this.pending,
    required this.initiated,
    required this.shipped,
    required this.outForDelivery,
    required this.delivered,
    required this.cancelled,
    required this.return_,
    required this.refund,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory OrderStatus.fromJson(Map<String, dynamic> json) {
    return OrderStatus(
      id: json['_id'] ?? '',
      orderId: json['orderId'] ?? '',
      orderedItemId: json['orderedItemId'] ?? '',
      pending: OrderStatusDetail.fromJson(json['pending'] ?? {}),
      initiated: OrderStatusDetail.fromJson(json['initiated'] ?? {}),
      shipped: OrderStatusDetail.fromJson(json['shipped'] ?? {}),
      outForDelivery: OrderStatusDetail.fromJson(json['outForDelivery'] ?? {}),
      delivered: OrderStatusDetail.fromJson(json['delivered'] ?? {}),
      cancelled: CancelledStatus.fromJson(json['cancelled'] ?? {}),
      return_: ReturnRefundStatus.fromJson(json['return'] ?? {}),
      refund: ReturnRefundStatus.fromJson(json['refund'] ?? {}),
      createdAt:
          DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt:
          DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'orderId': orderId,
      'orderedItemId': orderedItemId,
      'pending': pending.toJson(),
      'initiated': initiated.toJson(),
      'shipped': shipped.toJson(),
      'outForDelivery': outForDelivery.toJson(),
      'delivered': delivered.toJson(),
      'cancelled': cancelled.toJson(),
      'return': return_.toJson(),
      'refund': refund.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      '__v': v,
    };
  }
}

class OrderStatusDetail {
  final bool isStatus;
  final DateTime time;

  OrderStatusDetail({
    required this.isStatus,
    required this.time,
  });

  factory OrderStatusDetail.fromJson(Map<String, dynamic> json) {
    String statusKey = json.keys.firstWhere(
      (key) => key.startsWith('is'),
      orElse: () => 'isStatus',
    );

    return OrderStatusDetail(
      isStatus: json[statusKey] ?? false,
      time: DateTime.parse(json['time'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isStatus': isStatus,
      'time': time.toIso8601String(),
    };
  }
}

class CancelledStatus {
  final bool isCancelled;
  final String reason;
  final DateTime time;

  CancelledStatus({
    required this.isCancelled,
    required this.reason,
    required this.time,
  });

  factory CancelledStatus.fromJson(Map<String, dynamic> json) {
    return CancelledStatus(
      isCancelled: json['isCancelled'] ?? false,
      reason: json['reason'] ?? '',
      time: DateTime.parse(json['time'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isCancelled': isCancelled,
      'reason': reason,
      'time': time.toIso8601String(),
    };
  }
}

class ReturnRefundStatus {
  final bool isStatus;
  final String status;
  final DateTime time;
  final DateTime updateTime;

  ReturnRefundStatus({
    required this.isStatus,
    required this.status,
    required this.time,
    required this.updateTime,
  });

  factory ReturnRefundStatus.fromJson(Map<String, dynamic> json) {
    String statusKey = json.keys.firstWhere(
      (key) => key.startsWith('is'),
      orElse: () => 'isStatus',
    );

    return ReturnRefundStatus(
      isStatus: json[statusKey] ?? false,
      status: json['status'] ?? 'none',
      time: DateTime.parse(json['time'] ?? DateTime.now().toIso8601String()),
      updateTime: DateTime.parse(
          json['updateTime'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isStatus': isStatus,
      'status': status,
      'time': time.toIso8601String(),
      'updateTime': updateTime.toIso8601String(),
    };
  }
}

class CartModel {
  final String id;
  int quantity;
  final String productId;
  final String productName;
  final String productDescription;
  final String productThumbnail;
  num price;
  final int stock;
  num totalPrice;
  num totalAmountOnCheckout;

  CartModel({
    this.id = '',
    this.quantity = 1,
    this.productId = '',
    this.productName = '',
    this.productDescription = '',
    this.productThumbnail = '',
    this.price = 0,
    this.stock = 0,
    this.totalPrice = 0,
    this.totalAmountOnCheckout =0,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['_id'],
      quantity: json['quantity'],
      productId: json['productId'],
      productName: json['productName'],
      productDescription: json['productDescription'],
      productThumbnail: json['productThumbnail'],
      price: json['price'],
      stock: json['stock'],
      totalPrice: json['totalPrice'],
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'quantity': quantity,
        'productId': productId,
        'productName': productName,
        'productDescription': productDescription,
        'productThumbnail': productThumbnail,
        'price': price,
        'stock': stock,
        'totalPrice': totalPrice,
      };
}

class AddToCartModel {
  final int productId;
  final int count;

  AddToCartModel({
    required this.productId,
    required this.count,
  });

  Map<String, dynamic> toJson() {
    return {
      "ProductId": productId,
      "Count": count,
    };
  }
}
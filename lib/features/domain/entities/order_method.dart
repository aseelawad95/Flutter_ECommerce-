enum PaymentMethod {
  cash,
  card;

  static PaymentMethod fromValue(int value) {
    switch (value) {
      case 1:
        return PaymentMethod.cash;
      case 2:
        return PaymentMethod.card;
      default:
        return PaymentMethod.cash;
    }
  }

  int get value {
    switch (this) {
      case PaymentMethod.cash:
        return 1;
      case PaymentMethod.card:
        return 2;
    }
  }

  String get label {
    switch (this) {
      case PaymentMethod.cash:
        return "Cash on Delivery";
      case PaymentMethod.card:
        return "Card Payment";
    }
  }
}
enum PaymentMethod {
  cash(1),
  visa(2);

  const PaymentMethod(this.value);

  final int value;
}
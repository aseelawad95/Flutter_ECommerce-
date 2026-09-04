enum OrderStatus {
  pending,
  shipped,
  delivered,
  cancelled;

  static OrderStatus fromValue(int value) {
    switch (value) {
      case 1:
        return OrderStatus.pending;
      case 2:
        return OrderStatus.shipped;
      case 3:
        return OrderStatus.delivered;
      case 4:
        return OrderStatus.cancelled;
      default:
        return OrderStatus.pending;
    }
  }

  int get value {
    switch (this) {
      case OrderStatus.pending:
        return 1;
      case OrderStatus.shipped:
        return 2;
      case OrderStatus.delivered:
        return 3;
      case OrderStatus.cancelled:
        return 4;
    }
  }
}
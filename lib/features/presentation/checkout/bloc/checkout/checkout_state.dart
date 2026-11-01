part of 'checkout_cubit.dart';

sealed class CheckoutState {
  const CheckoutState();
}

class CheckoutInitial extends CheckoutState {
  const CheckoutInitial();
}

class CheckoutLoading extends CheckoutState {
  const CheckoutLoading();
}

class CheckoutSuccess extends CheckoutState {
  final CheckoutEntity checkout;
  final PaymentMethod paymentMethod;

  const CheckoutSuccess({required this.checkout, required this.paymentMethod});
}

class CheckoutError extends CheckoutState {
  final String message;

  const CheckoutError(this.message);
}
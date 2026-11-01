import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/features/domain/entities/checkout_entity.dart';
import 'package:kashop/features/domain/entities/checkout_params.dart';
import 'package:kashop/features/domain/entities/payment_method.dart';
import 'package:kashop/features/domain/usecases/checkout/checkout_usecase.dart';
import 'package:kashop/service_locator.dart';
import 'package:uuid/uuid.dart';

part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit() : super(const CheckoutInitial());

  final _uuid = const Uuid();
  late String _idempotencyKey = _uuid.v4();

  Future<void> checkout({
    required String street,
    required String city,
    required PaymentMethod paymentMethod,
  }) async {
    if (state is CheckoutLoading) return;
    emit(const CheckoutLoading());

    final result = await sl<CheckoutUseCase>()(
      param: CheckoutParams(
        street: street,
        city: city,
        paymentMethod: paymentMethod,
        idempotencyKey: _idempotencyKey,
      ),
    );

    result.fold(
      (failure) => emit(CheckoutError(failure.message)),
      (checkout) => emit(
        CheckoutSuccess(checkout: checkout, paymentMethod: paymentMethod),
      ),
    );
  }

  void resetIdempotencyKey() => _idempotencyKey = _uuid.v4();
}
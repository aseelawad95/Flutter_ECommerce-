import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/cart.dart';
import 'package:kashop/features/domain/usecases/cart/cartItem_usecase.dart';
import 'package:kashop/features/domain/usecases/cart/remove_from_cart.dart';
import 'package:kashop/service_locator.dart';

part 'getcart_state.dart';

class GetcartCubit extends Cubit<GetcartState> {
    final CartItemUseCase cartItemUseCase;

  GetcartCubit(this.cartItemUseCase) : super(GetcartInitial());


Future<void> getCarts() async {
    emit(CartsLoading());

    final result = await cartItemUseCase.call();

    result.fold(
      (failure) => emit(CartsError(failure.message.toString())),
      (carts) => emit(CartsLoaded(carts)),
    );
  }
  

  Future<String?> removeItem(int productId) async {
  final result = await sl<RemoveCartItemUseCase>().call(param: productId);

  return result.fold(
    (failure) => failure.message,
    (_) {
      getCarts();
      return null;
    },
  );
}
}

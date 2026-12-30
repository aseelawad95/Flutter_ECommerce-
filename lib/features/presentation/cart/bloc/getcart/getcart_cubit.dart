import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/cart.dart';
import 'package:kashop/features/domain/usecases/cart/cartItem_usecase.dart';
import 'package:kashop/features/domain/usecases/cart/remove_from_cart.dart';
import 'package:kashop/features/domain/usecases/cart/update_quantity.dart';
import 'package:kashop/service_locator.dart';

part 'getcart_state.dart';

class GetcartCubit extends Cubit<GetcartState> {
  final CartItemUseCase cartItemUseCase;

  GetcartCubit(this.cartItemUseCase) : super(GetcartInitial());

  Future<void> getCarts({bool showLoading = true}) async {
    if (showLoading) emit(CartsLoading());

    final result = await cartItemUseCase.call();
    if (isClosed) return;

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
        if (!isClosed) getCarts(showLoading: false);
        return null;
      },
    );
  }

  Future<String?> updateQuantity(int productId, int count) async {
    final result = await sl<UpdateQuantityUseCase>().call(
      param: (productId: productId, count: count),
    );

    return result.fold(
      (failure) => failure.message,
      (_) {
        if (!isClosed) getCarts(showLoading: false);
        return null;
      },
    );
  }
}
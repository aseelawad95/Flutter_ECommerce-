import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/cart.dart';
import 'package:kashop/features/domain/usecases/cart/cartItem_usecase.dart';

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
  
}

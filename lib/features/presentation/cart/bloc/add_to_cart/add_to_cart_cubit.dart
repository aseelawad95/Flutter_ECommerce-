import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/add_to_cart_model.dart';
import 'package:kashop/features/domain/usecases/cart/addtocart_usecase.dart';

part 'add_to_cart_state.dart';

class AddToCartCubit extends Cubit<AddToCartState> {
  final AddToCartUseCase addToCartUseCase;

  AddToCartCubit(this.addToCartUseCase) : super(AddToCartInitial());

  Future<void> addToCart({
    required int productId,
    required int count,
  }) async {
    emit(AddToCartLoading());

    final result = await addToCartUseCase.call(
      param: AddToCartModel(productId: productId, count: count),
    );

    result.fold(
      (failure) => emit(AddToCartError(failure.message.toString())),
      (_) => emit(const AddToCartLoaded()),
    );
  }
}
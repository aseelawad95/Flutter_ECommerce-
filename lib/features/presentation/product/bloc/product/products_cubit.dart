import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/product.dart';
import 'package:kashop/features/domain/usecases/product/product_usecase.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductUseCase productUseCase;

  ProductsCubit(this.productUseCase) : super(ProductsInitial());

  Future<void> getAllProducts() async {
    emit(ProductsLoading());

    final result = await productUseCase.call();

    result.fold(
      (failure) => emit(ProductsError(failure.message.toString())),
      (products) => emit(ProductsLoaded(products)),
    );
  }
}

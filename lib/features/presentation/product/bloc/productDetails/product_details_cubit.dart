import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/product_details.dart';
import 'package:kashop/features/domain/usecases/product/product_details_usecase.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final ProductDetailsUseCase productDetailsUseCase;

  ProductDetailsCubit(this.productDetailsUseCase) : super(ProductDetailsInitial());

  Future<void> getProductDetails(int  id) async {
    emit(ProductDetailsLoading());

    final result = await productDetailsUseCase.call(param: id);

    result.fold(
      (failure) => emit(ProductDetailsError(failure.message.toString())),
      (product) => emit(ProductDetailsLoaded(product)),
    );
  }
}
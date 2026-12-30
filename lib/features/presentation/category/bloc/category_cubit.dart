import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/usecases/category/category_usecase.dart';

import '../../../domain/entities/category.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryUseCase categoryUseCase;

  CategoryCubit(this.categoryUseCase) : super(CategoryInitial());

  Future<void> getAllCategories() async {
    emit(CategoryLoading());

    final result = await categoryUseCase.call();
    if (isClosed) return;

    result.fold(
      (failure) => emit(CategoryError(failure.message.toString())),
      (categories) => emit(CategoryLoaded(categories)),
    );
  }
}
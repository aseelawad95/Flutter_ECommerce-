import 'package:get_it/get_it.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/data/repository/auth/auth_repo_imp.dart';
import 'package:kashop/data/repository/category/category_repo_impl.dart';
import 'package:kashop/data/repository/product/product_repo_imp.dart';
import 'package:kashop/data/source/auth_api_service.dart';
import 'package:kashop/data/source/category_api_service.dart';
import 'package:kashop/data/source/product_api_service.dart';
import 'package:kashop/domain/repository/auth/auth_repo.dart';
import 'package:kashop/domain/repository/category/category_repo.dart';
import 'package:kashop/domain/repository/product/product_repo.dart';
import 'package:kashop/domain/usecases/auth/login.dart';
import 'package:kashop/domain/usecases/auth/signup.dart';
import 'package:kashop/domain/usecases/category/category_usecase.dart';
import 'package:kashop/domain/usecases/product/product_details_usecase.dart';
import 'package:kashop/domain/usecases/product/product_usecase.dart';
import 'package:kashop/presentation/category/bloc/category_cubit.dart';
import 'package:kashop/presentation/product/bloc/product/products_cubit.dart';
import 'package:kashop/presentation/product/bloc/productDetails/product_details_cubit.dart';

final sl = GetIt.instance;

void setupServiceLocator() {
 sl.registerSingleton<DioClient>(DioClient());
  
  // Services
  sl.registerSingleton<AuthApiService>(
    AuthApiServiceImpl()
  );

  sl.registerSingleton<ProductApiService>(
    ProductApiServiceImpl()
  );

  sl.registerSingleton<CategoryApiService>(
    CateygoryApiServiceImp()
  );

   // Repositories
  sl.registerSingleton<AuthRepository>(
    AuthRepositoryImpl()
  );
  sl.registerSingleton<ProductRepository>(
    ProductRepositoryImpl(sl<ProductApiService>())
  );

  sl.registerSingleton<CategoryRepository>(
    CategoryRepositoryImpl(sl<CategoryApiService>())
  );


// Usecases
  sl.registerSingleton<LoginUseCase>(
    LoginUseCase()
  );

  sl.registerSingleton<SignUpUseCase>(
    SignUpUseCase()
  );

  sl.registerSingleton<ProductUseCase>(
    ProductUseCase()
  );

   sl.registerSingleton<CategoryUseCase>(
    CategoryUseCase()
  );
    sl.registerSingleton<ProductDetailsUseCase>(ProductDetailsUseCase());

  sl.registerFactory<ProductsCubit>(() => ProductsCubit(sl<ProductUseCase>()));

  sl.registerFactory<CategoryCubit>(() => CategoryCubit(sl<CategoryUseCase>()));

    sl.registerFactory<ProductDetailsCubit>(() => ProductDetailsCubit(sl<ProductDetailsUseCase>()));

}
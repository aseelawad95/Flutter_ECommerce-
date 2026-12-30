import 'package:get_it/get_it.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/repository/auth/auth_repo_imp.dart';
import 'package:kashop/features/data/repository/cart/cart_repo_impl.dart';
import 'package:kashop/features/data/repository/category/category_repo_impl.dart';
import 'package:kashop/features/data/repository/checkout/checkout_repo_impl.dart';
import 'package:kashop/features/data/repository/checkout/stripe_payment_service.dart';
import 'package:kashop/features/data/repository/favorite/favorite_repo_impl.dart';
import 'package:kashop/features/data/repository/notification/notification_repo_impl.dart';
import 'package:kashop/features/data/repository/order/order_repo_impl.dart';
import 'package:kashop/features/data/repository/product/product_repo_imp.dart';
import 'package:kashop/features/data/repository/profile/profile_repo_impl.dart';
import 'package:kashop/features/data/source/auth_api_service.dart';
import 'package:kashop/features/data/source/cart_api_service.dart';
import 'package:kashop/features/data/source/category_api_service.dart';
import 'package:kashop/features/data/source/checkout_api_service.dart';
import 'package:kashop/features/data/source/favorite_api_service.dart';
import 'package:kashop/features/data/source/google_auth_service.dart';
import 'package:kashop/features/data/source/notification_api_service.dart';
import 'package:kashop/features/data/source/order_api_service.dart';
import 'package:kashop/features/data/source/payment_luncher_service.dart';
import 'package:kashop/features/data/source/product_api_service.dart';
import 'package:kashop/features/data/source/profile_api_service.dart';
import 'package:kashop/features/domain/repository/auth/auth_repo.dart';
import 'package:kashop/features/domain/repository/cart/cart_repo.dart';
import 'package:kashop/features/domain/repository/category/category_repo.dart';
import 'package:kashop/features/domain/repository/checkout/checkout_repo.dart';
import 'package:kashop/features/domain/repository/favorite/favorite_repo.dart';
import 'package:kashop/features/domain/repository/notifiction/notification_repo.dart';
import 'package:kashop/features/domain/repository/order/order_repo.dart';
import 'package:kashop/features/domain/repository/product/product_repo.dart';
import 'package:kashop/features/domain/repository/profile/profile_repo.dart';
import 'package:kashop/features/domain/usecases/auth/login.dart';
import 'package:kashop/features/domain/usecases/auth/send_code.dart';
import 'package:kashop/features/domain/usecases/auth/signup.dart';
import 'package:kashop/features/domain/usecases/auth/verify_code.dart';
import 'package:kashop/features/domain/usecases/cart/addtocart_usecase.dart';
import 'package:kashop/features/domain/usecases/cart/cartItem_usecase.dart';
import 'package:kashop/features/domain/usecases/cart/remove_from_cart.dart';
import 'package:kashop/features/domain/usecases/cart/update_quantity.dart';
import 'package:kashop/features/domain/usecases/category/category_usecase.dart';
import 'package:kashop/features/domain/usecases/checkout/checkout_usecase.dart';
import 'package:kashop/features/domain/usecases/favorite/add_favorite_usecase.dart';
import 'package:kashop/features/domain/usecases/favorite/get_favorite_usecase.dart';
import 'package:kashop/features/domain/usecases/notification/get_notification_usecase.dart';
import 'package:kashop/features/domain/usecases/notification/mark_notification_read_usecase.dart';
import 'package:kashop/features/domain/usecases/order/order_usecase.dart';
import 'package:kashop/features/domain/usecases/product/product_details_usecase.dart';
import 'package:kashop/features/domain/usecases/product/product_usecase.dart';
import 'package:kashop/features/domain/usecases/product/search_products_usecase.dart';
import 'package:kashop/features/domain/usecases/profile/edit_user_usecase.dart';
import 'package:kashop/features/domain/usecases/profile/profile_usecase.dart';
import 'package:kashop/features/presentation/cart/bloc/add_to_cart/add_to_cart_cubit.dart';
import 'package:kashop/features/presentation/cart/bloc/getcart/getcart_cubit.dart';
import 'package:kashop/features/presentation/category/bloc/category_cubit.dart';
import 'package:kashop/features/presentation/favorite/bloc/getFavoriteUser/get_favorite_user_cubit.dart';
import 'package:kashop/features/presentation/favorite/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:kashop/features/presentation/notification/bloc/get_notification_cubit.dart';
import 'package:kashop/features/presentation/order/bloc/get_orders_cubit.dart';
import 'package:kashop/features/presentation/product/bloc/product/products_cubit.dart';
import 'package:kashop/features/presentation/product/bloc/productDetails/product_details_cubit.dart';
import 'package:kashop/features/presentation/product/bloc/searchProduct/search_product_state.dart';
import 'package:kashop/features/presentation/profile/bloc/editUser/edit_user_cubit.dart';
import 'package:kashop/features/presentation/profile/bloc/get_userby_id/get_userby_id_cubit.dart';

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

 sl.registerSingleton<CartApiService>(
    CartApiServiceImpl()
  );

  sl.registerSingleton<OrderApiService>(
    OrderApiServiceImp()
  );

 sl.registerSingleton<ProfileApiService>(
    ProfileApiServiceImp()
  );

  sl.registerSingleton<FavoriteApiService>(
    FavoriteApiServiceImp()
  );

    sl.registerSingleton<CheckoutApiService>(CheckoutApiServiceImp());

   sl.registerLazySingleton<StripePaymentService>(() => const StripePaymentService());
   sl.registerSingleton<NotificationApiService>(NotificationApiServiceImp());

   sl.registerLazySingleton<PaymentLauncherService>(
  () => const PaymentLauncherService(),
);
sl.registerLazySingleton(() => GoogleAuthService(sl<DioClient>()));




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

   sl.registerSingleton<CartRepository>(
    CartRepositoryImpl(sl<CartApiService>())
  );

   sl.registerSingleton<OrderRepository>(
    OrderRepositoryImpl(sl<OrderApiService>())
  );

   sl.registerSingleton<ProfileRepository>(
    UserRepositoryImpl(sl<ProfileApiService>())
  );
  sl.registerSingleton<FavoriteRepository>(
    FavoriteRepositoryImpl(sl<FavoriteApiService>())
  );

  sl.registerSingleton<CheckoutRepository>(CheckoutRepositoryImpl(sl()));

sl.registerSingleton<NotificationRepository>( NotificationRepositoryImpl(sl<NotificationApiService>()),);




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

    sl.registerSingleton<CartItemUseCase>(
    CartItemUseCase()
  );

   sl.registerSingleton<GetOrdersUseCase>(
    GetOrdersUseCase()
  );
    sl.registerSingleton<GetUserByIdUseCase>(
    GetUserByIdUseCase()
  );

    sl.registerSingleton<AddToCartUseCase>(
    AddToCartUseCase()
  );
  sl.registerSingleton<EditUserUseCase>(
    EditUserUseCase()
  );
  
   sl.registerSingleton<GetFavoritesByUserIdUseCase>(
    GetFavoritesByUserIdUseCase()
  );
 
 sl.registerSingleton<ToggleFavoriteUseCase>(
    ToggleFavoriteUseCase()
  );
  sl.registerSingleton<CheckoutUseCase>(CheckoutUseCase());
  sl.registerSingleton<SearchProductsUseCase>(SearchProductsUseCase());

  sl.registerSingleton<GetNotificationsUseCase>(GetNotificationsUseCase());

  sl.registerSingleton<RemoveCartItemUseCase>(RemoveCartItemUseCase());
  sl.registerLazySingleton<SendCodeUseCase>(() => SendCodeUseCase());
  sl.registerLazySingleton<VerifyCodeUseCase>(() => VerifyCodeUseCase());
  sl.registerSingleton<UpdateQuantityUseCase>(UpdateQuantityUseCase());
  sl.registerLazySingleton(() => MarkNotificationAsReadUseCase());
  


  // Cubits
  sl.registerSingleton<ProductDetailsUseCase>(ProductDetailsUseCase());

  sl.registerFactory<ProductsCubit>(() => ProductsCubit(sl<ProductUseCase>()));

  sl.registerFactory<CategoryCubit>(() => CategoryCubit(sl<CategoryUseCase>()));

  sl.registerFactory<ProductDetailsCubit>(() => ProductDetailsCubit(sl<ProductDetailsUseCase>()));

   sl.registerFactory<GetcartCubit>(() => GetcartCubit(sl<CartItemUseCase>()));

   sl.registerFactory<GetOrdersCubit>(() => GetOrdersCubit(sl<GetOrdersUseCase>()));

   sl.registerFactory<GetUserbyIdCubit>(() => GetUserbyIdCubit(sl<GetUserByIdUseCase>()));

   sl.registerFactory<AddToCartCubit>(() => AddToCartCubit(sl<AddToCartUseCase>()));

   sl.registerFactory<EditUserCubit>(() => EditUserCubit(sl<EditUserUseCase>()));

    sl.registerFactory<GetFavoriteUserCubit>(() => GetFavoriteUserCubit(sl<GetFavoritesByUserIdUseCase>()));

    sl.registerFactory<ToggleFavoriteCubit>(() => ToggleFavoriteCubit(sl<ToggleFavoriteUseCase>()));

    sl.registerFactory<ProductSearchCubit>(() => ProductSearchCubit(sl<SearchProductsUseCase>()));

    sl.registerFactory<NotificationsCubit>(() => NotificationsCubit(sl<GetNotificationsUseCase>()));

    
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/core/helper_function/token_helper.dart';
import 'package:kashop/features/presentation/favorite/bloc/getFavoriteUser/get_favorite_user_cubit.dart';
import 'package:kashop/features/presentation/favorite/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:kashop/features/presentation/favorite/widgets/favorite_list_widget.dart';
import 'package:kashop/service_locator.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  String? userId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    final id = await TokenHelper.getUserId();
    if (!mounted) return;

    setState(() {
      userId = id;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _body(context)),
    );
  }

  Widget _body(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final id = userId;
    if (id == null) {
      return Center(
        child: CustomText(
          text: "Please log in first.",
          fontSize: context.sp(14),
        ),
      );
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<GetFavoriteUserCubit>()..getFavoritesByUserId(id),
        ),
        BlocProvider(create: (_) => sl<ToggleFavoriteCubit>()),
      ],
      child: SingleChildScrollView(
        padding: EdgeInsets.all(context.w(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: "Favorites",
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: context.sp(20),
            ),
            SizedBox(height: context.h(10)),
            FavoriteListWidget(userId: id),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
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

    setState(() {
      userId = id;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : userId == null
              ? const Center(child: Text("User not logged in"))
              : CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Favorites",
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                          SizedBox(height: 10),
                          MultiBlocProvider(
                            providers: [
                              BlocProvider(
                                create: (_) =>
                                    sl<GetFavoriteUserCubit>()
                                      ..getFavoritesByUserId(userId!),
                              ),
                              BlocProvider(
                                create: (_) => sl<ToggleFavoriteCubit>(),
                              ),
                            ],
                            child: FavoriteListWidget(userId: userId!),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

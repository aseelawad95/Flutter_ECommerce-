import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/helper_function/message_extension.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/favorite/bloc/getFavoriteUser/get_favorite_user_cubit.dart';
import 'package:kashop/features/presentation/favorite/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:kashop/features/presentation/favorite/widgets/favorite_property_card.dart';

class FavoriteListWidget extends StatelessWidget {
  final String userId;

  const FavoriteListWidget({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ToggleFavoriteCubit, ToggleFavoriteState>(
      listener: (context, state) {
        if (state is ToggleFavoriteLoaded) {
          context.read<GetFavoriteUserCubit>().getFavoritesByUserId(userId);
        }
        if (state is ToggleFavoriteError) {
          context.showMessage(state.message);
        }
      },
      child: BlocBuilder<GetFavoriteUserCubit, GetFavoriteUserState>(
        builder: (context, state) {
          if (state is GetFavoriteUserLoading) {
            return _placeholder(context, const CircularProgressIndicator());
          }

          if (state is GetFavoriteUserError) {
            return _placeholder(
              context,
              CustomText(
                text: state.message,
                color: Colors.red,
                fontSize: context.sp(14),
              ),
            );
          }

          if (state is! GetFavoriteUserLoaded) return const SizedBox.shrink();

          final favorites = state.favorites;

          if (favorites.isEmpty) {
            return _placeholder(
              context,
              CustomText(text: "No favorites found", fontSize: context.sp(14)),
            );
          }

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: favorites.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: context.w(12),
              crossAxisSpacing: context.w(12),
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final favorite = favorites[index];

              return FavoritePropertyCard(
                imageUrl: favorite.productImageUrl ?? '',
                price: '\$${favorite.productPrice.toStringAsFixed(2)}',
                location: favorite.productTitle ?? '',
                isVerified: true,
                isFavorite: true,
                onFavoriteTap: () {
                  context
                      .read<ToggleFavoriteCubit>()
                      .toggleFavorite(favorite.productId, userId);
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _placeholder(BuildContext context, Widget child) {
    return SizedBox(
      height: context.h(200),
      child: Center(child: child),
    );
  }
}
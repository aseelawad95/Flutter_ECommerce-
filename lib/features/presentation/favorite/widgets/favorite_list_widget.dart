import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/features/presentation/favorite/bloc/getFavoriteUser/get_favorite_user_cubit.dart';
import 'package:kashop/features/presentation/favorite/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:kashop/features/presentation/favorite/widgets/favorite_property_card.dart';

class FavoriteListWidget extends StatefulWidget {
  final String userId;

  const FavoriteListWidget({super.key, required this.userId});

  @override
  State<FavoriteListWidget> createState() => _FavoriteListWidgetState();
}

class _FavoriteListWidgetState extends State<FavoriteListWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<ToggleFavoriteCubit, ToggleFavoriteState>(
      listener: (context, state) {
        if (state is ToggleFavoriteLoaded) {
          // بما إنو هاي شاشة المفضلة، أي toggle معناه حذف من القائمة
          // فبنعمل إعادة تحميل للقائمة من جديد
          context.read<GetFavoriteUserCubit>().getFavoritesByUserId(widget.userId);
        }

        if (state is ToggleFavoriteError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: BlocBuilder<GetFavoriteUserCubit, GetFavoriteUserState>(
        builder: (context, state) {
          if (state is GetFavoriteUserLoading) {
            return const SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator()),
            );
          }

          if (state is GetFavoriteUserError) {
            return SizedBox(
              height: 200,
              child: Center(
                child: CustomText(
                  text: state.message,
                  color: Colors.red,
                ),
              ),
            );
          }

          if (state is GetFavoriteUserLoaded) {
            final favorites = state.favorites;

            if (favorites.isEmpty) {
              return const SizedBox(
                height: 200,
                child: Center(child: Text("No Favorites found")),
              );
            }

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: favorites.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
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
                    
                  },
                  onTap: () {
                    // التنقل لتفاصيل العقار
                    // Navigator.pushNamed(context, '/property-details', arguments: favorite.propertyId);
                  },
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
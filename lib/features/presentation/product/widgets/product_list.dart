import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';

class ProductList extends StatelessWidget {
  const ProductList({
    super.key,
    required this.image,
    required this.text,
    required this.price,
    this.onTap,
    this.onFavoriteTap,
    this.isFavorite = false,
  });

  final String image;
  final String text;
  final String price;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(context.w(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                _image(context),
                Positioned(
                  top: context.sm,
                  right: context.sm,
                  child: _favoriteButton(context),
                ),
              ],
            ),
          ),
          SizedBox(height: context.xs),
          CustomText(
            text: text,
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: context.sp(14),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: context.xs),
          Row(
            children: [
              Expanded(
                child: CustomText(
                  text: price,
                  color: AppColors.primaryColor,
                  fontSize: context.sp(14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              _addButton(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _image(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(context.fieldRadius),
      child: CachedNetworkImage(
        imageUrl: image,
        fit: BoxFit.cover,
        placeholder: (_, _) => ColoredBox(
          color: Colors.grey.shade200,
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        errorWidget: (_, _, _) => ColoredBox(
          color: Colors.grey.shade200,
          child: Icon(
            Icons.broken_image,
            color: Colors.grey,
            size: context.r(32),
          ),
        ),
      ),
    );
  }

  Widget _favoriteButton(BuildContext context) {
    return GestureDetector(
      onTap: onFavoriteTap,
      child: Container(
        padding: EdgeInsets.all(context.w(6)),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.7),
          shape: BoxShape.circle,
        ),
        child: Icon(
          isFavorite ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
          color: isFavorite ? Colors.red : Colors.black,
          size: context.r(20),
        ),
      ),
    );
  }

  Widget _addButton(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: context.w(32),
        height: context.w(32),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.fourthColor,
        ),
        child: Icon(
          CupertinoIcons.add,
          size: context.r(16),
          color: const Color(0xff121C28),
        ),
      ),
    );
  }
}
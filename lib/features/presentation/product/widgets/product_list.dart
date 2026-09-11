import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';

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
    return Container(
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: CachedNetworkImage(
                  imageUrl: image,
                  fit: BoxFit.cover,
                  width: 167,
                  height: 167,
                  placeholder: (context, url) => Container(
                    width: 149,
                    height: 149,
                    color: Colors.grey[200],
                    child: const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 149,
                    height: 149,
                    color: Colors.grey[200],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: onFavoriteTap, 
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.7),
                      shape: BoxShape.circle,
                    ),
                    padding: EdgeInsets.all(6),
                    child: Icon(
                    isFavorite ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
                    color:isFavorite ? Colors.red : Colors.black,
                    size: 20,
                  ),
                  ),
                ),
              ),
            ],
          ),

          CustomText(
            text: text,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                fontWeight: FontWeight.w400,
                text: price,
                color: AppColors.primaryColor,
              ),
              GestureDetector(
                onTap: onTap,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: AppColors.fourthColor,
                  ),
                  child: Icon(
                    CupertinoIcons.add,
                    size: 16,
                    color: Color(0xff121C28),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

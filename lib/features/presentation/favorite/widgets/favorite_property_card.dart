import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';

class FavoritePropertyCard extends StatelessWidget {
  final String imageUrl;
  final String price;
  final String location;
  final bool isVerified;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onTap;

  const FavoritePropertyCard({
    super.key,
    required this.imageUrl,
    required this.price,
    required this.location,
    this.isVerified = false,
    this.isFavorite = true,
    this.onFavoriteTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(context.cardRadius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            _backgroundImage(context),
            _gradientOverlay(),
            if (isVerified) _verifiedBadge(context),
            _favoriteButton(context),
            _priceAndTitle(context),
          ],
        ),
      ),
    );
  }

  Widget _backgroundImage(BuildContext context) {
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => ColoredBox(
        color: Colors.grey.shade300,
        child: Icon(
          Icons.image_not_supported,
          color: Colors.grey,
          size: context.r(24),
        ),
      ),
    );
  }

  Widget _gradientOverlay() {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withValues(alpha: 0.55),
          ],
          stops: const [0.5, 1.0],
        ),
      ),
    );
  }

  Widget _verifiedBadge(BuildContext context) {
    return Positioned(
      top: context.w(12),
      left: context.w(12),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(10),
          vertical: context.h(6),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(context.r(20)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.verified,
              size: context.r(14),
              color: Colors.amber.shade700,
            ),
            SizedBox(width: context.xs),
            CustomText(
              text: 'Verified',
              fontSize: context.sp(11),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ],
        ),
      ),
    );
  }

  Widget _favoriteButton(BuildContext context) {
    return Positioned(
      top: context.w(12),
      right: context.w(12),
      child: GestureDetector(
        onTap: onFavoriteTap,
        child: Container(
          padding: EdgeInsets.all(context.sm),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            size: context.r(18),
            color: isFavorite ? Colors.red : Colors.black54,
          ),
        ),
      ),
    );
  }

  Widget _priceAndTitle(BuildContext context) {
    return Positioned(
      left: context.md,
      right: context.md,
      bottom: context.h(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: price,
            color: Colors.white,
            fontSize: context.sp(20),
            fontWeight: FontWeight.bold,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: context.xs),
          CustomText(
            text: location,
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: context.sp(13),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
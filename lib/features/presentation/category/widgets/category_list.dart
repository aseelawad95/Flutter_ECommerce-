import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/category/bloc/category_cubit.dart';

class CategoryList extends StatefulWidget {
  const CategoryList({super.key});

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  @override
  void initState() {
    super.initState();
    context.read<CategoryCubit>().getAllCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: context.md),
        _header(context),
        SizedBox(height: context.md),
        BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, state) {
            if (state is CategoryLoading) {
              return _placeholder(context, const CircularProgressIndicator());
            }

            if (state is CategoryError) {
              return _placeholder(
                context,
                _message(context, state.message, color: Colors.red),
              );
            }

            if (state is! CategoryLoaded) return const SizedBox.shrink();

            final categories = state.categories;

            if (categories.isEmpty) {
              return _placeholder(
                context,
                _message(context, "No categories found"),
              );
            }

            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: categories
                    .map(
                      (category) => Padding(
                        padding: EdgeInsets.only(right: context.w(20)),
                        child: _categoryItem(
                          context,
                          category.image,
                          category.name,
                        ),
                      ),
                    )
                    .toList(),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: "Categories",
          fontWeight: FontWeight.bold,
          fontSize: context.sp(17),
        ),
        CustomText(
          text: "View All",
          color: AppColors.primaryColor,
          fontSize: context.sp(14),
        ),
      ],
    );
  }

  Widget _placeholder(BuildContext context, Widget child) {
    return SizedBox(
      height: context.w(80),
      child: Center(child: child),
    );
  }

  Widget _message(BuildContext context, String text, {Color? color}) {
    return CustomText(
      text: text,
      color: color,
      fontSize: context.sp(14),
      textAlign: TextAlign.center,
    );
  }

  Widget _categoryItem(BuildContext context, String imageUrl, String name) {
    final size = context.w(45);

    return SizedBox(
      width: context.w(65),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(context.r(12)),
            child: Image.network(
              imageUrl,
              width: size,
              height: size,
              fit: BoxFit.cover,
              loadingBuilder: (_, child, progress) {
                if (progress == null) return child;
                return SizedBox(
                  width: size,
                  height: size,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
              errorBuilder: (_, _, _) => SizedBox(
                width: size,
                height: size,
                child: Icon(
                  CupertinoIcons.photo,
                  size: context.r(30),
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ),
          SizedBox(height: context.h(6)),
          CustomText(
            text: name,
            fontSize: context.sp(13),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
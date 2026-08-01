import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/presentation/category/bloc/category_cubit.dart';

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
    final size = MediaQuery.of(context).size;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: size.height * 0.02),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: "Categories",
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
            CustomText(text: "View All", color: AppColors.primaryColor),
          ],
        ),
        SizedBox(height: size.height * 0.02),

        BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, state) {
            if (state is CategoryLoading) {
              return const SizedBox(
                height: 80,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (state is CategoryError) {
              return SizedBox(
                height: 80,
                child: Center(
                  child: CustomText(
                    text: state.message,
                    color: Colors.red,
                  ),
                ),
              );
            }

            if (state is CategoryLoaded) {
              final categories = state.categories;

              if (categories.isEmpty) {
                return const SizedBox(
                  height: 80,
                  child: Center(child: Text("No categories found")),
                );
              }

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories
                      .map(
                        (category) => Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: _categoryData(category.image, category.name),
                        ),
                      )
                      .toList(),
                ),
              );
            }

            // CategoryInitial أو أي حالة تانية
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Widget _categoryData(String imageUrl, String text) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            imageUrl,
            width: 45,
            height: 45,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return const SizedBox(
                width: 45,
                height: 45,
                child: Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                CupertinoIcons.photo,
                size: 30,
                color: AppColors.primaryColor,
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        CustomText(text: text, fontSize: 13),
      ],
    );
  }
}
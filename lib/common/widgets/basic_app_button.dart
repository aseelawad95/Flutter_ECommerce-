import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/button/button_cubit.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';


class BasicAppButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final double ? height;
  final double ? width;
  const BasicAppButton({
    required this.onPressed,
    this.title = '',
    this.height,
    this.width,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ButtonCubit,ButtonState>(
      builder: (context, state) {
        if (state is ButtonLoadingState){
          return _loading(context);
        }
        return _initial(context);
      },
    );
  }

  Widget _loading(BuildContext context) {
    return ElevatedButton(
      onPressed: null,
      style: ElevatedButton.styleFrom(
        disabledBackgroundColor: Colors.grey,
        minimumSize: Size(
          width ?? MediaQuery.of(context).size.width,
          height ?? 60
        ),
      ),
      child: const CircularProgressIndicator(color: Colors.white,)
    );
  }

  Widget _initial(BuildContext context) {
    return Container(
      decoration: BoxDecoration(      
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withOpacity(0.5),
            offset: const Offset(0, 5),
            blurRadius: 17,
          )
        ]
      ),
      child: ElevatedButton(      
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          minimumSize: Size(
            width ?? MediaQuery.of(context).size.width,
            height ?? 60
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              text:   title,
              color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 15,
             ),
             SizedBox(width: 5,),
             Icon(CupertinoIcons.arrow_right,
             color: Colors.white,
             )
          ],
        )
      ),
    );
  }
}
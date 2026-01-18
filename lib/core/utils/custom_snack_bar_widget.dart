import 'package:flutter/material.dart';
import 'package:tentwentytask/core/constants/colors.dart';




showCustomSnackBar({ context, message, status}) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Directionality(
        textDirection: TextDirection.ltr,
        child: Text(
          '$message',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(color:AppColors. whiteColor),
        ),
      ),
      backgroundColor: status == "error" ? AppColors.redColor: AppColors.secondaryColor,
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:tentwentytask/core/constants/colors.dart';

class CustomButtonWidget extends StatefulWidget {
  final Function()? onTap;
  final String? title;
  final double? width;
  final double? height;
  final bool? deleteButton;
  final IconData? prefixIcon;
  final Color? prefixIconColor;
  final bool? hideTitle;
  final bool? isLoading;
  final bool? isPill;
  final IconData? buttonIcon;
  final Color? color; 

  const CustomButtonWidget({
    super.key,
    this.hideTitle,
    this.onTap,
    this.height,
    this.title,
    this.width,
    this.deleteButton,
    this.prefixIcon,
    this.prefixIconColor,
    this.isLoading = false,
    this.isPill,
    this.buttonIcon,
    this.color, // ✅ accept external color
  });

  @override
  State<CustomButtonWidget> createState() => _CustomButtonWidgetState();
}

class _CustomButtonWidgetState extends State<CustomButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.isLoading! ? null : widget.onTap,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: widget.color,
          border: Border.all(color: AppColors.secondaryColor, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: widget.isLoading!
            ? Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.prefixIcon != null)
                    Icon(
                      widget.prefixIcon,
                      color: AppColors.whiteColor,
                      size: 30,
                    ),
                  SizedBox(width: 5),

                  Text(
                    '${widget.title}',
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

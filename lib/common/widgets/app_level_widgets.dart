import 'package:flutter/material.dart';
import 'package:todo_app/core/constants/colors.dart';

class AppPrimaryButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final double height;
  final double borderRadius;
  final TextStyle? textStyle;
  final Widget? child;
  final bool disabledButton;
  final bool isLoading;
  final Color? backgroundColor;
  final List<Color>? gradientColors;

  const AppPrimaryButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.height = 50,
    this.borderRadius = 10,
    this.textStyle,
    this.child,
    this.disabledButton = false,
    this.isLoading = false,
    this.backgroundColor,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = disabledButton || onPressed == null || isLoading;

    final List<Color> defaultGradient =
        gradientColors ?? AppColors.primaryGradientColors;

    return SizedBox(
      width: double.infinity,
      height: height,
      child: Container(
        decoration: BoxDecoration(
          gradient: backgroundColor == null
              ? (isDisabled
                  ? LinearGradient(
                      colors: [Colors.grey.shade400, Colors.grey.shade500],
                    )
                  : LinearGradient(
                      colors: defaultGradient,
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ))
              : null,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: isDisabled
                  ? Colors.transparent
                  : defaultGradient.first.withOpacity(0.35),
              blurRadius: isDisabled ? 0 : 10,
              offset: isDisabled ? Offset.zero : const Offset(0, 4),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: isDisabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : (child ??
                  Text(
                    title,
                    style: textStyle ??
                        const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                          fontSize: 16,
                        ),
                  )),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:todo_app/core/constants/colors.dart';

class GradientAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;

  final IconData? actionIcon;
  final VoidCallback? onActionTap;

  const GradientAppBar({
    super.key,
    required this.title,
    this.onBack,
    this.actionIcon,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primary.withOpacity(0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),

      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),

          child: Stack(
            alignment: Alignment.center,

            children: [
           
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),

              
              if (onBack != null)
                Align(
                  alignment: Alignment.centerLeft,

                  child: InkWell(
                    onTap: onBack,

                    borderRadius: BorderRadius.circular(50),

                    child: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),

           
              if (actionIcon != null)
                Align(
                  alignment: Alignment.centerRight,

                  child: InkWell(
                    onTap: onActionTap,

                    borderRadius: BorderRadius.circular(50),

                    child: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),

                      child: Icon(actionIcon, color: Colors.white, size: 22),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}

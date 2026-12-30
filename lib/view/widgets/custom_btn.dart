
import 'package:material_ui/material_ui.dart';
import 'package:swift_plate/domain/constants/app_colors.dart';

class CustomBtn extends StatelessWidget {
  final double mWidth;
  final double mHeight;
  final String text;
  final VoidCallback onTap;
  const new({
    super.key,
    required this.mWidth,
    required this.mHeight,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: mWidth,
        height: mHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.buttonBgColor,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}

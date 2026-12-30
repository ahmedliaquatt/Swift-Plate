import 'package:material_ui/material_ui.dart';

class UiHelper {
  static Text customText({
    required String text,
    required double fontSize,
    FontWeight? fontWeight,
    Color color = Colors.black,
    TextAlign? textAlign
  }) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}

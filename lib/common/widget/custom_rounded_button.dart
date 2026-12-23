import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:url_launcher/link.dart';

/// Pass [onPressed] for an action, or [uri] for a real web link that supports
/// opening in a new tab and copying the address.
class CustomRoundedButton extends StatelessWidget {
  const CustomRoundedButton({
    super.key,
    required this.title,
    this.onPressed,
    this.uri,
    this.prefixIcon,
    this.suffixIcon,
    this.color,
    this.textColor = AppColors.textColor,
    this.iconColor,
    this.horizontalPadding = 26,
    this.verticalPadding = 18,
    this.fontSize = 18,
    this.fontWeight = FontWeight.w500,
  }) : assert(
         (onPressed == null) != (uri == null),
         'Pass either onPressed or uri',
       );

  final String title;
  final VoidCallback? onPressed;
  final Uri? uri;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Color? color;
  final Color textColor;
  final Color? iconColor;
  final double horizontalPadding;
  final double verticalPadding;
  final double fontSize;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    final link = uri;
    if (link == null) return _buildButton(onPressed);

    return Link(
      uri: link,
      // Mail, call and Viber links open an app, so they need no new tab.
      target: link.scheme.startsWith('http')
          ? LinkTarget.blank
          : LinkTarget.self,
      builder: (context, followLink) => _buildButton(followLink),
    );
  }

  Widget _buildButton(VoidCallback? onTap) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        backgroundColor: color,
        foregroundColor: textColor,
        minimumSize: const Size(0, 44),
        shape: const StadiumBorder(),
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          if (prefixIcon != null)
            Icon(prefixIcon, size: fontSize + 6, color: iconColor ?? textColor),
          Flexible(
            child: Text(
              title,
              style: appTextStyle(
                fontSize,
                fontWeight: fontWeight,
                color: textColor,
                height: 1.2,
              ),
            ),
          ),
          if (suffixIcon != null)
            Icon(suffixIcon, size: fontSize + 3, color: iconColor ?? textColor),
        ],
      ),
    );
  }
}

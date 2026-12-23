import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/widget/custom_rounded_button.dart';

class GlobalErrorWidget extends StatelessWidget {
  const GlobalErrorWidget({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 20,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: appTextStyle(18),
            ),
            CustomRoundedButton(
              title: 'Try again',
              onPressed: onRetry,
              color: AppColors.appPrimaryColor,
              textColor: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/constant/constants.dart';

/// Portrait with four floating icons. Drawn at 500px and scaled to [height].
class PortraitWidget extends StatelessWidget {
  const PortraitWidget({super.key, required this.height});

  final double height;

  double get _scale => height / 500;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: height,
        height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: Image.asset(
                Constants.portraitImage,
                // Crops the empty space above the hair and the lower arms.
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.3),
                semanticLabel: 'Cartoon portrait of Saurav Chaulagain',
              ),
            ),
            _buildBadge(
              Icons.local_shipping_rounded,
              AppColors.appPrimaryColor,
              top: 96,
              left: 6,
            ),
            _buildBadge(
              Icons.notifications_rounded,
              AppColors.badgeYellow,
              top: 246,
              left: -12,
            ),
            _buildBadge(
              Icons.qr_code_2_rounded,
              AppColors.badgeGreen,
              top: 74,
              right: 4,
            ),
            _buildBadge(
              Icons.account_balance_wallet_rounded,
              AppColors.badgeOrange,
              top: 226,
              right: -14,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(
    IconData icon,
    Color color, {
    required double top,
    double? left,
    double? right,
  }) {
    return Positioned(
      top: top * _scale,
      left: left == null ? null : left * _scale,
      right: right == null ? null : right * _scale,
      child: Container(
        padding: EdgeInsets.all(18 * _scale),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22 * _scale),
          boxShadow: const [
            BoxShadow(
              color: AppColors.badgeShadow,
              offset: Offset(0, 12),
              blurRadius: 24,
              spreadRadius: -8,
            ),
          ],
        ),
        child: Icon(icon, size: 36 * _scale, color: color),
      ),
    );
  }
}

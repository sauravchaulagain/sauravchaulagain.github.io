import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/app_heading.dart';
import 'package:portfolio/common/widget/custom_rounded_button.dart';
import 'package:portfolio/common/widget/page_section.dart';
import 'package:portfolio/features/home/model/portfolio_model.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key, required this.portfolio});

  final PortfolioModel portfolio;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.appPrimaryColor,
      child: PageSection(
        topPadding: 120,
        bottomPadding: 36,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppHeading(
              portfolio.contactTitle,
              style: appHeadingStyle(
                context.fluid(40, 5.6, 80),
                color: AppColors.white,
                height: 1.02,
              ),
            ),
            const SizedBox(height: 40),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final email in portfolio.emails)
                  _buildContactButton(
                    context,
                    title: email,
                    uri: portfolio.emailUri(email),
                    icon: Icons.mail_rounded,
                  ),
                _buildContactButton(
                  context,
                  title: portfolio.phone,
                  uri: portfolio.callUri,
                  icon: Icons.call_rounded,
                ),
                _buildContactButton(
                  context,
                  title: 'WhatsApp',
                  uri: portfolio.whatsAppUri,
                  icon: Icons.chat_rounded,
                ),
                _buildContactButton(
                  context,
                  title: 'Viber',
                  uri: portfolio.viberUri,
                  icon: Icons.phone_in_talk_rounded,
                ),
              ],
            ),
            const SizedBox(height: 112),
            Row(
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  size: 22,
                  color: AppColors.white,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    portfolio.location,
                    style: appTextStyle(17, color: AppColors.white),
                  ),
                ),
                CustomRoundedButton(
                  title: 'LinkedIn',
                  uri: portfolio.linkedInUri,
                  suffixIcon: Icons.arrow_outward_rounded,
                  textColor: AppColors.white,
                  horizontalPadding: 12,
                  verticalPadding: 12,
                  fontSize: 17,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactButton(
    BuildContext context, {
    required String title,
    required Uri uri,
    required IconData icon,
  }) {
    return CustomRoundedButton(
      title: title,
      uri: uri,
      prefixIcon: icon,
      color: AppColors.white,
      iconColor: AppColors.appPrimaryColor,
      horizontalPadding: 28,
      verticalPadding: 22,
      fontSize: context.fluid(16, 1.6, 20),
      fontWeight: FontWeight.w600,
    );
  }
}

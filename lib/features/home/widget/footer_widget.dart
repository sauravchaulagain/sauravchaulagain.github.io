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
    final buttons = [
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
      _buildContactButton(
        context,
        title: 'LinkedIn',
        uri: portfolio.linkedInUri,
        icon: Icons.link_rounded,
      ),
    ];

    return ColoredBox(
      color: AppColors.appPrimaryColor,
      child: PageSection(
        topPadding: context.sectionSpacing,
        bottomPadding: context.sectionSpacing,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppHeading(
              portfolio.contactTitle,
              style: appHeadingStyle(
                context.fluid(34, 5.6, 80),
                color: AppColors.white,
                height: 1.02,
              ),
            ),
            SizedBox(height: context.fluid(28, 3, 40)),
            if (context.isTabletUp)
              Wrap(spacing: 12, runSpacing: 12, children: buttons)
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: buttons,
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
      horizontalPadding: 24,
      verticalPadding: 20,
      fontSize: context.fluid(16, 1.4, 18),
      fontWeight: FontWeight.w600,
    );
  }
}

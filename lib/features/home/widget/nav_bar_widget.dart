import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/enum/home_section_enum.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/custom_rounded_button.dart';
import 'package:portfolio/common/widget/page_section.dart';
import 'package:portfolio/features/home/model/portfolio_model.dart';

class NavBarWidget extends StatelessWidget {
  const NavBarWidget({
    super.key,
    required this.portfolio,
    required this.onNameTap,
    required this.onSectionTap,
  });

  final PortfolioModel portfolio;
  final VoidCallback onNameTap;
  final ValueChanged<HomeSectionEnum> onSectionTap;

  @override
  Widget build(BuildContext context) {
    return PageSection(
      topPadding: 14,
      bottomPadding: 14,
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: CustomRoundedButton(
                title: portfolio.name,
                onPressed: onNameTap,
                horizontalPadding: 0,
                verticalPadding: 12,
                fontSize: context.isTabletUp ? 19 : 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (context.isTabletUp) ...[
            for (final section in HomeSectionEnum.values)
              CustomRoundedButton(
                title: section.title,
                onPressed: () => onSectionTap(section),
                horizontalPadding: context.isDesktop ? 14 : 10,
                verticalPadding: 12,
                fontSize: 17,
              ),
            const SizedBox(width: 14),
          ],
          CustomRoundedButton(
            title: 'Email me',
            uri: portfolio.emailUri(portfolio.emails.first),
            color: AppColors.textColor,
            textColor: AppColors.white,
            horizontalPadding: context.isTabletUp ? 22 : 16,
            verticalPadding: 14,
            fontSize: context.isTabletUp ? 17 : 15,
          ),
          if (!context.isTabletUp)
            PopupMenuButton<HomeSectionEnum>(
              tooltip: 'Menu',
              icon: const Icon(
                Icons.menu_rounded,
                color: AppColors.textColor,
              ),
              color: AppColors.white,
              position: PopupMenuPosition.under,
              onSelected: onSectionTap,
              itemBuilder: (context) => [
                for (final section in HomeSectionEnum.values)
                  PopupMenuItem(
                    value: section,
                    child: Text(section.title, style: appTextStyle(17)),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

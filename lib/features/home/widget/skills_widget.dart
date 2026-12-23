import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/app/app_dimension.dart';
import 'package:portfolio/common/enum/home_section_enum.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/app_heading.dart';
import 'package:portfolio/common/widget/equal_height_grid.dart';
import 'package:portfolio/common/widget/page_section.dart';
import 'package:portfolio/features/home/model/icon_item_model.dart';

class SkillsWidget extends StatelessWidget {
  const SkillsWidget({
    super.key,
    required this.skills,
    required this.education,
  });

  final List<IconItemModel> skills;
  final List<IconItemModel> education;

  @override
  Widget build(BuildContext context) {
    final skillColumns = context.isDesktop
        ? 3
        : context.isTabletUp
        ? 2
        : 1;

    return ColoredBox(
      color: AppColors.sectionBackground,
      child: PageSection(
        topPadding: context.sectionSpacing,
        bottomPadding: context.sectionSpacing,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppHeading(HomeSectionEnum.skills.title),
            const SizedBox(height: 28),
            _buildGrid(skills, columns: skillColumns),
            const SizedBox(height: 56),
            AppHeading('Education', style: appHeadingStyle(32)),
            const SizedBox(height: 20),
            _buildGrid(education, columns: context.isDesktop ? 3 : 1),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(List<IconItemModel> items, {required int columns}) {
    return EqualHeightGrid(
      columns: columns,
      spacing: AppDimension.tileSpacing,
      children: [
        for (final item in items)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(
                AppDimension.tileBorderRadius,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 14,
              children: [
                Icon(item.icon, size: 28, color: AppColors.appPrimaryColor),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppHeading(
                        item.title,
                        level: 3,
                        style: appTextStyle(17, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        item.description,
                        style: appTextStyle(16, color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

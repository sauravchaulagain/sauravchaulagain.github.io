import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/enum/home_section_enum.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/app_heading.dart';
import 'package:portfolio/common/widget/equal_height_grid.dart';
import 'package:portfolio/common/widget/page_section.dart';
import 'package:portfolio/features/home/model/stat_model.dart';

class AboutWidget extends StatelessWidget {
  const AboutWidget({super.key, required this.about, required this.stats});

  final String about;
  final List<StatModel> stats;

  @override
  Widget build(BuildContext context) {
    return PageSection(
      topPadding: context.sectionSpacing,
      child: context.isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 96,
              children: [
                Expanded(flex: 7, child: _buildAbout(context)),
                Expanded(flex: 5, child: _buildStats(columns: 1)),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 36,
              children: [
                _buildAbout(context),
                _buildStats(columns: context.isTabletUp ? 3 : 1),
              ],
            ),
    );
  }

  Widget _buildAbout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.fluid(16, 2, 28),
      children: [
        AppHeading(HomeSectionEnum.about.title),
        Text(about, style: appTextStyle(context.fluid(17, 1.5, 21))),
      ],
    );
  }

  Widget _buildStats({required int columns}) {
    return EqualHeightGrid(
      columns: columns,
      spacing: 24,
      children: [
        for (final stat in stats)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stat.value,
                style: appHeadingStyle(
                  36,
                  color: AppColors.appPrimaryColor,
                  height: 1.2,
                ),
              ),
              Text(
                stat.label,
                style: appTextStyle(17, color: AppColors.textMuted),
              ),
            ],
          ),
      ],
    );
  }
}

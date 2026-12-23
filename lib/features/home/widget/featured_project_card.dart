import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/hover_card.dart';
import 'package:portfolio/features/home/model/project_model.dart';
import 'package:portfolio/features/home/widget/project_detail_widget.dart';

/// Full-width card with the features listed beside the project details.
class FeaturedProjectCard extends StatelessWidget {
  const FeaturedProjectCard({
    super.key,
    required this.project,
    this.isReversed = false,
  });

  final ProjectModel project;
  final bool isReversed;

  @override
  Widget build(BuildContext context) {
    final detail = ProjectDetailWidget(
      project: project,
      titleSize: context.fluid(26, 2.9, 40),
    );
    final columns = [
      Expanded(flex: 11, child: detail),
      Expanded(flex: 9, child: _buildFeatures()),
    ];

    return HoverCard(
      color: project.backgroundColor,
      padding: context.fluid(20, 4.4, 64),
      child: context.isTabletUp
          ? Row(
              spacing: context.fluid(32, 5, 72),
              children: isReversed ? columns.reversed.toList() : columns,
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24,
              children: [detail, _buildFeatures()],
            ),
    );
  }

  Widget _buildFeatures() {
    return Column(
      spacing: 12,
      children: [
        for (final feature in project.features)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              spacing: 14,
              children: [
                Icon(feature.icon, size: 28, color: project.accentColor),
                Expanded(
                  child: Text(
                    feature.title,
                    style: appTextStyle(
                      17,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

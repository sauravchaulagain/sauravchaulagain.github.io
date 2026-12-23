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
      titleSize: context.fluid(28, 2.9, 40),
    );
    final columns = [
      Expanded(flex: 11, child: detail),
      Expanded(flex: 9, child: _buildFeatures()),
    ];

    return HoverCard(
      color: project.backgroundColor,
      padding: context.fluid(28, 4.6, 64),
      child: context.isDesktop
          ? Row(
              spacing: 72,
              children: isReversed ? columns.reversed.toList() : columns,
            )
          : Column(spacing: 36, children: [detail, _buildFeatures()]),
    );
  }

  Widget _buildFeatures() {
    return Column(
      spacing: 14,
      children: [
        for (final feature in project.features)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              spacing: 18,
              children: [
                Icon(feature.icon, size: 34, color: project.accentColor),
                Expanded(
                  child: Text(
                    feature.title,
                    style: appTextStyle(
                      19,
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

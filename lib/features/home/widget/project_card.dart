import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/hover_card.dart';
import 'package:portfolio/features/home/model/project_model.dart';
import 'package:portfolio/features/home/widget/project_detail_widget.dart';

/// Half-width card with the features as chips along the bottom.
class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});

  final ProjectModel project;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      color: project.backgroundColor,
      padding: context.fluid(20, 3.2, 44),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 24,
        children: [
          ProjectDetailWidget(
            project: project,
            titleSize: context.fluid(26, 2.2, 30),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final feature in project.features)
                Container(
                  padding: const EdgeInsets.fromLTRB(11, 8, 14, 8),
                  decoration: const ShapeDecoration(
                    color: AppColors.white,
                    shape: StadiumBorder(),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8,
                    children: [
                      Icon(feature.icon, size: 20, color: project.accentColor),
                      Flexible(
                        child: Text(
                          feature.title,
                          style: appTextStyle(15, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

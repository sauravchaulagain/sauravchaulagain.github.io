import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_dimension.dart';
import 'package:portfolio/common/enum/home_section_enum.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/app_heading.dart';
import 'package:portfolio/common/widget/equal_height_grid.dart';
import 'package:portfolio/common/widget/page_section.dart';
import 'package:portfolio/features/home/model/project_model.dart';
import 'package:portfolio/features/home/widget/featured_project_card.dart';
import 'package:portfolio/features/home/widget/project_card.dart';

class WorkWidget extends StatelessWidget {
  const WorkWidget({super.key, required this.projects});

  final List<ProjectModel> projects;

  @override
  Widget build(BuildContext context) {
    final featured = projects.where((e) => e.isFeatured).toList();
    final others = projects.where((e) => !e.isFeatured);

    return PageSection(
      topPadding: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppDimension.cardSpacing,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: AppHeading(HomeSectionEnum.work.title),
          ),
          for (final (index, project) in featured.indexed)
            FeaturedProjectCard(project: project, isReversed: index.isOdd),
          EqualHeightGrid(
            columns: context.isDesktop ? 2 : 1,
            spacing: AppDimension.cardSpacing,
            children: [
              for (final project in others) ProjectCard(project: project),
            ],
          ),
        ],
      ),
    );
  }
}

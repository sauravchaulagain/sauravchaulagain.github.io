import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/app_heading.dart';
import 'package:portfolio/features/home/model/project_model.dart';

/// The icon, title, company and description used by both project cards.
class ProjectDetailWidget extends StatelessWidget {
  const ProjectDetailWidget({
    super.key,
    required this.project,
    required this.titleSize,
  });

  final ProjectModel project;
  final double titleSize;

  @override
  Widget build(BuildContext context) {
    final textColor = project.isDark ? AppColors.white : AppColors.textColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          project.icon,
          size: context.fluid(48, 4.8, 68),
          color: project.isDark ? AppColors.white : project.accentColor,
        ),
        const SizedBox(height: 16),
        AppHeading(
          project.title,
          level: 3,
          style: appHeadingStyle(titleSize, color: textColor),
        ),
        const SizedBox(height: 10),
        Text(
          project.company,
          style: appTextStyle(
            18,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            project.description,
            style: appTextStyle(17, color: project.descriptionColor),
          ),
        ),
      ],
    );
  }
}

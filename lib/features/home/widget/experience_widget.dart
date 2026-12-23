import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/common/enum/home_section_enum.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/app_heading.dart';
import 'package:portfolio/common/widget/page_section.dart';
import 'package:portfolio/features/home/model/job_model.dart';

class ExperienceWidget extends StatelessWidget {
  const ExperienceWidget({super.key, required this.jobs});

  final List<JobModel> jobs;

  @override
  Widget build(BuildContext context) {
    return PageSection(
      topPadding: 128,
      bottomPadding: 128,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeading(HomeSectionEnum.experience.title),
          const SizedBox(height: 40),
          for (final job in jobs)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: _buildJob(context, job),
            ),
        ],
      ),
    );
  }

  Widget _buildJob(BuildContext context, JobModel job) {
    final period = Text(
      job.period,
      style: appTextStyle(18, color: AppColors.textMuted),
    );
    final role = Text(
      job.role,
      style: appTextStyle(18, fontWeight: FontWeight.w600),
    );
    final company = Text(job.company, style: appTextStyle(18));

    if (!context.isTabletUp) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [period, role, company],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 32,
      children: [
        SizedBox(width: 220, child: period),
        Expanded(child: role),
        SizedBox(width: 220, child: company),
      ],
    );
  }
}

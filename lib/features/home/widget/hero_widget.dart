import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';
import 'package:portfolio/app/app_dimension.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';
import 'package:portfolio/common/widget/app_heading.dart';
import 'package:portfolio/common/widget/custom_rounded_button.dart';
import 'package:portfolio/features/home/model/portfolio_model.dart';
import 'package:portfolio/features/home/widget/portrait_widget.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({
    super.key,
    required this.portfolio,
    required this.onSeeWork,
  });

  final PortfolioModel portfolio;
  final VoidCallback onSeeWork;

  @override
  Widget build(BuildContext context) {
    final sidePadding = context.fluid(24, 5.4, 78);

    return Center(
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: AppDimension.heroMaxWidth),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.heroBackground,
            borderRadius: BorderRadius.circular(36),
          ),
          padding: EdgeInsets.fromLTRB(
            sidePadding,
            context.isDesktop ? 64 : 40,
            sidePadding,
            0,
          ),
          child: context.isDesktop
              ? Row(
                  spacing: 48,
                  children: [
                    Expanded(flex: 6, child: _buildText(context)),
                    const Expanded(flex: 5, child: PortraitWidget(height: 500)),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildText(context),
                    const PortraitWidget(height: 340),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildText(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.isDesktop ? 64 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeading(
            portfolio.headline,
            level: 1,
            style: appHeadingStyle(context.fluid(42, 5.2, 74), height: 1.03),
          ),
          const SizedBox(height: 24),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              portfolio.intro,
              style: appTextStyle(20, color: AppColors.heroText, height: 1.5),
            ),
          ),
          const SizedBox(height: 34),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              CustomRoundedButton(
                title: 'See my work',
                onPressed: onSeeWork,
                suffixIcon: Icons.arrow_downward_rounded,
                color: AppColors.appPrimaryColor,
                textColor: AppColors.white,
              ),
              CustomRoundedButton(
                title: 'View CV',
                uri: portfolio.cvUri,
                suffixIcon: Icons.description_rounded,
                color: AppColors.white,
              ),
              CustomRoundedButton(
                title: 'LinkedIn',
                uri: portfolio.linkedInUri,
                suffixIcon: Icons.arrow_outward_rounded,
                horizontalPadding: 16,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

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
    final sidePadding = context.fluid(20, 5.4, 78);

    return Center(
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: AppDimension.heroMaxWidth),
        padding: EdgeInsets.fromLTRB(
          context.edgeSpacing,
          8,
          context.edgeSpacing,
          0,
        ),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.heroBackground,
            borderRadius: BorderRadius.circular(36),
          ),
          padding: EdgeInsets.fromLTRB(
            sidePadding,
            context.fluid(32, 5, 64),
            sidePadding,
            0,
          ),
          child: context.isTabletUp
              ? Row(
                  // Keeps the portrait on the bottom edge of the card.
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: context.fluid(24, 3.4, 48),
                  children: [
                    Expanded(flex: 6, child: _buildText(context)),
                    Expanded(
                      flex: 5,
                      child: PortraitWidget(
                        height: context.fluid(340, 38, 500),
                      ),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildText(context),
                    PortraitWidget(height: context.fluid(270, 80, 360)),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildText(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: context.isTabletUp ? context.fluid(40, 5.6, 80) : 28,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeading(
            portfolio.headline,
            level: 1,
            style: appHeadingStyle(
              context.isTabletUp
                  ? context.fluid(40, 5.2, 74)
                  : context.fluid(30, 9.4, 46),
              height: 1.05,
            ),
          ),
          SizedBox(height: context.fluid(16, 1.8, 24)),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Text(
              portfolio.intro,
              style: appTextStyle(
                context.fluid(17, 1.5, 20),
                color: AppColors.heroText,
                height: 1.5,
              ),
            ),
          ),
          SizedBox(height: context.fluid(24, 2.5, 34)),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              CustomRoundedButton(
                title: 'See my work',
                onPressed: onSeeWork,
                suffixIcon: Icons.arrow_downward_rounded,
                color: AppColors.appPrimaryColor,
                textColor: AppColors.white,
                horizontalPadding: context.isTabletUp ? 26 : 18,
                fontSize: context.isTabletUp ? 18 : 16,
              ),
              CustomRoundedButton(
                title: 'LinkedIn',
                uri: portfolio.linkedInUri,
                suffixIcon: Icons.arrow_outward_rounded,
                horizontalPadding: context.isTabletUp ? 16 : 8,
                fontSize: context.isTabletUp ? 18 : 16,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:portfolio/common/enum/home_section_enum.dart';
import 'package:portfolio/features/home/model/portfolio_model.dart';
import 'package:portfolio/features/home/widget/about_widget.dart';
import 'package:portfolio/features/home/widget/experience_widget.dart';
import 'package:portfolio/features/home/widget/footer_widget.dart';
import 'package:portfolio/features/home/widget/hero_widget.dart';
import 'package:portfolio/features/home/widget/nav_bar_widget.dart';
import 'package:portfolio/features/home/widget/skills_widget.dart';
import 'package:portfolio/features/home/widget/work_widget.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key, required this.portfolio});

  final PortfolioModel portfolio;

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  final GlobalKey _topKey = GlobalKey();
  final Map<HomeSectionEnum, GlobalKey> _sectionKeys = {
    for (final section in HomeSectionEnum.values) section: GlobalKey(),
  };

  void _scrollTo(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToSection(HomeSectionEnum section) =>
      _scrollTo(_sectionKeys[section]!);

  @override
  Widget build(BuildContext context) {
    final portfolio = widget.portfolio;

    return Column(
      children: [
        NavBarWidget(
          portfolio: portfolio,
          onNameTap: () => _scrollTo(_topKey),
          onSectionTap: _scrollToSection,
        ),
        Expanded(
          child: SelectionArea(
            child: SingleChildScrollView(
              primary: true,
              child: Column(
                children: [
                  HeroWidget(
                    key: _topKey,
                    portfolio: portfolio,
                    onSeeWork: () => _scrollToSection(HomeSectionEnum.work),
                  ),
                  AboutWidget(
                    key: _sectionKeys[HomeSectionEnum.about],
                    about: portfolio.about,
                    stats: portfolio.stats,
                  ),
                  WorkWidget(
                    key: _sectionKeys[HomeSectionEnum.work],
                    projects: portfolio.projects,
                  ),
                  ExperienceWidget(
                    key: _sectionKeys[HomeSectionEnum.experience],
                    jobs: portfolio.jobs,
                  ),
                  SkillsWidget(
                    key: _sectionKeys[HomeSectionEnum.skills],
                    skills: portfolio.skills,
                    education: portfolio.education,
                  ),
                  FooterWidget(portfolio: portfolio),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

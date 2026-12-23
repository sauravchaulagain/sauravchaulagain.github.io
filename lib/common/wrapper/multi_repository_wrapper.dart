import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/home/resources/portfolio_repository.dart';

class MultiRepositoryWrapper extends StatelessWidget {
  const MultiRepositoryWrapper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<PortfolioRepository>(
          create: (context) => PortfolioRepository(),
        ),
      ],
      child: child,
    );
  }
}

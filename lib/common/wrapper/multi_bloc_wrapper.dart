import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/home/cubit/portfolio_cubit.dart';
import 'package:portfolio/features/home/resources/portfolio_repository.dart';

class MultiBlocWrapper extends StatelessWidget {
  const MultiBlocWrapper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PortfolioCubit>(
          create: (context) => PortfolioCubit(
            portfolioRepository: RepositoryProvider.of<PortfolioRepository>(
              context,
            ),
          )..fetchPortfolio(),
        ),
      ],
      child: child,
    );
  }
}

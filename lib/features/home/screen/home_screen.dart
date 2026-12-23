import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/common/constant/common_error.dart';
import 'package:portfolio/common/constant/common_state.dart';
import 'package:portfolio/common/constant/common_state_success.dart';
import 'package:portfolio/common/widget/global_error_widget.dart';
import 'package:portfolio/features/home/cubit/portfolio_cubit.dart';
import 'package:portfolio/features/home/model/portfolio_model.dart';
import 'package:portfolio/features/home/widget/home_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<PortfolioCubit, CommonState>(
          builder: (context, state) {
            if (state is CommonStateSuccess<PortfolioModel>) {
              return HomeWidget(portfolio: state.data);
            }

            if (state is CommonError) {
              return GlobalErrorWidget(
                message: "The page didn't load. Check your connection.",
                onRetry: context.read<PortfolioCubit>().fetchPortfolio,
              );
            }

            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}

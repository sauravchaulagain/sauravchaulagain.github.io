import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio/common/constant/common_error.dart';
import 'package:portfolio/common/constant/common_loading.dart';
import 'package:portfolio/common/constant/common_state.dart';
import 'package:portfolio/common/constant/common_state_success.dart';
import 'package:portfolio/common/enum/status_enum.dart';
import 'package:portfolio/features/home/model/portfolio_model.dart';
import 'package:portfolio/features/home/resources/portfolio_repository.dart';

class PortfolioCubit extends Cubit<CommonState> {
  PortfolioCubit({required this.portfolioRepository})
    : super(const CommonLoading());

  final PortfolioRepository portfolioRepository;

  Future<void> fetchPortfolio() async {
    emit(const CommonLoading());

    final response = await portfolioRepository.fetchPortfolio();
    final data = response.data;

    if (response.status == Status.success && data != null) {
      emit(CommonStateSuccess<PortfolioModel>(data: data));
    } else {
      emit(CommonError(message: response.message ?? 'Unknown error'));
    }
  }
}

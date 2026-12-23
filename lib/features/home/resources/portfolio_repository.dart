import 'package:portfolio/common/http/response.dart';
import 'package:portfolio/features/home/model/portfolio_model.dart';
import 'package:portfolio/features/home/resources/portfolio_data_provider.dart';

class PortfolioRepository {
  final PortfolioDataProvider _dataProvider = PortfolioDataProvider();

  Future<DataResponse<PortfolioModel>> fetchPortfolio() async {
    try {
      final response = await _dataProvider.fetchPortfolio();

      return DataResponse.success(PortfolioModel.fromJson(response));
    } catch (e) {
      return DataResponse.error(e.toString());
    }
  }
}

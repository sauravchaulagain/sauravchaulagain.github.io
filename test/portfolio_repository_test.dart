import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/common/enum/status_enum.dart';
import 'package:portfolio/features/home/resources/portfolio_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Catches a typo, a missing field or an unknown icon in portfolio.json.
  test('portfolio.json parses into the models', () async {
    final response = await PortfolioRepository().fetchPortfolio();

    expect(response.status, Status.success, reason: response.message);
    expect(response.data!.projects, isNotEmpty);
    expect(response.data!.skills, isNotEmpty);
    expect(response.data!.callUri.toString(), 'tel:+9779866556708');
    expect(
      response.data!.whatsAppUri.toString(),
      'https://wa.me/9779866556708',
    );
    expect(
      response.data!.viberUri.toString(),
      'viber://chat?number=%2B9779866556708',
    );
  });
}

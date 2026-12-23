import 'package:material_ui/material_ui.dart';

class IconUtils {
  /// Icon names that can be used in portfolio.json.
  static const Map<String, IconData> icons = {
    'account_balance': Icons.account_balance_rounded,
    'account_tree': Icons.account_tree_rounded,
    'api': Icons.api_rounded,
    'backpack': Icons.backpack_rounded,
    'bolt': Icons.bolt_rounded,
    'build': Icons.build_rounded,
    'chat': Icons.chat_rounded,
    'cloud': Icons.cloud_rounded,
    'code': Icons.code_rounded,
    'devices': Icons.devices_rounded,
    'dns': Icons.dns_rounded,
    'document_scanner': Icons.document_scanner_rounded,
    'fingerprint': Icons.fingerprint_rounded,
    'gavel': Icons.gavel_rounded,
    'groups': Icons.groups_rounded,
    'local_shipping': Icons.local_shipping_rounded,
    'location': Icons.location_on_rounded,
    'menu_book': Icons.menu_book_rounded,
    'notifications': Icons.notifications_rounded,
    'payments': Icons.payments_rounded,
    'phone': Icons.phone_iphone_rounded,
    'qr_code': Icons.qr_code_2_rounded,
    'school': Icons.school_rounded,
    'storage': Icons.storage_rounded,
    'ticket': Icons.confirmation_number_rounded,
    'verified_user': Icons.verified_user_rounded,
    'wallet': Icons.account_balance_wallet_rounded,
  };

  static IconData fromName(String name) =>
      icons[name] ?? (throw FormatException('Unknown icon "$name"'));
}

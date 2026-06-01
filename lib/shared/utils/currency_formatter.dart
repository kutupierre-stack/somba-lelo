import 'package:intl/intl.dart';

String formatPrice(num amount, {String currency = 'CDF'}) {
  final symbol = currency == 'USD' ? '\$' : 'FC';
  final formatter = NumberFormat('#,##0', 'fr_FR');
  return '${formatter.format(amount)} $symbol';
}

class CurrencyFormatter {
  static String format(double amount, {String symbol = r'$'}) {
    return '$symbol${amount.toStringAsFixed(2)}';
  }
}

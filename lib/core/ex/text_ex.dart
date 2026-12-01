extension StringExtension on String {
  String get phoneNumber {
    final digits = replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('0') && digits.length == 11) {
      return '0020${digits.substring(1)}';
    }
    return digits;
  }
//   String _fmt(double v) => v.toStringAsFixed(2);
  String get fmt{
    final v = double.tryParse(this) ?? 0;
    return v.toStringAsFixed(2);
  }
  String get localPhone =>
      startsWith('0020') && length == 14 ? '0${substring(4)}' : this;
}
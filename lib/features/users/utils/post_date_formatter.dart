const _monthLabels = <String>[
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String formatPostDate(String dateStr) {
  try {
    final date = DateTime.parse(dateStr);
    final month = _monthLabels[date.month - 1];
    final day = date.day.toString().padLeft(2, '0');
    return '$month $day, ${date.year}';
  } catch (_) {
    return dateStr;
  }
}

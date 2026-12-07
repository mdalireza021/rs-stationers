const _months = [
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

/// A server (UTC) time in Dhaka time, e.g. `4 Dec 2026, 5:33 PM`.
String formatDhakaDateTime(DateTime value) {
  final local = value.toUtc().add(const Duration(hours: 6));
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final period = local.hour < 12 ? 'AM' : 'PM';
  return '${local.day} ${_months[local.month - 1]} ${local.year}, '
      '$hour:$minute $period';
}

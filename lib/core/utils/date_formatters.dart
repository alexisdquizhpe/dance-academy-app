const _weekdays = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
const _months = [
  'ene',
  'feb',
  'mar',
  'abr',
  'may',
  'jun',
  'jul',
  'ago',
  'sep',
  'oct',
  'nov',
  'dic',
];

/// "Lun 7 dic · 18:00".
/// Versión manual; cuando agregues `intl` se reemplaza por DateFormat('es').
String formatShortSchedule(DateTime date) {
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  final weekday = _weekdays[date.weekday - 1];
  final month = _months[date.month - 1];
  return '$weekday ${date.day} $month · $hour:$minute';
}

/// "Mié 9 dic · 18:30 · Estudio A".
String formatSessionSchedule(DateTime startsAt, String studio) {
  return '${formatShortSchedule(startsAt)} · $studio';
}

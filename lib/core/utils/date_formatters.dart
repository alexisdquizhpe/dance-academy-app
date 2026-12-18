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

/// "Mié 9 dic · 18:30 · Estudio A".
/// Versión manual; cuando agregues `intl` se reemplaza por DateFormat('es').
String formatSessionSchedule(DateTime startsAt, String studio) {
  final hour = startsAt.hour.toString().padLeft(2, '0');
  final minute = startsAt.minute.toString().padLeft(2, '0');
  final weekday = _weekdays[startsAt.weekday - 1];
  final month = _months[startsAt.month - 1];
  return '$weekday ${startsAt.day} $month · $hour:$minute · $studio';
}

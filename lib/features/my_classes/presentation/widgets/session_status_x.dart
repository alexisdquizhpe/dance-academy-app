import 'package:dance_app/core/themes/theme.dart';
import 'package:dance_app/core/widgets/status_tag.dart';
import 'package:dance_app/features/my_classes/domain/entity/session.dart';

extension SessionStatusX on SessionStatus {
  /// Tag visual que corresponde a cada estado de la sesión.
  StatusTag get tag => switch (this) {
    SessionStatus.enrolled => const StatusTag.success('Inscrita'),
    SessionStatus.full => const StatusTag.warning('Completa'),
    SessionStatus.available => const StatusTag(
      label: 'Disponible',
      background: AppColors.lavender,
      foreground: AppColors.violet,
    ),
  };
}

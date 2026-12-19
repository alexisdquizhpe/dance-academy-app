import 'package:dance_app/app/router/app_routes.dart';
import 'package:dance_app/core/themes/app_colors.dart';
import 'package:dance_app/core/widgets/widgets.dart';
import 'package:dance_app/features/courses/domain/entities/course_detail.dart';
import 'package:dance_app/features/courses/domain/repositories/course_repository.dart';
import 'package:dance_app/features/enrollment/domain/repositories/enrollment_repository.dart';
import 'package:dance_app/features/enrollment/presentation/state/enrollment_review_cubit.dart';
import 'package:dance_app/features/enrollment/presentation/state/enrollment_view_state.dart';
import 'package:dance_app/features/enrollment/presentation/widget/enrollment_summary_card.dart';
import 'package:dance_app/features/enrollment/presentation/widget/seat_option_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Opciones de plazas. Cuando el backend informe los cupos libres,
/// esta lista debe salir de ahí.
const _seatOptions = [1, 2];

class EnrollmentReviewScreen extends StatelessWidget {
  const EnrollmentReviewScreen({
    super.key,
    required this.courseId,
    this.onConfirmed,
  });

  final String courseId;

  /// Se llama cuando la inscripción se confirmó. Aquí navegas al paso 2.
  final void Function(CourseDetail detail, int seats)? onConfirmed;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EnrollmentReviewCubit(
        courses: context.read<CourseRepository>(),
        enrollments: context.read<EnrollmentRepository>(),
        courseId: courseId,
      )..load(),
      child: _EnrollmentReviewView(
        courseId: courseId,
        onConfirmed: onConfirmed,
      ),
    );
  }
}

class _EnrollmentReviewView extends StatelessWidget {
  const _EnrollmentReviewView({
    required this.courseId,
    required this.onConfirmed,
  });

  final String courseId;
  final void Function(CourseDetail detail, int seats)? onConfirmed;

  void _goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.courseDetail(courseId));
    }
  }

  void _onStateChanged(BuildContext context, EnrollmentReviewState state) {
    switch (state) {
      case EnrollmentReviewConfirmed(detail: final detail, seats: final seats):
        // TODO: reemplazar por el paso 2 de 2 cuando exista el diseño.
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(content: Text('¡Inscripción confirmada!')),
          );
        onConfirmed?.call(detail, seats);
      case EnrollmentReviewReady(submitError: final message?):
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(message)));
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocConsumer<EnrollmentReviewCubit, EnrollmentReviewState>(
      listener: _onStateChanged,
      builder: (context, state) {
        final cubit = context.read<EnrollmentReviewCubit>();
        final hasError = state is EnrollmentReviewError;
        final isLoading = state is EnrollmentReviewLoading;

        final (detail, seats, isSubmitting) = switch (state) {
          EnrollmentReviewReady(
            detail: final d,
            seats: final s,
            isSubmitting: final sub,
          ) =>
            (d, s, sub),
          EnrollmentReviewConfirmed(detail: final d, seats: final s) => (
            d,
            s,
            true,
          ),
          _ => (CourseDetail.placeholder, 1, false),
        };
        final canEdit = !isLoading && !isSubmitting;

        return Scaffold(
          backgroundColor: AppColors.background,
          // El AppBar queda fuera del Skeletonizer: su título es fijo.
          appBar: AppBar(
            backgroundColor: AppColors.background,
            scrolledUnderElevation: 0,
            centerTitle: false,
            leadingWidth: 52,
            leading: AppBackButton(onPressed: () => _goBack(context)),
            title: Text(
              'RESERVA · PASO 1 DE 2',
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.6,
              ),
            ),
          ),
          body: hasError
              ? ErrorView(message: state.message, onRetry: cubit.load)
              : _ReviewContent(
                  detail: detail,
                  seats: seats,
                  isLoading: isLoading,
                  onSeatsChanged: canEdit ? cubit.selectSeats : null,
                ),
          bottomNavigationBar: hasError
              ? null
              : _ConfirmBar(
                  isSubmitting: isSubmitting,
                  canConfirm: canEdit,
                  onConfirm: cubit.confirm,
                  onBack: isSubmitting ? null : () => _goBack(context),
                ),
        );
      },
    );
  }
}

class _ReviewContent extends StatelessWidget {
  const _ReviewContent({
    required this.detail,
    required this.seats,
    required this.isLoading,
    required this.onSeatsChanged,
  });

  final CourseDetail detail;
  final int seats;
  final bool isLoading;
  final ValueChanged<int>? onSeatsChanged;

  String _seatsLabel(int count) => count == 1 ? '1 persona' : '$count personas';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final price = detail.course.price;

    return Skeletonizer(
      enabled: isLoading,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Skeleton.ignore(child: _StepIcon()),
            const SizedBox(height: 16),
            const Skeleton.ignore(
              child: ScreenHeading(
                label: 'ÚLTIMA COMPROBACIÓN',
                title: 'Revisa tu inscripción',
                subtitle: 'Comprueba la sesión antes de reservar tu plaza.',
              ),
            ),
            const SizedBox(height: 20),
            EnrollmentSummaryCard(
              courseName: detail.course.name,
              startsAt: detail.nextSessionAt,
              studio: detail.studio,
              pricePerPerson: price,
            ),
            const SizedBox(height: 24),
            Skeleton.ignore(
              child: Text(
                '¿Cuántas plazas quieres reservar?',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 12),
            for (final option in _seatOptions)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SeatOptionTile(
                  label: _seatsLabel(option),
                  price: price * option,
                  selected: option == seats,
                  onTap: onSeatsChanged == null
                      ? null
                      : () => onSeatsChanged!(option),
                ),
              ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Skeleton.ignore(
                  child: Text('Total a pagar', style: textTheme.bodyMedium),
                ),
                Text(
                  '${price * seats} €',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StepIcon extends StatelessWidget {
  const _StepIcon();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.lavender,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const SizedBox(
        width: 56,
        height: 56,
        child: Icon(
          Icons.calendar_month_outlined,
          size: 26,
          color: AppColors.violet,
        ),
      ),
    );
  }
}

class _ConfirmBar extends StatelessWidget {
  const _ConfirmBar({
    required this.isSubmitting,
    required this.canConfirm,
    required this.onConfirm,
    required this.onBack,
  });

  final bool isSubmitting;
  final bool canConfirm;
  final VoidCallback onConfirm;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FilledButton(
                onPressed: canConfirm ? onConfirm : null,
                child: isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Confirmar inscripción'),
                          SizedBox(width: 8),
                          Icon(Icons.check, size: 18),
                        ],
                      ),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: onBack,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.violet,
                  backgroundColor: AppColors.white,
                  minimumSize: const Size.fromHeight(52),
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.w700),
                ),
                child: const Text('Volver al curso'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

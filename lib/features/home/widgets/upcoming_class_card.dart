import 'package:dance_app/core/widgets/app_image.dart';
import 'package:dance_app/core/widgets/status_tag.dart';
import 'package:dance_app/core/themes/theme.dart';
import 'package:material_ui/material_ui.dart';

class UpcomingClassCard extends StatelessWidget {
  const UpcomingClassCard({
    super.key,
    required this.imageAsset,
    required this.schedule,
    required this.status,
    required this.title,
    this.onTap,
  });

  final String imageAsset;
  final String title;
  final String schedule;
  final StatusTag status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: AppImage(imageAsset),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      schedule,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              status,
            ],
          ),
        ),
      ),
    );
  }
}

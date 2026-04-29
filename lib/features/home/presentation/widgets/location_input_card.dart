import 'package:flutter/material.dart';
import 'package:wasalny/core/theme/app_colors.dart';
import 'package:wasalny/features/home/data/models/location_model.dart';

class LocationInputCard extends StatelessWidget {
  final String label;
  final LocationModel? location;
  final IconData icon;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  const LocationInputCard({
    super.key,
    required this.label,
    this.location,
    required this.icon,
    required this.onTap,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: location != null
              ? AppColors.primary.withValues(alpha: 0.3)
              : Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: location != null
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : Colors.grey.shade100,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: location != null
                      ? AppColors.primary
                      : AppColors.textSecondaryLight,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondaryLight,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      location?.nameAr ?? 'اضغط للاختيار',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: location != null
                                ? FontWeight.w600
                                : FontWeight.normal,
                            color: location != null
                                ? AppColors.textPrimaryLight
                                : AppColors.textSecondaryLight,
                          ),
                    ),
                    if (location?.area != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        location!.area!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondaryLight,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
              if (location != null && onClear != null)
                IconButton(
                  icon: const Icon(Icons.close, size: 20),
                  onPressed: onClear,
                  color: AppColors.textSecondaryLight,
                )
              else
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.textSecondaryLight,
                  textDirection: TextDirection.ltr,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

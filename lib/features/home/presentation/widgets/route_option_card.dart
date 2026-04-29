import 'package:flutter/material.dart';
import 'package:wasalny/core/theme/app_colors.dart';
import 'package:wasalny/features/home/data/models/route_model.dart';

class RouteOptionCard extends StatelessWidget {
  final RouteModel route;
  final bool isSelected;
  final VoidCallback onTap;

  const RouteOptionCard({
    super.key,
    required this.route,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: isSelected ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected ? AppColors.primary : Colors.transparent,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                children: [
                  // Star Rating
                  ...List.generate(5, (index) {
                    return Icon(
                      index < route.starRating ? Icons.star : Icons.star_border,
                      color: AppColors.warning,
                      size: 18,
                    );
                  }),
                  const SizedBox(width: 8),
                  // Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getBadgeColor().withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _getBadgeText(),
                      style: TextStyle(
                        color: _getBadgeColor(),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Transport Type
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getTransportColor().withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          route.type.icon,
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          route.nameAr,
                          style: TextStyle(
                            color: _getTransportColor(),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Info Row
              Row(
                children: [
                  _buildInfoItem(
                    icon: Icons.access_time,
                    label: route.durationText,
                  ),
                  const SizedBox(width: 16),
                  _buildInfoItem(
                    icon: Icons.payments_outlined,
                    label: route.fareText,
                  ),
                  const SizedBox(width: 16),
                  _buildInfoItem(
                    icon: Icons.swap_calls,
                    label: route.transferText,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // View Details Button
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: onTap,
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text('عرض التفاصيل'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: AppColors.textSecondaryLight,
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textPrimaryLight,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Color _getTransportColor() {
    switch (route.type) {
      case TransportType.microbus:
        return AppColors.microbus;
      case TransportType.bus:
        return AppColors.bus;
      case TransportType.metro:
        return AppColors.metro;
      case TransportType.tram:
        return AppColors.tram;
      case TransportType.tukTuk:
        return AppColors.tukTuk;
      case TransportType.walking:
        return AppColors.walking;
    }
  }

  String _getBadgeText() {
    if (route.starRating == 5) return 'الأسرع';
    if (route.transfers == 0) return 'بدون تحويلات';
    if (route.fare <= 5) return 'الأرخص';
    return 'موصى به';
  }

  Color _getBadgeColor() {
    if (route.starRating == 5) return AppColors.success;
    if (route.transfers == 0) return AppColors.info;
    if (route.fare <= 5) return AppColors.warning;
    return AppColors.primary;
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wasalny/core/theme/app_colors.dart';
import 'package:wasalny/features/home/presentation/cubit/route_cubit.dart';

class RouteDetailsPage extends StatelessWidget {
  const RouteDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('تفاصيل المسار'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: Share route
            },
          ),
          IconButton(
            icon: const Icon(Icons.star_border),
            onPressed: () {
              // TODO: Save to favorites
            },
          ),
        ],
      ),
      body: BlocBuilder<RouteCubit, RouteState>(
        builder: (context, state) {
          final route = state.selectedRoute;

          if (route == null) {
            return const Center(
              child: Text('لم يتم اختيار مسار'),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                // Map Preview
                Container(
                  height: 200,
                  width: double.infinity,
                  color: Colors.grey.shade200,
                  child: Stack(
                    children: [
                      // Map placeholder
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.map,
                              size: 48,
                              color: AppColors.textSecondaryLight,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'اضغط لعرض الخريطة',
                              style: TextStyle(
                                color: AppColors.textSecondaryLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Open Map Button
                      Positioned(
                        bottom: 16,
                        left: 16,
                        right: 16,
                        child: ElevatedButton.icon(
                          onPressed: () => context.push('/map-view'),
                          icon: const Icon(Icons.map),
                          label: const Text('عرض على الخريطة'),
                        ),
                      ),
                    ],
                  ),
                ),

                // Route Summary
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildSummaryItem(
                            icon: Icons.access_time,
                            value: route.durationText,
                            label: 'المدة',
                          ),
                          Container(
                            height: 40,
                            width: 1,
                            color: Colors.grey.shade200,
                          ),
                          _buildSummaryItem(
                            icon: Icons.payments_outlined,
                            value: route.fareText,
                            label: 'الأجرة',
                          ),
                          Container(
                            height: 40,
                            width: 1,
                            color: Colors.grey.shade200,
                          ),
                          _buildSummaryItem(
                            icon: Icons.swap_calls,
                            value: route.transfers == 0
                                ? 'مباشر'
                                : '${route.transfers}',
                            label: 'تحويلات',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Route Steps
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'خطوات الرحلة',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      _buildRouteStep(
                        stepNumber: 1,
                        totalSteps: 3,
                        title: '${route.type.icon} ${route.nameAr}',
                        subtitle: route.lineNumber != null
                            ? 'خط رقم ${route.lineNumber}'
                            : null,
                        details: [
                          if (route.boardingInstructions != null)
                            DetailItem(
                              icon: Icons.trip_origin,
                              text: 'الصعود: ${route.boardingInstructions}',
                            ),
                          if (route.areasPassed != null &&
                              route.areasPassed!.isNotEmpty)
                            DetailItem(
                              icon: Icons.route,
                              text:
                                  'يمر عبر: ${route.areasPassed!.take(3).join(' • ')}',
                            ),
                          if (route.dropOffInstructions != null)
                            DetailItem(
                              icon: Icons.location_on,
                              text: 'النزول: ${route.dropOffInstructions}',
                            ),
                        ],
                        color: _getTransportColor(route.type.name),
                      ),
                      if (route.transfers > 0) ...[
                        _buildWalkingStep(
                          minutes: route.walkingMinutes,
                          distance: '${route.walkingMinutes * 80} متر',
                        ),
                        _buildRouteStep(
                          stepNumber: 2,
                          totalSteps: 3,
                          title: '🚐 ميكروباص خط 20',
                          subtitle: 'خط رقم 20',
                          details: [
                            const DetailItem(
                              icon: Icons.trip_origin,
                              text: 'الصعود من: محطة التحويل',
                            ),
                            const DetailItem(
                              icon: Icons.location_on,
                              text: 'النزول عند: الوجهة النهائية',
                            ),
                          ],
                          color: AppColors.microbus,
                        ),
                      ],
                    ],
                  ),
                ),

                // Operating Hours
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    child: ListTile(
                      leading: const Icon(Icons.schedule),
                      title: const Text('أوقات العمل'),
                      subtitle: Text(
                        '${route.operatingHoursStart ?? 'غير محدد'} - ${route.operatingHoursEnd ?? 'غير محدد'}',
                      ),
                    ),
                  ),
                ),

                // Tips
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Card(
                    color: AppColors.info.withValues(alpha: 0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: AppColors.info,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'نصائح',
                                style: TextStyle(
                                  color: AppColors.info,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '• احتفظ بباقي الأجرة الصغيرة\n• اسأل السائق عن المحطة قبل الصعود\n• اخرج قبل المحطة بقليل للنزول',
                            style: TextStyle(
                              color: AppColors.info,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Start Navigation Button
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // TODO: Start navigation
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('سيتم إضافة التنقل المباشر قريباً'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.navigation),
                      label: const Text('ابدأ الرحلة'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondaryLight,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildRouteStep({
    required int stepNumber,
    required int totalSteps,
    required String title,
    String? subtitle,
    required List<DetailItem> details,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color.withValues(alpha: 0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$stepNumber',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: AppColors.textSecondaryLight,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...details.map((detail) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        detail.icon,
                        size: 18,
                        color: color,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(detail.text),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildWalkingStep({
    required int minutes,
    required String distance,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const SizedBox(width: 16),
          Container(
            width: 2,
            height: 40,
            color: AppColors.walking,
          ),
          const SizedBox(width: 24),
          Icon(
            Icons.directions_walk,
            color: AppColors.walking,
          ),
          const SizedBox(width: 8),
          Text(
            'امشي $minutes دقائق ($distance)',
            style: TextStyle(
              color: AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Color _getTransportColor(String type) {
    switch (type) {
      case 'microbus':
        return AppColors.microbus;
      case 'bus':
        return AppColors.bus;
      case 'metro':
        return AppColors.metro;
      case 'tram':
        return AppColors.tram;
      case 'tukTuk':
        return AppColors.tukTuk;
      default:
        return AppColors.walking;
    }
  }
}

class DetailItem {
  final IconData icon;
  final String text;

  const DetailItem({
    required this.icon,
    required this.text,
  });
}

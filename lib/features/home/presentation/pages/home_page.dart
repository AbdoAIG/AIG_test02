import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wasalny/core/theme/app_colors.dart';
import 'package:wasalny/features/home/presentation/cubit/route_cubit.dart';
import 'package:wasalny/features/home/presentation/widgets/location_input_card.dart';
import 'package:wasalny/features/home/presentation/widgets/route_option_card.dart';
import 'package:wasalny/features/home/presentation/widgets/recent_search_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<RouteCubit, RouteState>(
          builder: (context, state) {
            return CustomScrollView(
              slivers: [
                // App Bar
                SliverToBoxAdapter(
                  child: _buildAppBar(context),
                ),

                // Location Input Section
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // Origin Input
                        LocationInputCard(
                          label: 'من أين؟',
                          location: state.origin,
                          icon: Icons.my_location,
                          onTap: () => context.push('/search'),
                          onClear: () =>
                              context.read<RouteCubit>().setOrigin(null),
                        ),

                        const SizedBox(height: 8),

                        // Swap Button
                        Row(
                          children: [
                            const Spacer(),
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                icon: const Icon(
                                  Icons.swap_vert,
                                  color: AppColors.primary,
                                ),
                                onPressed: () =>
                                    context.read<RouteCubit>().swapLocations(),
                              ),
                            ),
                            const Spacer(),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Destination Input
                        LocationInputCard(
                          label: 'إلى أين؟',
                          location: state.destination,
                          icon: Icons.location_on,
                          onTap: () => context.push('/search'),
                          onClear: () =>
                              context.read<RouteCubit>().setDestination(null),
                        ),

                        const SizedBox(height: 16),

                        // Search Button
                        if (state.hasOriginAndDestination)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: state.isLoading
                                  ? null
                                  : () {
                                      context
                                          .read<RouteCubit>()
                                          .searchRoutes();
                                    },
                              icon: state.isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Icon(Icons.search),
                              label: Text(
                                state.isLoading ? 'جاري البحث...' : 'ابحث عن طريق',
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // Route Results
                if (state.hasRoutes)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(),
                          const SizedBox(height: 8),
                          Text(
                            'المسارات المتاحة (${state.routes.length})',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ),

                if (state.hasRoutes)
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final route = state.routes[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: RouteOptionCard(
                            route: route,
                            isSelected: state.selectedRoute?.id == route.id,
                            onTap: () {
                              context.read<RouteCubit>().selectRoute(route);
                              context.push('/route-details');
                            },
                          ),
                        );
                      },
                      childCount: state.routes.length,
                    ),
                  ),

                // Error Message
                if (state.hasError)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Card(
                        color: AppColors.error.withValues(alpha: 0.1),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: AppColors.error,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  state.error!,
                                  style: const TextStyle(color: AppColors.error),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                // Recent Searches
                if (!state.hasRoutes && !state.isLoading)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(),
                          const SizedBox(height: 16),
                          Text(
                            'عمليات البحث الأخيرة',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),

                if (!state.hasRoutes && !state.isLoading)
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          child: RecentSearchCard(
                            origin: 'الموقف الجديد',
                            destination: 'محطة مصر',
                          ),
                        );
                      },
                      childCount: 3,
                    ),
                  ),

                // Bottom Padding
                const SliverToBoxAdapter(
                  child: SizedBox(height: 100),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // App Logo
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.directions_bus,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'وصالني',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              Text(
                'وصلّك لأي مكان في مصر',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondaryLight,
                    ),
              ),
            ],
          ),
          const Spacer(),
          // Notification Button
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Show notifications
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              // Already on home
              break;
            case 1:
              context.push('/map-view');
              break;
            case 2:
              context.push('/favorites');
              break;
            case 3:
              context.push('/settings');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            activeIcon: Icon(Icons.map),
            label: 'الخريطة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_outline),
            activeIcon: Icon(Icons.star),
            label: 'المفضلة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'الإعدادات',
          ),
        ],
      ),
    );
  }
}

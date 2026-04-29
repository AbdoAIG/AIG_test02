import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wasalny/core/theme/app_colors.dart';
import 'package:wasalny/features/home/data/models/location_model.dart';
import 'package:wasalny/features/home/presentation/cubit/route_cubit.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<LocationModel> _searchResults = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (query.length < 2) {
      setState(() => _searchResults = []);
      return;
    }

    setState(() => _isLoading = true);

    // Simulate search
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _searchResults = _getMockSearchResults(query);
        _isLoading = false;
      });
    });
  }

  List<LocationModel> _getMockSearchResults(String query) {
    final allLocations = [
      LocationModel(
        id: 'loc_1',
        nameAr: 'محطة مصر',
        city: 'القاهرة',
        area: 'رمسيس',
      ),
      LocationModel(
        id: 'loc_2',
        nameAr: 'محطة مصر',
        city: 'الإسكندرية',
        area: 'محطة الرمل',
      ),
      LocationModel(
        id: 'loc_3',
        nameAr: 'الموقف الجديد',
        city: 'الإسكندرية',
        area: 'المنشية',
      ),
      LocationModel(
        id: 'loc_4',
        nameAr: 'ميدان التحرير',
        city: 'القاهرة',
        area: 'وسط البلد',
      ),
      LocationModel(
        id: 'loc_5',
        nameAr: 'محطة ترام الرمل',
        city: 'الإسكندرية',
        area: 'الرمل',
      ),
    ];

    return allLocations
        .where((loc) =>
            loc.nameAr.contains(query) ||
            (loc.area?.contains(query) ?? false))
        .toList();
  }

  void _selectLocation(LocationModel location) {
    final routeCubit = context.read<RouteCubit>();
    final state = routeCubit.state;

    if (state.origin == null) {
      routeCubit.setOrigin(location);
    } else {
      routeCubit.setDestination(location);
    }

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: TextField(
          controller: _searchController,
          focusNode: _focusNode,
          decoration: const InputDecoration(
            hintText: 'ابحث عن مكان...',
            border: InputBorder.none,
          ),
          onChanged: _onSearchChanged,
          textInputAction: TextInputAction.search,
          onSubmitted: _onSearchChanged,
        ),
        actions: [
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                setState(() => _searchResults = []);
              },
            ),
          IconButton(
            icon: const Icon(Icons.mic),
            onPressed: () {
              // TODO: Implement voice search
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('سيتم إضافة البحث الصوتي قريباً'),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Quick Actions
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: _buildQuickActionCard(
                    icon: Icons.my_location,
                    title: 'موقعي الحالي',
                    onTap: () {
                      // TODO: Get current location
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('جاري تحديد موقعك...'),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildQuickActionCard(
                    icon: Icons.map,
                    title: 'اختر من الخريطة',
                    onTap: () {
                      context.push('/map-view');
                    },
                  ),
                ),
              ],
            ),
          ),

          const Divider(),

          // Search Results
          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : _searchResults.isEmpty && _searchController.text.length >= 2
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 64,
                              color: AppColors.textSecondaryLight,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'لم يتم العثور على نتائج',
                              style: TextStyle(
                                color: AppColors.textSecondaryLight,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: _searchResults.length,
                        itemBuilder: (context, index) {
                          final location = _searchResults[index];
                          return _buildSearchResultItem(location);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      color: AppColors.primary.withValues(alpha: 0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResultItem(LocationModel location) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.location_on,
          color: AppColors.primary,
          size: 20,
        ),
      ),
      title: Text(
        location.nameAr,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        '${location.area ?? ''}, ${location.city ?? ''}',
        style: TextStyle(
          color: AppColors.textSecondaryLight,
        ),
      ),
      onTap: () => _selectLocation(location),
    );
  }
}

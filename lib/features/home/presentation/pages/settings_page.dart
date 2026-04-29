import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wasalny/core/theme/app_colors.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('الإعدادات'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Section
          _buildSectionHeader('الحساب'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person,
                      color: AppColors.primary,
                    ),
                  ),
                  title: const Text('تسجيل الدخول'),
                  subtitle: const Text('لحفظ المسارات والمفضلة'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Navigate to login
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Appearance Section
          _buildSectionHeader('المظهر'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode),
                  title: const Text('الوضع الداكن'),
                  subtitle: const Text('تغيير مظهر التطبيق'),
                  value: false,
                  onChanged: (value) {
                    // TODO: Toggle dark mode
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.text_fields),
                  title: const Text('حجم الخط'),
                  subtitle: const Text('متوسط'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Font size settings
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.accessibility_new),
                  title: const Text('وضع سهولة الاستخدام'),
                  subtitle: const Text('خط أكبر وألوان عالية التباين'),
                  value: false,
                  onChanged: (value) {
                    // TODO: Toggle accessibility mode
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Maps Section
          _buildSectionHeader('الخرائط'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.download),
                  title: const Text('خرائط محفوظة'),
                  subtitle: const Text('القاهرة، الإسكندرية'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Manage offline maps
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.map),
                  title: const Text('نوع الخريطة'),
                  subtitle: const Text('قياسي'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Map type settings
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Voice Section
          _buildSectionHeader('الصوت'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.mic),
                  title: const Text('الإدخال الصوتي'),
                  subtitle: const Text('البحث بالصوت'),
                  value: true,
                  onChanged: (value) {
                    // TODO: Toggle voice input
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.volume_up),
                  title: const Text('التوجيه الصوتي'),
                  subtitle: const Text('إرشادات صوتية أثناء التنقل'),
                  value: false,
                  onChanged: (value) {
                    // TODO: Toggle voice guidance
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // About Section
          _buildSectionHeader('حول التطبيق'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info),
                  title: const Text('عن وصالني'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'وصالني',
                      applicationVersion: '1.0.0',
                      applicationLegalese: '© 2024 Wasalny',
                      children: [
                        const SizedBox(height: 16),
                        const Text(
                          'تطبيق دليل المواصلات العامة في مصر',
                          textDirection: TextDirection.rtl,
                        ),
                      ],
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip),
                  title: const Text('سياسة الخصوصية'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Open privacy policy
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.description),
                  title: const Text('شروط الاستخدام'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Open terms of service
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.rate_review),
                  title: const Text('قيم التطبيق'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Open app store rating
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.feedback),
                  title: const Text('أرسل ملاحظاتك'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Open feedback form
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Danger Zone
          Card(
            color: AppColors.error.withValues(alpha: 0.05),
            child: ListTile(
              leading: const Icon(Icons.delete, color: AppColors.error),
              title: const Text(
                'مسح البيانات المحفوظة',
                style: TextStyle(color: AppColors.error),
              ),
              subtitle: const Text('حذف جميع البيانات المحفوظة محلياً'),
              onTap: () {
                _showClearDataDialog(context);
              },
            ),
          ),

          const SizedBox(height: 32),

          // Version
          Center(
            child: Text(
              'الإصدار 1.0.0',
              style: TextStyle(
                color: AppColors.textSecondaryLight,
              ),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.textSecondaryLight,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('مسح البيانات'),
        content: const Text(
          'هل أنت متأكد من مسح جميع البيانات المحفوظة؟\nسيتم حذف المسارات المحفوظة والبحث الأخير.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم مسح البيانات'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('مسح'),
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
        currentIndex: 3,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/');
              break;
            case 1:
              context.push('/map-view');
              break;
            case 2:
              context.push('/favorites');
              break;
            case 3:
              // Already on settings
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

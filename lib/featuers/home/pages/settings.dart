import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDarkMode = false;
  bool _allowNotifications = true;

  // ويدجت مُساعد لإنشاء عناوين الأقسام
  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(
            context,
          ).colorScheme.primary, // استخدم لون الثيم الأساسي
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('الإعدادات')),
      body: ListView(
        children: [
          // --- قسم المظهر ---
          _buildSectionHeader(context, 'المظهر'),
          SwitchListTile(
            title: Text('الوضع الداكن'),
            subtitle: Text('تفعيل الثيم المظلم للتطبيق'),
            secondary: Icon(Icons.brightness_6_outlined),
            value: _isDarkMode,
            onChanged: (bool value) {
              setState(() {
                _isDarkMode = value;
                // TODO: هنا يمكنك إضافة الكود الفعلي لتغيير ثيم التطبيق
              });
            },
          ),

          Divider(), // فاصل
          // --- قسم الإشعارات ---
          _buildSectionHeader(context, 'الإشعارات'),
          SwitchListTile(
            title: Text('السماح بالإشعارات'),
            secondary: Icon(Icons.notifications_outlined),
            value: _allowNotifications,
            onChanged: (bool value) {
              setState(() {
                _allowNotifications = value;
                // TODO: إضافة كود تفعيل أو إيقاف الإشعارات
              });
            },
          ),

          Divider(), // فاصل
          // --- قسم الحساب ---
          _buildSectionHeader(context, 'الحساب'),
          ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('تعديل الملف الشخصي'),
            trailing: Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              // TODO: الانتقال إلى صفحة تعديل الملف الشخصي
              // Navigator.push(context, MaterialPageRoute(...));
            },
          ),
          ListTile(
            leading: Icon(Icons.lock_outline),
            title: Text('تغيير كلمة المرور'),
            trailing: Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              // TODO: الانتقال إلى صفحة تغيير كلمة المرور
            },
          ),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('تسجيل الخروج', style: TextStyle(color: Colors.red)),
            onTap: () {
              // TODO: إضافة كود تسجيل الخروج
            },
          ),
        ],
      ),
    );
  }
}

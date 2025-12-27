import 'package:flutter/material.dart';
import 'package:pharma/featuers/home/pages/notification.dart';
import 'package:pharma/featuers/home/pages/settings.dart';
import 'package:pharma/featuers/home/pages/tarakees.dart';
import 'package:pharma/featuers/home/pages/violations_page.dart';
import 'package:pharma/featuers/home/widgets/pharmacy_card.dart';
import 'package:pharma/featuers/pharmacies/pages/create_new_pharmacy.dart';

// 💡 1. نموذج بيانات لتمثيل الصيدلية (لتسهيل الفلترة)
class PharmacyModel {
  final String id;
  final String name;
  final String address;
  final String status; // (مرخص، قيد المعاملة، جديد)

  PharmacyModel({
    required this.id,
    required this.name,
    required this.address,
    required this.status,
  });
}

// ----------------------------------------------

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<String> titles = const [
    'الصفحة الرئيسية',
    'التراخيص',
    'المخالفات',
    'الإشعارات',
    'الإعدادات',
  ];

  final List<Widget> pages = [
    HomeContentPage(), // 💡 سيتم استخدام النسخة المعدلة بالأسفل
    Tarakees(),
    ViolationsPage(),
    NotificationPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(titles[_currentIndex]),
          centerTitle: true,
          actions: _currentIndex == 0
              ? [IconButton(icon: const Icon(Icons.search), onPressed: () {})]
              : null,
        ),
        body: pages[_currentIndex],

        floatingActionButton: _currentIndex == 0
            ? FloatingActionButton(
                backgroundColor: const Color.fromARGB(255, 92, 181, 255),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => CreateNewPharmacy(),
                    ),
                  );
                },
                child: const Icon(Icons.add, color: Colors.white),
              )
            : null,
        floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'التراخيص'),
            BottomNavigationBarItem(
              icon: Icon(Icons.report_problem),
              label: 'المخالفات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications),
              label: 'الإشعارات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'الإعدادات',
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------
// 💡 2. كلاس HomeContentPage المعدل مع الفلاتر الصحيحة
// -----------------------------------------------------------------
class HomeContentPage extends StatefulWidget {
  const HomeContentPage({super.key});

  @override
  State<HomeContentPage> createState() => _HomeContentPageState();
}

class _HomeContentPageState extends State<HomeContentPage> {
  final List<String> filters = const ['الكل', 'مرخص', 'قيد المعاملة', 'جديد'];
  String _selectedFilter = 'الكل';

  // 💡 4. القوائم لإدارة البيانات
  final List<PharmacyModel> _allPharmacies = [];
  List<PharmacyModel> _filteredPharmacies = [];

  @override
  void initState() {
    super.initState();
    _loadDummyData();
    _filterList();
  }

  // 💡 5. تحميل بيانات تجريبية (مطابقة للفلاتر الجديدة)
  void _loadDummyData() {
    _allPharmacies.addAll([
      PharmacyModel(
        id: '1',
        name: 'صيدلية الشفاء',
        address: 'شارع النور، المدينة',
        status: 'مرخص',
      ),
      PharmacyModel(
        id: '2',
        name: 'صيدلية السلام',
        address: 'شارع السلام، المدينة',
        status: 'قيد المعاملة',
      ),
      PharmacyModel(
        id: '3',
        name: 'صيدلية الأمل',
        address: 'الحي الجنوبي، المدينة',
        status: 'جديد',
      ),
      PharmacyModel(
        id: '4',
        name: 'صيدلية النور',
        address: 'المركز التجاري، المدينة',
        status: 'مرخص',
      ),
      PharmacyModel(
        id: '5',
        name: 'صيدلية الحياة',
        address: 'شارع المطار، المدينة',
        status: 'قيد المعاملة',
      ),
    ]);
  }

  // 💡 6. منطق الفلترة (تم تعديله)
  void _filterList() {
    if (_selectedFilter == 'الكل') {
      _filteredPharmacies = List.from(_allPharmacies);
    } else {
      // الفلترة العادية بناءً على الحالة
      _filteredPharmacies = _allPharmacies
          .where((p) => p.status == _selectedFilter)
          .toList();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 💡 7. شريط الفلاتر التفاعلي
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: filters.map((filter) {
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: FilterChip(
                    label: Text(
                      filter, // النص كما هو (الكل، مرخص، ...)
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                    selected: isSelected,
                    onSelected: (bool selected) {
                      if (selected) {
                        setState(() {
                          _selectedFilter = filter;
                          _filterList();
                        });
                      }
                    },
                    selectedColor: Theme.of(context).primaryColor,
                    backgroundColor: Colors.grey[200],
                    showCheckmark: false,
                  ),
                );
              }).toList(),
            ),
          ),
        ),

        // 💡 8. القائمة المفلترة
        Expanded(
          child: _filteredPharmacies.isEmpty
              ? _buildEmptyState() // عرض حالة فارغة
              : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 80), // لزر الـ FAB
                  itemCount: _filteredPharmacies.length,
                  itemBuilder: (context, index) {
                    final pharmacy = _filteredPharmacies[index];
                    // استخدام PharmacyCard الموجود لديك
                    return PharmacyCard(
                      isActive: pharmacy.status,
                      namepharmacy: pharmacy.name,
                      addresspharmacy: pharmacy.address,
                    );
                  },
                ),
        ),
      ],
    );
  }

  // 💡 9. ودجت الحالة الفارغة
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text(
            'لا توجد نتائج',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            'لا توجد صيدليات تطابق الفلتر: "$_selectedFilter"',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

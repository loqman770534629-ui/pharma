import 'package:flutter/material.dart';

// 💡 1. نموذج بيانات لتمثيل المخالفة
enum ViolationSeverity { high, medium, low }

class ViolationModel {
  final String id;
  final String pharmacyName;
  final String violationType; // نوع المخالفة
  final String details;
  final DateTime date;
  final ViolationSeverity severity;

  ViolationModel({
    required this.id,
    required this.pharmacyName,
    required this.violationType,
    required this.details,
    required this.date,
    required this.severity,
  });
}

// ----------------------------------------------

class ViolationsPage extends StatefulWidget {
  const ViolationsPage({super.key});

  @override
  State<ViolationsPage> createState() => _ViolationsPageState();
}

class _ViolationsPageState extends State<ViolationsPage> {
  // 💡 2. قائمة الفلاتر التي طلبتها
  final List<String> _violationTypes = [
    'تخزين سيء',
    'لا يوجد طفاية حريق',
    'عدم وجود مناوبين',
    'لا يوجد حمامات',
    'أدوية منتهية الصلاحية',
    'عدم وجود ثلاجة',
    'النظافة',
  ];

  // 💡 3. بيانات تجريبية
  final List<ViolationModel> _allViolations = [];

  // القوائم لإدارة الحالة
  List<ViolationModel> _filteredViolations = [];
  Map<String, int> _violationCounts = {};
  String _selectedFilter = 'الكل';

  @override
  void initState() {
    super.initState();
    _loadDummyData();
    _calculateCounts();
    _filterList();
  }

  void _loadDummyData() {
    _allViolations.addAll([
      ViolationModel(
        id: '1',
        pharmacyName: 'صيدلية الشفاء',
        violationType: 'أدوية منتهية الصلاحية',
        details: 'تم العثور على 3 أصناف منتهية الصلاحية على الرف.',
        date: DateTime(2025, 10, 28),
        severity: ViolationSeverity.high,
      ),
      ViolationModel(
        id: '2',
        pharmacyName: 'صيدلية الأمل',
        violationType: 'تخزين سيء',
        details: 'الأدوية مكدسة على الأرض بدون رفوف.',
        date: DateTime(2025, 10, 25),
        severity: ViolationSeverity.medium,
      ),
      ViolationModel(
        id: '3',
        pharmacyName: 'صيدلية السلام',
        violationType: 'النظافة',
        details: 'نظافة عامة متدنية في منطقة الانتظار.',
        date: DateTime(2025, 10, 22),
        severity: ViolationSeverity.low,
      ),
      ViolationModel(
        id: '4',
        pharmacyName: 'صيدلية الشفاء',
        violationType: 'لا يوجد طفاية حريق',
        details: 'طفاية الحريق مفقودة من مكانها المخصص.',
        date: DateTime(2025, 10, 20),
        severity: ViolationSeverity.high,
      ),
      ViolationModel(
        id: '5',
        pharmacyName: 'صيدلية النور',
        violationType: 'أدوية منتهية الصلاحية',
        details: 'صنف واحد منتهي الصلاحية في الثلاجة.',
        date: DateTime(2025, 10, 19),
        severity: ViolationSeverity.high,
      ),
      ViolationModel(
        id: '6',
        pharmacyName: 'صيدلية الأمل',
        violationType: 'عدم وجود ثلاجة',
        details: 'الثلاجة المخصصة للأدوية لا تعمل.',
        date: DateTime(2025, 10, 15),
        severity: ViolationSeverity.medium,
      ),
    ]);
  }

  // 💡 4. حساب عدد كل نوع من المخالفات
  void _calculateCounts() {
    _violationCounts.clear();
    for (var violation in _allViolations) {
      _violationCounts.update(
        violation.violationType,
        (value) => value + 1,
        ifAbsent: () => 1,
      );
    }
  }

  // 💡 5. فلترة القائمة بناءً على الـ Chip المختار
  void _filterList() {
    if (_selectedFilter == 'الكل') {
      _filteredViolations = List.from(_allViolations);
    } else {
      _filteredViolations = _allViolations
          .where((v) => v.violationType == _selectedFilter)
          .toList();
    }
    // فرز القائمة دائماً لعرض الأحدث أولاً
    _filteredViolations.sort((a, b) => b.date.compareTo(a.date));

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 💡 6. شريط الفلاتر (Chips)
        _buildFilterChips(),

        // 💡 7. قائمة المخالفات
        Expanded(
          child: _filteredViolations.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _filteredViolations.length,
                  itemBuilder: (context, index) {
                    return _buildViolationCard(_filteredViolations[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildFilterChips() {
    // إضافة "الكل" كخيار أول
    List<String> allFilters = ['الكل', ..._violationTypes];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      // جعل الفلاتر قابلة للتمرير أفقياً
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: allFilters.map((type) {
            final isSelected = _selectedFilter == type;
            // صياغة النص لعرض العدد
            final labelText = type == 'الكل'
                ? 'الكل (${_allViolations.length})'
                : '$type (${_violationCounts[type] ?? 0})';

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: FilterChip(
                label: Text(
                  labelText,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
                ),
                selected: isSelected,
                onSelected: (bool selected) {
                  if (selected) {
                    setState(() {
                      _selectedFilter = type;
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
    );
  }

  // 💡 8. ودجت بناء كرت المخالفة
  Widget _buildViolationCard(ViolationModel violation) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      elevation: 3,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 16,
        ),
        // أيقونة لتمييز الخطورة
        leading: _buildSeverityIcon(violation.severity),
        title: Text(
          violation.violationType, // نوع المخالفة كعنوان
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
        ),
        subtitle: Text(
          '${violation.pharmacyName}\n${_formatDate(violation.date)}',
          style: TextStyle(color: Colors.grey[700], height: 1.5),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // 💡 عند الضغط، يمكن الانتقال لصفحة التفاصيل
          // Navigator.push(context, MaterialPageRoute(builder: (_) => ViolationDetailsPage(violation: violation)));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('عرض تفاصيل المخالفة: ${violation.id}')),
          );
        },
      ),
    );
  }

  // 💡 9. ودجت أيقونة الخطورة
  Widget _buildSeverityIcon(ViolationSeverity severity) {
    IconData icon;
    Color color;
    switch (severity) {
      case ViolationSeverity.high:
        icon = Icons.error;
        color = Colors.red.shade700;
        break;
      case ViolationSeverity.medium:
        icon = Icons.warning_amber;
        color = Colors.orange.shade800;
        break;
      case ViolationSeverity.low:
      default:
        icon = Icons.info;
        color = Colors.grey.shade600;
        break;
    }
    return Icon(icon, color: color, size: 36);
  }

  // 💡 10. ودجت الحالة الفارغة
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline, // أيقونة إيجابية
            size: 80,
            color: Colors.green[600],
          ),
          const SizedBox(height: 16),
          const Text(
            'لا توجد مخالفات',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            _selectedFilter == 'الكل'
                ? 'لم يتم تسجيل أي مخالفات حتى الآن.'
                : 'لا توجد مخالفات مسجلة تطابق هذا الفلتر.',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // دالة مساعدة لتنسيق التاريخ
  String _formatDate(DateTime date) {
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }
}

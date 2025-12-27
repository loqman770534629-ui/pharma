import 'package:flutter/material.dart';
import 'package:pharma/featuers/pharmacies/pages/create_new_pharmacy.dart';

class PharmacyDetail extends StatefulWidget {
  const PharmacyDetail({super.key});

  @override
  State<PharmacyDetail> createState() => _PharmacyDetailState();
}

class _PharmacyDetailState extends State<PharmacyDetail> {
  String licenseStatus = 'قيد المعاملة';
  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          title: const Text('هل انت متأكد من حذف هذه الصيدلية؟'),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text(
                'تراجع',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: Text(
                'تأكيد',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.red.shade700,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Color _getLicenseColor() {
    switch (licenseStatus) {
      case 'قيد المعاملة':
        return Colors.yellow.shade100;
      case 'مرخص':
        return Colors.green.shade100;
      case 'جديد':
        return Colors.blue.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  Widget _buildRequirementItem(String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: const Color.fromARGB(255, 134, 182, 255),
          child: const Icon(
            Icons.computer,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ],
    );
  }

  void _showViolationsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (BuildContext sheetContext) {
        return const ViolationsSheetContent();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          title: const Text('تفاصيل الصيدلية'),
          centerTitle: true,
          actions: [
            PopupMenuButton<String>(
              onSelected: (String value) {
                if (value == 'delete') {
                  _showDeleteDialog(context);
                } else if (value == 'edit') {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => CreateNewPharmacy(),
                    ),
                  );
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                PopupMenuItem<String>(
                  value: 'delete',
                  child: Row(
                    children: const [
                      Icon(Icons.delete_outline, color: Colors.black87),
                      SizedBox(width: 12),
                      Text('حذف'),
                    ],
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'edit',
                  child: Row(
                    children: const [
                      Icon(Icons.edit_outlined, color: Colors.black87),
                      SizedBox(width: 12),
                      Text('تعديل'),
                    ],
                  ),
                ),
              ],
              icon: const Icon(Icons.more_vert),
            ),
          ],
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                margin: const EdgeInsets.all(16.0),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                color: const Color.fromARGB(255, 233, 245, 255),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color.fromARGB(255, 136, 205, 255),
                    backgroundImage: const AssetImage('assets/pharmacy2.png'),
                    child: Image.asset(
                      'assets/pharmacy2.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.local_pharmacy,
                          color: const Color.fromARGB(255, 5, 134, 255),
                          size: 28,
                        );
                      },
                    ),
                  ),
                  title: const Text(
                    'صيدلية نسيم',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  subtitle: const Text(
                    'عمران، المحوى',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    const Text(
                      'معلومات الترخيص',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: _getLicenseColor(),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'حالة الترخيص',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 12),
                              Text(
                                'تاريخ بداية الترخيص',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 12),
                              Text(
                                'تاريخ نهاية الترخيص',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                licenseStatus,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                '11-11-2024',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                  fontFamily: 'Monospace',
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                '11-11-2025',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                  fontFamily: 'Monospace',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(
                      color: Color.fromARGB(255, 196, 195, 195),
                      height: 5,
                    ),

                    Text(
                      'بيانات المالك',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              'الأسم',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'رقم الجوال',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              'أحمد محمد علي',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '777-123-456',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    const Divider(
                      color: Color.fromARGB(255, 196, 195, 195),
                      height: 5,
                    ),

                    Text(
                      'بيانات العامل',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              'الأسم',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'رقم الجوال',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              'أحمد محمد علي',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '777-123-456',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    const Divider(
                      color: Color.fromARGB(255, 196, 195, 195),
                      height: 5,
                    ),

                    const SizedBox(height: 10),
                    Text(
                      'الأثاث',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildRequirementItem('رفوف'),
                              _buildRequirementItem('المخازن'),
                              _buildRequirementItem('نظام محاسبي'),
                              _buildRequirementItem('طفاية حريق'),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildRequirementItem('رفوف'),
                              _buildRequirementItem('المخازن'),
                              _buildRequirementItem('نظام محاسبي'),
                              _buildRequirementItem('طفاية حريق'),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(
                      color: Color.fromARGB(255, 196, 195, 195),
                      height: 5,
                    ),
                    const SizedBox(height: 10),

                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          _showViolationsSheet(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        child: const Text(
                          'إضافة مخالفة',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Violation {
  final String name;
  final int amount;
  bool isSelected;

  Violation({
    required this.name,
    required this.amount,
    this.isSelected = false,
  });
}

class ViolationsSheetContent extends StatefulWidget {
  const ViolationsSheetContent({super.key});

  @override
  State<ViolationsSheetContent> createState() => _ViolationsSheetContentState();
}

class _ViolationsSheetContentState extends State<ViolationsSheetContent> {
  final List<Violation> _violations = [
    Violation(name: 'تخزين سيء', amount: 500),
    Violation(name: 'لا يوجد طفاية حريق', amount: 500),
    Violation(name: 'عدم وجود مناوبين', amount: 500),
    Violation(name: 'لا يوجد حمامات', amount: 500),
    Violation(name: 'أدوية منتهية الصلاحية', amount: 500),
    Violation(name: 'عدم وجود ثلاجة', amount: 500),
    Violation(name: 'النظافة', amount: 500),
  ];

  int _calculateTotal() {
    int total = 0;
    for (var v in _violations) {
      if (v.isSelected) {
        total += v.amount;
      }
    }
    return total;
  }

  void _toggleSelection(int index) {
    setState(() {
      _violations[index].isSelected = !_violations[index].isSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: FractionallySizedBox(
        heightFactor: 0.8,
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12.0),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const Text(
              'قائمة المخالفات',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: _violations.length,
                itemBuilder: (context, index) {
                  final violation = _violations[index];
                  return ListTile(
                    onTap: () => _toggleSelection(index),
                    leading: Icon(
                      Icons.fire_extinguisher,
                      color: const Color.fromARGB(255, 255, 0, 0),
                      size: 30,
                    ),
                    title: Text(
                      violation.name,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text(
                      '${violation.amount} YER',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    trailing: Checkbox(
                      value: violation.isSelected,
                      onChanged: (bool? value) => _toggleSelection(index),
                    ),
                  );
                },
              ),
            ),

            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'الإجمالي',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '${_calculateTotal()} YER',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'ارسال المخالفات',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

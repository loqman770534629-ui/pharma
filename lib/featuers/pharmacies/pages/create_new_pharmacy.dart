import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pharma/featuers/home/pages/home_page.dart';

class CreateNewPharmacy extends StatefulWidget {
  const CreateNewPharmacy({super.key});

  @override
  State<CreateNewPharmacy> createState() => _CreateNewPharmacyState();
}

class _CreateNewPharmacyState extends State<CreateNewPharmacy> {
  final _formKey = GlobalKey<FormState>();

  final _estNameCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _ownerCtrl = TextEditingController();
  final _ownerPhoneCtrl = TextEditingController();
  bool _ownerHasProfession = false;
  final _workerNameCtrl = TextEditingController();
  final _workerPhoneCtrl = TextEditingController();
  bool _workerHasProfession = false;

  final _licenseNumberCtrl = TextEditingController();
  String? _licenseMainStatus;
  String? _licenseSubStatus;
  DateTime? _renewalDate;
  DateTime? _expiryDate;
  bool _loading = false;

  // 💡 ملاحظة: هذه هي القائمة القديمة، تذكر استبدالها بالقائمة التي من الصورة
  final List<String> _furnitures = [
    'الكهرباء',
    'دورة مياه (ماء)',
    'وجود فتحة تهويه للحمام',
    'الرفوف (الخشبية)',
    'الباب الخارجي',
    'لون الباب الخارجي',
    'اللافتة الضوئية',
    'طفاية حريق',
    'الثلاجة مع القارئ',
    'خزنات الادوية المراقبة',
    'خزنات الادوية الوصفية',
    'سجلات صرف الادوية',
    'مكتب العامل الصيدلاني',
    'مقاعد انتظار المرضى',
    'لوحة اعلانات للتصميم وغيرها',
    'مراجع المنشأة',
    'اللوحة الخارجية بالاسم ورقم المالك ورقم التلفون',
    'لوحة جانبية باسم المنشآت المناوبة',
    ' كمبيوتر مع الملحقات مع برنامج محاسبي ',
    'طابعة باراكود',
    'طابعة فواتير',
    'الارضية بلاط',
    'السقف مسلح',
    'مقياس الحرارة والرطوبة',
    'صندوق اسعافات اولية',
    'الختم',
    'كميرات مراقبة داخلية وخارجية',
    'التلفون',
    'الارضية مستوية ولا توجد بروزات',
  ];
  final Set<String> _selectedFurniture = {};

  @override
  void dispose() {
    _estNameCtrl.dispose();
    _locationCtrl.dispose();
    _ownerCtrl.dispose();
    _ownerPhoneCtrl.dispose();
    _workerNameCtrl.dispose();
    _workerPhoneCtrl.dispose();
    _licenseNumberCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate(
    BuildContext ctx,
    ValueChanged<DateTime?> onPicked,
  ) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: ctx,
      initialDate: now,
      firstDate: DateTime(now.year - 30),
      lastDate: DateTime(now.year + 30),
    );
    onPicked(picked);
  }

  String _fmt(DateTime? d) => d == null
      ? ''
      : '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _loading = false);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حفظ البيانات (نموذج تجريبي)')),
    );

    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => HomePage()));
  }

  InputDecoration _inputDecoration({
    required String label,
    String? hint,
    IconData? icon,
    String? helper,
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      helperText: helper,
      prefixIcon: icon == null ? null : Icon(icon),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.grey[50],
      border: const OutlineInputBorder(),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
    );
  }

  // --- 💡 1. هذه هي الدالة المعدلة ---
  Future<void> _openFurnitureBottomSheet() async {
    // استقبال النتائج (الأثاث المختار) عند إغلاق الـ BottomSheet
    final result = await showModalBottomSheet<Set<String>>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        // استدعاء الـ Widget الجديد وتمرير القوائم له
        return _FurnitureSheetContent(
          allFurniture: _furnitures,
          initialSelected: _selectedFurniture,
        );
      },
    );

    // إذا ضغط المستخدم "تطبيق" (result لن تكون null)
    if (result != null) {
      setState(() {
        _selectedFurniture
          ..clear()
          ..addAll(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'إضافة منشأة جديدة',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'بيانات المنشأة',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _estNameCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: _inputDecoration(
                          label: 'اسم المنشأة',
                          hint: 'مثال: صيدلية الأمل',
                          icon: Icons.business,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'الرجاء إدخال اسم المنشأة'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _locationCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: _inputDecoration(
                          label: 'الموقع',
                          hint: 'المدينة، الحي أو العنوان التفصيلي',
                          icon: Icons.location_on,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'الرجاء إدخال الموقع'
                            : null,
                      ),
                    ],
                  ),
                ),

                const Divider(height: 24, thickness: 1),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'بيانات المالك',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _ownerCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: _inputDecoration(
                          label: 'المالك',
                          icon: Icons.person,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'الرجاء إدخال اسم المالك'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _ownerPhoneCtrl,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: _inputDecoration(
                          label: 'رقم التلفون (المالك)',
                          hint: 'مثال: 0999123456',
                          icon: Icons.phone,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'الرجاء إدخال رقم التلفون'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        title: const Text('مزاولة المهنة'),
                        subtitle: Text(
                          _ownerHasProfession ? 'يوجد' : 'لا يوجد',
                        ),
                        value: _ownerHasProfession,
                        onChanged: (v) =>
                            setState(() => _ownerHasProfession = v),
                        secondary: const Icon(Icons.work),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 24, thickness: 1),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'بيانات العامل',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _workerNameCtrl,
                        textInputAction: TextInputAction.next,
                        decoration: _inputDecoration(
                          label: 'اسم العامل',
                          icon: Icons.person_outline,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'الرجاء إدخال اسم العامل'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _workerPhoneCtrl,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: _inputDecoration(
                          label: 'رقم التلفون (العامل)',
                          icon: Icons.phone_android,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'الرجاء إدخال رقم التلفون'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        title: const Text('مزاولة المهنة'),
                        subtitle: Text(
                          _workerHasProfession ? 'يوجد' : 'لا يوجد',
                        ),
                        value: _workerHasProfession,
                        onChanged: (v) =>
                            setState(() => _workerHasProfession = v),
                        secondary: const Icon(Icons.badge),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 24, thickness: 1),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'معلومات الترخيص',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _licenseNumberCtrl,
                        keyboardType: TextInputType.text,
                        decoration: _inputDecoration(
                          label: 'رقم الترخيص',
                          icon: Icons.confirmation_number,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'الرجاء إدخال رقم الترخيص'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _licenseMainStatus,
                        items: const [
                          DropdownMenuItem(value: 'مرخص', child: Text('مرخص')),
                          DropdownMenuItem(
                            value: 'قيد المعاملة',
                            child: Text('قيد المعاملة'),
                          ),
                          DropdownMenuItem(value: 'جديد', child: Text('جديد')),
                        ],
                        onChanged: (v) => setState(() {
                          _licenseMainStatus = v;
                          if (_licenseMainStatus != 'مرخص')
                            _licenseSubStatus = null;
                        }),
                        decoration: _inputDecoration(
                          label: 'حالة الترخيص',
                          icon: Icons.info,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'اختر حالة الترخيص'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      if (_licenseMainStatus == 'مرخص') ...[
                        DropdownButtonFormField<String>(
                          value: _licenseSubStatus,
                          items: const [
                            DropdownMenuItem(
                              value: 'مجدد',
                              child: Text('مجدد'),
                            ),
                            DropdownMenuItem(
                              value: 'منتهي',
                              child: Text('منتهي'),
                            ),
                          ],
                          onChanged: (v) =>
                              setState(() => _licenseSubStatus = v),
                          decoration: _inputDecoration(
                            label: 'تفصيل المرخص',
                            icon: Icons.verified,
                          ),
                          validator: (v) {
                            if (_licenseMainStatus == 'مرخص' &&
                                (v == null || v.trim().isEmpty)) {
                              return 'اختر تفصيل المرخص';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 8),
                      ],
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              readOnly: true,
                              decoration: _inputDecoration(
                                label: 'تاريخ التجديد',
                                hint: _fmt(_renewalDate),
                                icon: Icons.calendar_month,
                                suffix: IconButton(
                                  icon: const Icon(Icons.calendar_today),
                                  onPressed: () => _pickDate(
                                    context,
                                    (d) => setState(() => _renewalDate = d),
                                  ),
                                ),
                              ),
                              validator: (_) {
                                if (_licenseMainStatus == 'مرخص' &&
                                    _licenseSubStatus == 'مجدد' &&
                                    _renewalDate == null) {
                                  return 'اختر تاريخ التجديد';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              readOnly: true,
                              decoration: _inputDecoration(
                                label: 'تاريخ الانتهاء',
                                hint: _fmt(_expiryDate),
                                icon: Icons.event_busy,
                                suffix: IconButton(
                                  icon: const Icon(Icons.calendar_today),
                                  onPressed: () => _pickDate(
                                    context,
                                    (d) => setState(() => _expiryDate = d),
                                  ),
                                ),
                              ),
                              validator: (_) {
                                if (_licenseMainStatus == 'مرخص' &&
                                    _licenseSubStatus == 'منتهي' &&
                                    _expiryDate == null) {
                                  return 'اختر تاريخ الانتهاء';
                                }
                                if (_renewalDate != null &&
                                    _expiryDate != null &&
                                    _expiryDate!.isBefore(_renewalDate!)) {
                                  return 'تاريخ الانتهاء قبل تاريخ التجديد';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Divider(height: 24, thickness: 1),

                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                  title: const Text('الأثاث الداخلي'),
                  subtitle: _selectedFurniture.isEmpty
                      ? const Text('لم يتم اختيار أثاث')
                      : Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: _selectedFurniture
                              .map((s) => Chip(label: Text(s)))
                              .toList(),
                        ),
                  trailing: FilledButton(
                    onPressed: _openFurnitureBottomSheet,
                    child: const Text('اختر'),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    icon: _loading
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFF0066FF),
                            ),
                          )
                        : const Icon(Icons.save),
                    label: const Text('حفظ'),
                    onPressed: _loading ? null : _submit,
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- 💡 2. هذا هو الكلاس الجديد الذي أضفته في نهاية الملف ---
// (يدير حالة البحث بنفسه)

class _FurnitureSheetContent extends StatefulWidget {
  final List<String> allFurniture;
  final Set<String> initialSelected;

  const _FurnitureSheetContent({
    required this.allFurniture,
    required this.initialSelected,
  });

  @override
  State<_FurnitureSheetContent> createState() => _FurnitureSheetContentState();
}

class _FurnitureSheetContentState extends State<_FurnitureSheetContent> {
  // لإدارة حقل البحث
  late final TextEditingController _searchCtrl;
  // القائمة التي ستعرض (تتغير مع البحث)
  late List<String> _filteredFurniture;
  // القائمة المؤقتة للاختيارات
  late final Set<String> _tempSelected;

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController();
    _filteredFurniture = List.from(widget.allFurniture);
    _tempSelected = Set.from(widget.initialSelected);

    // إضافة مستمع لحقل البحث لتحديث القائمة
    _searchCtrl.addListener(_filterList);
  }

  @override
  void dispose() {
    // تنظيف الكنترولر عند إغلاق الـ BottomSheet
    _searchCtrl.removeListener(_filterList);
    _searchCtrl.dispose();
    super.dispose();
  }

  // دالة الفلترة
  void _filterList() {
    final query = _searchCtrl.text.trim().toLowerCase();
    setState(() {
      if (query.isEmpty) {
        // إذا كان البحث فارغاً، أظهر كل الأثاث
        _filteredFurniture = List.from(widget.allFurniture);
      } else {
        // إذا كان هناك بحث، قم بفلترة القائمة الرئيسية
        _filteredFurniture = widget.allFurniture.where((item) {
          return item.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'اختر أثاث الصيدلية',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),

            // --- 💡 حقل البحث الجديد ---
            TextFormField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                labelText: 'بحث...',
                hintText: 'ابحث باسم الأثاث',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
            const SizedBox(height: 8),

            // --- 💡 القائمة المفلترة ---
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                // استخدام القائمة المفلترة
                itemCount: _filteredFurniture.length,
                itemBuilder: (context, index) {
                  // استخدام القائمة المفلترة
                  final item = _filteredFurniture[index];
                  final checked = _tempSelected.contains(item);

                  return CheckboxListTile(
                    value: checked,
                    title: Text(item),
                    controlAffinity: ListTileControlAffinity.leading,
                    onChanged: (v) {
                      setState(() {
                        if (v == true) {
                          _tempSelected.add(item);
                        } else {
                          _tempSelected.remove(item);
                        }
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                TextButton(
                  onPressed: () {
                    // إغلاق بدون إرجاع أي قيمة
                    Navigator.of(context).pop();
                  },
                  child: const Text('إلغاء'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () {
                    // إغلاق مع إرجاع القائمة المختارة
                    Navigator.of(context).pop(_tempSelected);
                  },
                  child: const Text('تطبيق'),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

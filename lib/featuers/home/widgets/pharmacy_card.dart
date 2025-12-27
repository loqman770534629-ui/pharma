import 'package:flutter/material.dart';
import 'package:pharma/featuers/home/widgets/pharmacy_detail.dart';

class PharmacyCard extends StatelessWidget {
  const PharmacyCard({
    super.key,
    this.isActive,
    required this.namepharmacy,
    required this.addresspharmacy,
  });

  final String? isActive;
  final String? namepharmacy;
  final String? addresspharmacy;
  @override
  Widget build(BuildContext context) {
    final status = (isActive ?? '').trim();

    Color backgroundColor;
    Color textColor;
    switch (status) {
      case 'مرخص':
        backgroundColor = Colors.green.shade100;
        textColor = Colors.green.shade800;
        break;
      case 'قيد المعاملة':
        backgroundColor = Colors.yellow.shade100;
        textColor = Colors.orange.shade800;
        break;
      case 'جديد':
        backgroundColor = Colors.blue.shade100;
        textColor = Colors.blue.shade800;
        break;
      default:
        backgroundColor = Colors.grey.shade200;
        textColor = Colors.grey.shade800;
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PharmacyDetail()),
            );
          },
          child: ListTile(
            leading: ClipOval(
              child: SizedBox(
                width: 56,
                height: 56,
                child: FittedBox(
                  fit: BoxFit.cover, // يغطي الدائرة بالكامل
                  child: Image.asset(
                    'assets/pharmacy2.png',
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 56,
                        height: 56,
                        color: Colors.blue.shade50,
                        child: Icon(
                          Icons.local_pharmacy,
                          color: Colors.blue.shade600,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            title: Text(
              namepharmacy ?? 'صيدلية غير معروفة',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                fontFamily: 'Arial',
              ),
            ),

            subtitle: Text(
              addresspharmacy ?? 'عنوان غير معروف',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
                fontFamily: 'Arial',
              ),
            ),

            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                status.isEmpty ? 'غير معروف' : status,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  fontFamily: 'Arial',
                ),
              ),
            ),

            contentPadding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }
}

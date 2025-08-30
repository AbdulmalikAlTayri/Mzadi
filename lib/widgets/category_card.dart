// lib/widgets/category_card.dart
import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String imagePath; // مسار الصورة
  final String title;     // عنوان الفئة (مثلاً: OFFROAD)

  const CategoryCard({
    super.key,
    required this.imagePath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded( // 1. لجعل البطاقة تأخذ مساحة متساوية في الصف
      child: GestureDetector( // 2. لجعل البطاقة قابلة للنقر
        onTap: () {
          // هنا يمكننا إضافة منطق عند النقر على البطاقة
          print('Category: $title clicked');
        },
        child: Column( // 3. نستخدم Column هنا ليكون النص خارج المربع
          children: [
            Container( // 4. الحاوية الرئيسية للبطاقة (لتحتوي الصورة فقط)
              margin: const EdgeInsets.symmetric(horizontal: 4.0), // 5. مسافة بين البطاقات
              // padding: const EdgeInsets.all(8.0), // 6. تم إزالة الـ padding هنا
              decoration: BoxDecoration( // 7. تصميم الحاوية (لون، حواف، ظل)
                color: Colors.white, // لون خلفية البطاقة
                borderRadius: BorderRadius.circular(10), // حواف دائرية
                boxShadow: [ // ظل خفيف لإعطاء عمق
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1), // لون الظل
                    spreadRadius: 1, // انتشار الظل
                    blurRadius: 3, // نعومة الظل
                    offset: const Offset(0, 2), // اتجاه الظل
                  ),
                ],
              ),
              child: ClipRRect( // إضافة ClipRRect هنا
                borderRadius: BorderRadius.circular(8), // نصف قطر بسيط للحواف الدائرية
                child: Image.asset( // 8. عرض الصورة داخل المربع
                  imagePath, // مسار الصورة التي ستأتي من الخارج
                  height: 60, // ارتفاع الصورة
                  width: 60, // عرض الصورة
                  fit: BoxFit.cover, // تم التعديل هنا إلى BoxFit.cover
                ),
              ),
            ),
            const SizedBox(height: 4), // 9. مسافة بين المربع والنص
            Text( // 10. عرض النص خارج المربع
              title, // عنوان الفئة الذي سيأتي من الخارج
              style: const TextStyle(
                fontSize: 12, // نصغر الخط قليلاً ليكون مناسباً
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

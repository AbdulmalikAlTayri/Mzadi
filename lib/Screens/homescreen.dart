import 'package:flutter/material.dart';
import 'package:mzadi/widgets/category_card.dart'; // تأكد من مسار مشروعك

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 249, 193, 8), // خلفية بيضاء
        elevation: 0, // إزالة الظل
        titleSpacing: 0, // إزالة المسافة الافتراضية بين leading و title

        // الجزء الأيمن (leading): الشعار (مزادي)
        leading: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.0), // مسافة من الحافة
          child: Center(
            child: Text(
              'مزادي',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20, // تكبير الخط قليلاً للشعار
              ),
            ),
          ),
        ),
        leadingWidth: 74, // زيادة عرض الجزء الخاص بالشعار

        title: Container(
          margin: const EdgeInsets.only(right: 8.0), // مسافة من الأيقونات على اليسار
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0), // زيادة الـ padding لجعل الحقل أكبر
          decoration: BoxDecoration(
            color: Colors.grey[200], // لون خلفية الحقل (رمادي فاتح)
            borderRadius: BorderRadius.circular(25), // جعل الحواف دائرية جداً مثل Motory
          ),
          child: const Row(
            children: [
              Icon(Icons.search, color: Colors.grey, size: 20), // أيقونة البحث
              SizedBox(width: 10), // مسافة بين الأيقونة والنص
              Expanded(
                child: Text(
                  'ابحث في مزادي', // نص Placeholder
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),
              ),
            ],
          ),
        ),

        // الجزء الأيسر (actions): أيقونات البروفايل والوضع الليلي
        actions: [
          IconButton(
            icon: const Icon(Icons.dark_mode_outlined, color: Colors.black, size: 26),
            onPressed: () {
              print('Dark mode icon clicked');
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.black, size: 26),
            onPressed: () {
              print('Profile icon clicked');
            },
          ),
          const SizedBox(width: 8), // مسافة من الحافة اليسرى
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // لجعل العناصر تبدأ من اليمين
        children: [
          // قسم الفئات (النوع)
          const Padding(
            padding: EdgeInsets.only(right: 16.0, top: 16.0, bottom: 8.0), // مسافة من اليمين والأعلى والأسفل
            child: Text(
              'الفئة', // نص العنوان
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          // الصف الأول من بطاقات الفئات (OFFROAD, SUV, SEDAN)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround, // لتوزيع البطاقات بالتساوي
            children: [
              CategoryCard(
                imagePath: 'assets/images/BMW2.jpg', 
                title: 'OFFROAD',
              ),
              CategoryCard(
                imagePath: 'assets/images/BMW2.jpg',
                title: 'SUV',
              ),
              CategoryCard(
                imagePath: 'assets/images/BMW2.jpg', 
                title: 'SEDAN',
              ),
            ],
          ),
          const SizedBox(height: 16), // مسافة بعد الصف الأول

          // قسم الفئات (الحالة) - عنوان جديد
          const Padding(
            padding: EdgeInsets.only(right: 16.0, bottom: 8.0), // مسافة من اليمين والأسفل
            child: Text(
              'الحالة', // نص العنوان الجديد
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          // الصف الثاني من بطاقات الفئات (جديد، مستخدم، مصدوم)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround, // لتوزيع البطاقات بالتساوي
            children: [
              CategoryCard(
                imagePath: 'assets/images/porsh2.jpg', 
                title: 'جديد',
              ),
              CategoryCard(
                imagePath: 'assets/images/porsh2.jpg', 
                title: 'مستخدم',
              ),
              CategoryCard(
                imagePath: 'assets/images/porsh2.jpg', 
                title: 'مصدوم',
              ),
            ],
          ),
          const SizedBox(height: 16), // مسافة بعد الصف الثاني

          // هنا سيأتي باقي محتوى الشاشة (قائمة المزادات)
          const Expanded(
            child: Center(
              child: Text('قائمة المزادات سأظهرها بعدين هنا'),
            ),
          ),
        ],
      ),
    );
  }
}

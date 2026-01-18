import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality( // يخلي الصفحة من اليمين لليسار
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF3E5F5), // خلفية بنفسجية فاتحة
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

                // شعار صغير بالأعلى
                Center(
                  child: Icon(
                    Icons.woman_2_rounded,
                    color: const Color(0xFF76579D),
                    size: 80,
                  ),
                ),
                const SizedBox(height: 20),

                // بطاقة إعداد وبرمجة البرنامج
                buildCard(
                  title: "إعداد وبرمجة التطبيق",
                  content: "سارة كاظم برتو",
                  icon: Icons.code,
                ),

                // بطاقة الإشراف على التنفيذ
                buildCard(
                  title: "الإشراف على التنفيذ",
                  content: "غفران كفاح محمود",
                  icon: Icons.supervisor_account,
                ),

                // بطاقة مشاركة التطبيق
                buildCard(
                  title: "مشاركة التطبيق",
                  content: "شاركي هذا التطبيق مع صديقاتك وعائلتك لزيادة الوعي بحقوق المرأة.",
                  icon: Icons.share,
                  action: () {
                    Share.share(
                      "حمّلي تطبيق حقوق المرأة العراقية من هنا:https://play.google.com/store/apps/details?id=com.sarahberto.iraqi_women_rights ",
                    );
                  },
                ),

                // بطاقة أرقام الدعم والطوارئ (كل رقم بخانة)
                buildSupportCard(),

                // بطاقة المصادر والمراجع
                buildCard(
                  title: "المصادر والمراجع",
                  content: "⭐ الدستور العراقي 2005\n⭐ منظمات دعم المرأة\n⭐ الوقائع العراقية – العدد ٤٨٤٣ لسنة ٢٠٢٥",
                  icon: Icons.book_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // دالة لعمل كارت موحد
  Widget buildCard({
    required String title,
    required String content,
    required IconData icon,
    VoidCallback? action,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF76579D), size: 32),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4A148C),
          ),
        ),
        subtitle: Text(
          content,
          style: const TextStyle(fontSize: 15, height: 1.6),
        ),
        onTap: action,
      ),
    );
  }

  // دالة خاصة لترتيب أرقام الدعم بخانات متعددة
  Widget buildSupportCard() {
    final supportNumbers = [
      {"name": "الشرطة المجتمعية", "number": "497"},
      {"name": "الخط الساخن لوزارة العمل والشؤون الاجتماعية", "number": "07800756444"},
      {"name": "منظمة أمل (AMAL)", "number": "07704337839"},
      {"name": "منظمة تمكين المرأة العراقية (WEO)", "number": "07518017772"},
    ];

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const ListTile(
              leading: Icon(Icons.phone_in_talk, color: Color(0xFF76579D), size: 32),
              title: Text(
                "أرقام الدعم والطوارئ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4A148C),
                ),
              ),
            ),
            const Divider(),
            ...supportNumbers.map((item) {
              return ListTile(
                title: Text(
                  item["name"]!,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                trailing: Text(
                  item["number"]!,
                  style: const TextStyle(fontSize: 15, color: Color(0xFF76579D)),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

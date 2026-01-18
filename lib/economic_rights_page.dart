import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EconomicRightsPage extends StatelessWidget {
  const EconomicRightsPage({super.key});

  final Color kLavender = const Color(0xFFB39DDB); // بنفسجي فاتح
  final Color kDarkLavender = const Color(0xFF76579D); // بنفسجي غامق

  void _copyText(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("تم نسخ النص كاملًا")),
    );
  }

  Widget _buildCard(
      BuildContext context, {
        required int index,
        required String article,
        required String law,
      }) {
    final String fullText = "المادة $article\n$law";

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: kDarkLavender, width: 1.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl, // ✅ من اليمين لليسار
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: kDarkLavender,
              child: Text(
                "${index + 1}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "المادة $article",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 18, // ✅ نفس حجم العناوين في صفحة الطلاق والفسخ
                      fontWeight: FontWeight.bold,
                      color: kDarkLavender,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    law,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 16, // ✅ نفس حجم النص في صفحة الطلاق والفسخ
                      color: Colors.black87,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.copy, size: 20),
              onPressed: () => _copyText(context, fullText),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF7E5A9B),
        centerTitle: true,
        title: const Text(
          "الحقوق الاقتصادية",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          textDirection: TextDirection.rtl,
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),
      body: ListView(
        children: [
          _buildCard(
            context,
            index: 0,
            article: "22 (أولاً)",
            law: "العمل حق لجميع العراقيين بما يضمن لهم حياةً كريمة.",
          ),
          _buildCard(
            context,
            index: 1,
            article: "22 (ثانياً)",
            law:
            "ينظّم القانون العلاقة بين العمال وأصحاب العمل على أسس اقتصادية مع مراعاة قواعد العدالة الاجتماعية.",
          ),
          _buildCard(
            context,
            index: 2,
            article: "22 (ثالثاً)",
            law:
            "تكفل الدولة حق تأسيس النقابات والاتحادات المهنية، أو الانضمام إليها، وينظّم ذلك بقانون.",
          ),
          _buildCard(
            context,
            index: 3,
            article: "23 (أولاً)",
            law:
            "الملكية الخاصة مصونة ويحق للمالك الانتفاع بها واستغلالها والتصرّف بها في حدود القانون.",
          ),
          _buildCard(
            context,
            index: 4,
            article: "23 (ثانياً)",
            law:
            "لا يجوز نزع الملكية إلا لأغراض المنفعة العامة مقابل تعويض عادل، وينظّم ذلك بقانون.",
          ),
          _buildCard(
            context,
            index: 5,
            article: "23 (ثالثاً - أ)",
            law:
            "للعراقي الحق في التملك في أي مكان في العراق، ولا يجوز لغيره تملك غير المنقول إلا ما استُثني بقانون.",
          ),
          _buildCard(
            context,
            index: 6,
            article: "23 (ثالثاً - ب)",
            law: "يحظر التملك لأغراض التغيير السكاني.",
          ),
          _buildCard(
            context,
            index: 7,
            article: "25",
            law:
            "تكفل الدولة إصلاح الاقتصاد العراقي وفق أسس اقتصادية حديثة وبما يضمن استثمار كامل موارده، وتنويع مصادره، وتشجيع القطاع الخاص وتنميته.",
          ),
          _buildCard(
            context,
            index: 8,
            article: "26",
            law: "تكفل الدولة تشجيع الاستثمارات في القطاعات المختلفة، وينظّم ذلك بقانون.",
          ),
          _buildCard(
            context,
            index: 9,
            article: "27 (أولاً)",
            law: "للأموال العامة حرمة، وحمايتها واجب على كل مواطن.",
          ),
          _buildCard(
            context,
            index: 10,
            article: "27 (ثانياً)",
            law:
            "تُنظّم بقانون الأحكام الخاصة بحفظ أملاك الدولة وإدارتها وشروط التصرف فيها والحدود التي لا يجوز فيها النزول عن شيء من هذه الأموال.",
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CulturalEducationRightsPage extends StatelessWidget {
  const CulturalEducationRightsPage({super.key});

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
    final String fullText = "$article\n$law";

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
                    article,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 18, // ✅ نفس العناوين في صفحة الطلاق والفسخ
                      fontWeight: FontWeight.bold,
                      color: kDarkLavender,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    law,
                    textAlign: TextAlign.justify, // ✅ مثل صفحة الطلاق والفسخ
                    style: const TextStyle(
                      fontSize: 16, // ✅ نفس حجم النص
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
    final List<Map<String, String>> rights = [
      {
        "article": "المادة 34 (أولاً)",
        "law":
        "التعليم عامل أساس لتقدم المجتمع وحق تكفله الدولة، وهو إلزامي في المرحلة الابتدائية، وتكفل الدولة مكافحة الأمية.",
      },
      {
        "article": "المادة 34 (ثانياً)",
        "law": "التعليم مجاني في جميع مراحله.",
      },
      {
        "article": "المادة 34 (ثالثاً)",
        "law":
        "تشجع الدولة البحث العلمي للأغراض السلمية بما يخدم الإنسانية، وترعى التفوق والإبداع والابتكار ومختلف مظاهر النبوغ.",
      },
      {
        "article": "المادة 34 (رابعاً)",
        "law": "التعليم الخاص والأهلي مكفول وينظم بقانون.",
      },
      {
        "article": "المادة 35",
        "law":
        "ترعى الدولة النشاطات والمؤسسات الثقافية، بما يتناسب مع تاريخ العراق الحضاري والثقافي، وتحرص على اعتماد توجهات ثقافية عراقية حقيقية.",
      },
      {
        "article": "المادة 36",
        "law":
        "ممارسة الرياضة حق لكل فرد، وعلى الدولة تشجيع أنشطتها ورعايتها وتوفير مستلزماتها.",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF7E5A9B),
        centerTitle: true,
        title: const Text(
          "الحقوق الثقافية والتعليمية",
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
      body: ListView.builder(
        itemCount: rights.length,
        itemBuilder: (context, index) {
          return _buildCard(
            context,
            index: index,
            article: rights[index]['article']!,
            law: rights[index]['law']!,
          );
        },
      ),
    );
  }
}

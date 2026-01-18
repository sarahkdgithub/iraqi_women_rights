import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PoliticalRightsPage extends StatelessWidget {
  const PoliticalRightsPage({super.key});

  final Color kLavender = const Color(0xFFB39DDB); // بنفسجي فاتح
  final Color kDarkLavender = const Color(0xFF76579D); // بنفسجي غامق

  void _copyText(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("تم نسخ النص كاملًا")),
    );
  }

  Widget _buildCard(BuildContext context,
      {required int index, required String article, required String law}) {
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
        textDirection: TextDirection.rtl,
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
                      fontSize: 18, // نفس حجم العنوان في صفحة الطلاق والفسخ
                      fontWeight: FontWeight.bold,
                      color: kDarkLavender,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    law,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 16, // نفس حجم النص في صفحة الطلاق والفسخ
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
    final articles = [
      {
        "article": "20",
        "law":
        "للمواطنين، رجالاً ونساءً، حق المشاركة في الشؤون العامة، والتمتع بالحقوق السياسية بما فيها حق التصويت والانتخاب والترشيح.",
      },
      {
        "article": "47",
        "law":
        "تتكون السلطات الاتحادية، من السلطات التشريعية والتنفيذية والقضائية، تمارس اختصاصاتها ومهماتها على أساس مبدأ الفصل بين السلطات.",
      },
      {
        "article": "49 (أولاً)",
        "law":
        "يتكون مجلس النواب من عدد من الأعضاء بنسبة مقعد واحد لكل مائة ألف نسمة من نفوس العراق يمثلون الشعب العراقي بأكمله، يتم انتخابهم بطريق الاقتراع العام السري المباشر، ويراعى تمثيل سائر مكونات الشعب فيه.",
      },
      {
        "article": "49 (ثانياً)",
        "law": "يشترط في المرشح لعضوية مجلس النواب أن يكون عراقياً كامل الأهلية.",
      },
      {
        "article": "49 (ثالثاً)",
        "law": "تنظم بقانون شروط المرشح والناخب وكل ما يتعلق بالانتخاب.",
      },
      {
        "article": "49 (رابعاً)",
        "law":
        "يستهدف قانون الانتخابات تحقيق نسبة تمثيل للنساء لا تقل عن الربع من عدد أعضاء مجلس النواب.",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF7E5A9B),
        centerTitle: true,
        title: const Text(
          "الحقوق السياسية",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          textDirection: TextDirection.rtl,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return _buildCard(
            context,
            index: index,
            article: article["article"]!,
            law: article["law"]!,
          );
        },
      ),
    );
  }
}

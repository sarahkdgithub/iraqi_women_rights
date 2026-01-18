import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CivilRightsPage extends StatelessWidget {
  const CivilRightsPage({super.key});

  final Color kLavender = const Color(0xFFB39DDB); // بنفسجي فاتح
  final Color kDarkLavender = const Color(0xFF76579D); // بنفسجي غامق

  void _copyText(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("تم نسخ النص")),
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
                      fontSize: 18, // نفس حجم عنوان البطاقة في الطلاق والفسخ
                      fontWeight: FontWeight.bold,
                      color: kDarkLavender,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    law,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 16, // نفس حجم نص البطاقة في الطلاق والفسخ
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
    final List<Map<String, String>> articles = [
      {
        "article": "14",
        "law":
        "العراقيون متساوون أمام القانون دون تمييز بسبب الجنس أو العرق أو القومية أو الأصل أو اللون أو الدين أو المذهب أو المعتقد أو الرأي أو الوضع الاقتصادي أو الاجتماعي.",
      },
      {
        "article": "15",
        "law":
        "لكل فردٍ الحق في الحياة والأمن والحرية، ولا يجوز الحرمان من هذه الحقوق أو تقييدها إلا وفقاً للقانون، وبناءً على قرارٍ صادرٍ من جهةٍ قضائيةٍ مختصة.",
      },
      {
        "article": "16",
        "law":
        "تكافؤ الفرص حقٌ مكفولٌ لجميع العراقيين، وتكفل الدولة اتخاذ الإجراءات اللازمة لتحقيق ذلك.",
      },
      {
        "article": "17 (أولاً)",
        "law":
        "لكل فردٍ الحق في الخصوصية الشخصية، بما لا يتنافى مع حقوق الآخرين، والآداب العامة.",
      },
      {
        "article": "17 (ثانياً)",
        "law":
        "حرمة المساكن مصونةٌ، ولا يجوز دخولها أو تفتيشها أو التعرض لها إلا بقرارٍ قضائي، ووفقاً للقانون.",
      },
      {
        "article": "18 (أولاً)",
        "law": "الجنسية العراقية حقٌ لكل عراقي، وهي أساس مواطنته.",
      },
      {
        "article": "18 (ثانياً)",
        "law": "يعدُ عراقياً كل من ولد لأبٍ عراقي أو لأم عراقية، وينظم ذلك بقانون.",
      },
      {
        "article": "18 (ثالثاً)",
        "law":
        "أ- يحظر إسقاط الجنسية العراقية عن العراقي بالولادة لأي سببٍ من الأسباب، ويحق لمن أُسقطت عنه طلب استعادتها، وينظم ذلك بقانون.\nب- تسحب الجنسية العراقية من المتجنّس بها في الحالات التي ينص عليها القانون.",
      },
      {
        "article": "18 (رابعاً)",
        "law":
        "يجوز تعدد الجنسية للعراقي، وعلى من يتولى منصباً سيادياً أو أمنياً رفيعاً، التخلي عن أية جنسية أخرى مكتسبة، وينظم ذلك بقانون.",
      },
      {
        "article": "18 (خامساً)",
        "law":
        "لا تمنح الجنسية العراقية لأغراض سياسة التوطين السكاني المخل بالتركيبة السكانية في العراق.",
      },
      {
        "article": "18 (سادساً)",
        "law":
        "تنظم أحكام الجنسية بقانونٍ، وينظر في الدعاوى الناشئة عنها من قبل المحاكم المختصة.",
      },
      {
        "article": "19 (أولاً)",
        "law": "القضاء مستقل لا سلطان عليه لغير القانون.",
      },
      {
        "article": "19 (ثانياً)",
        "law":
        "لا جريمة ولا عقوبة إلا بنص، ولا عقوبة إلا على الفعل الذي يعده القانون وقت اقترافه جريمة.",
      },
      {
        "article": "19 (ثالثاً)",
        "law": "التقاضي حقٌ مصونٌ ومكفولٌ للجميع.",
      },
      {
        "article": "19 (رابعاً)",
        "law": "حق الدفاع مقدّسٌ ومكفول في جميع مراحل التحقيق والمحاكمة.",
      },
      {
        "article": "19 (خامساً)",
        "law":
        "المتهم بريء حتى تثبت إدانته في محاكمة قانونية عادلة، ولا يحاكم المتهم عن التهمة ذاتها مرةً أخرى بعد الإفراج عنه إلا إذا ظهرت أدلّة جديدة.",
      },
      {
        "article": "19 (سادساً)",
        "law":
        "لكل فردٍ الحق في أن يُعامل معاملةً عادلة في الإجراءات القضائية والإدارية.",
      },
      {
        "article": "19 (سابعاً)",
        "law": "جلسات المحاكم علنيّة إلا إذا قررت المحكمة جعلها سرية.",
      },
      {
        "article": "19 (ثامناً)",
        "law": "العقوبة شخصية.",
      },
      {
        "article": "19 (تاسعاً)",
        "law":
        "ليس للقوانين أثرٌ رجعي ما لم ينص على خلاف ذلك، ولا يشمل هذا الاستثناء قوانين الضرائب والرسوم.",
      },
      {
        "article": "19 (عاشراً)",
        "law": "لا يسري القانون الجزائي بأثرٍ رجعي إلا إذا كان أصلحَ للمتهم.",
      },
      {
        "article": "19 (حادي عشر)",
        "law":
        "تنتدب المحكمة محامياً للدفاع عن المتهم بجنايةٍ أو جنحةٍ لمن ليس له محامٍ يدافع عنه، وعلى نفقة الدولة.",
      },
      {
        "article": "19 (ثاني عشر)",
        "law":
        "أ- يحظر الحجز.\nب- لا يجوز الحبس أو التوقيف في غير الأماكن المخصصة لذلك وفقاً لقوانين السجون.",
      },
      {
        "article": "19 (ثالث عشر)",
        "law":
        "تعرض أوراق التحقيق الابتدائي على القاضي المختص خلال مدة لا تتجاوز أربعاً وعشرين ساعة من حين القبض على المتهم.",
      },
      {
        "article": "20",
        "law":
        "للمواطن رجالاً ونساءً، حق المشاركة في الشؤون العامة، والتمتّع بالحقوق السياسية، بما فيها حق التصويت والانتخاب والترشيح.",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF7E5A9B),
        centerTitle: true,
        title: const Text(
          "الحقوق المدنية",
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

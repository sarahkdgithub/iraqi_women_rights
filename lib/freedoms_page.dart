import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FreedomsPage extends StatelessWidget {
  const FreedomsPage({super.key});

  final List<Map<String, String>> freedoms = const [
    {
      "article": "المادة 37 (أولاً - أ)",
      "content": "حرية الإنسان وكرامته مصونة."
    },
    {
      "article": "المادة 37 (أولاً - ب)",
      "content": "لا يجوز توقيف أحد أو التحقيق معه إلا بموجب قرار قضائي."
    },
    {
      "article": "المادة 37 (أولاً - ج)",
      "content":
      "يحرم جميع أنواع التعذيب النفسي والجسدي والمعاملة غير الإنسانية، ولا عبرة لأي اعتراف انتزع بالإكراه أو التهديد أو التعذيب، وللمتضرر المطالبة بالتعويض وفقاً للقانون."
    },
    {
      "article": "المادة 37 (ثانياً)",
      "content": "تكفل الدولة حماية الفرد من الإكراه الفكري والسياسي والديني."
    },
    {
      "article": "المادة 37 (ثالثاً)",
      "content":
      "يحظر العمل القسري والعبودية وتجارة العبيد والاتجار بالنساء والأطفال."
    },
    {
      "article": "المادة 38",
      "content":
      "تكفل الدولة، بما لا يخل بالنظام العام والآداب: حرية التعبير عن الرأي بكل الوسائل، وحرية الصحافة والطباعة والإعلان والإعلام والنشر، وحرية الاجتماع والتظاهر السلمي."
    },
    {
      "article": "المادة 39",
      "content":
      "حرية تأسيس الجمعيات والأحزاب السياسية والانضمام إليها مكفولة، وينظم ذلك بقانون، ولا يجوز إجبار أحد على الانضمام إلى أي حزب أو جمعية أو الاستمرار فيهما."
    },
    {
      "article": "المادة 40",
      "content":
      "حرية الاتصالات والمراسلات البريدية والبرقية والهاتفية والإلكترونية وغيرها مكفولة، ولا يجوز مراقبتها أو التنصت عليها أو الكشف عنها إلا لضرورة قانونية وأمنية وبقرار قضائي."
    },
    {
      "article": "المادة 41",
      "content":
      "العراقيون أحرار في الالتزام بأحوالهم الشخصية حسب دياناتهم أو مذاهبهم أو معتقداتهم أو اختياراتهم، وينظم ذلك بقانون."
    },
    {
      "article": "المادة 42",
      "content": "لكل فرد حرية الفكر والضمير والعقيدة."
    },
    {
      "article": "المادة 43 (أولاً)",
      "content":
      "أتباع كل دين أو مذهب أحرار في ممارسة الشعائر الدينية، بما فيها الشعائر الحسينية."
    },
    {
      "article": "المادة 43 (ثانياً)",
      "content": "تكفل الدولة حرية العبادة وحماية أماكنها."
    },
    {
      "article": "المادة 44 (أولاً)",
      "content": "للعراقي حرية التنقل والسفر والسكن داخل العراق وخارجه."
    },
    {
      "article": "المادة 44 (ثانياً)",
      "content": "لا يجوز نفي العراقي أو إبعاده أو حرمانه من العودة إلى الوطن."
    },
    {
      "article": "المادة 45 (أولاً)",
      "content":
      "تحرص الدولة على تعزيز دور مؤسسات المجتمع المدني ودعمها وتطويرها واستقلاليتها بما ينسجم مع الوسائل السلمية لتحقيق أهدافها، وبما لا يتعارض مع أحكام الدستور."
    },
    {
      "article": "المادة 45 (ثانياً)",
      "content":
      "تسعى الدولة إلى النهوض بالقبائل والعشائر بما ينسجم مع الدين والقانون، وتمنع الأعراف العشائرية التي تتعارض مع حقوق الإنسان."
    },
    {
      "article": "المادة 46",
      "content":
      "لا يكون تقييد ممارسة أي من الحقوق والحريات الواردة في هذا الدستور أو تحديدها إلا بقانون، أو بناءً عليه، على أن لا يمس ذلك التحديد أو التقييد جوهر الحق أو الحرية."
    },
  ];

  void _copyText(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("تم نسخ النص كاملًا")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF7E5A9B),
          centerTitle: true,
          title: const Text(
            "الحريات",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: ListView.builder(
          itemCount: freedoms.length,
          itemBuilder: (context, index) {
            final item = freedoms[index];
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFF7E5A9B), width: 1.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // رقم المادة داخل دائرة بنفسجية
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: const Color(0xFF7E5A9B),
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

                    // نصوص المادة والمحتوى
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // عنوان المادة
                          Text(
                            item['article']!,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF7E5A9B),
                            ),
                          ),
                          const SizedBox(height: 6),

                          // نص القانون
                          Text(
                            item['content']!,
                            textAlign: TextAlign.justify,
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black87,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // أيقونة النسخ
                    IconButton(
                      icon: const Icon(Icons.copy, size: 20),
                      onPressed: () => _copyText(
                        context,
                        "${item['article']}\n${item['content']}",
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

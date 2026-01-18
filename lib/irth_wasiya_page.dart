import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class IrthWasiyaPage extends StatelessWidget {
  const IrthWasiyaPage({super.key});

  final Color kDarkLavender = const Color(0xFF7E5A9B);
  final Color kLightLavender = const Color(0xFFEDE7F6);

  void _copyText(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("تم نسخ النص"),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: kDarkLavender,
          centerTitle: true,
          title: const Text(
            'الإرث والوصايا',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildExpandableCard(
                context,
                title: "أحكام عامة في الميراث",
                content: [
                  "الإرث هو انتقال أموال الميت وحقوقه المالية إلى ورثته الشرعيين بعد وفاته.",
                  "لا حرمان من الإرث إلا بسبب شرعي ثابت، مثل القتل العمد أو اختلاف الدين.",
                  "يتم تقسيم التركة بعد سداد الديون الشرعية وتنفيذ الوصايا المشروعة.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "نصيب الزوجة في الميراث",
                content: [
                  "ترث الزوجة الربع (¼) من تركة زوجها إذا لم يكن له ولد.",
                  "ترث الثمن (⅛) إذا كان له ولد أو ولد ابن وإن نزل.",
                  "إذا تعددت الزوجات، اشتركن في الربع أو الثمن بالسوية.",
                  "لا ترث الزوجة من الأرض والعقار في الأصل (وفق الفقه الجعفري)، ولكنها ترث من قيمتهما النقدية إن بيعت.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "نصيب الأم في الميراث",
                content: [
                  "ترث الأم السدس (⅙) إذا كان للميت ولد أو إخوة.",
                  "ترث الثلث (⅓) إذا لم يكن له ولد ولا إخوة.",
                  "إن كانت الأم وحدها من الأصول ولم يكن وارث سواها، أخذت جميع التركة بعد الحقوق الشرعية.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "نصيب البنت",
                content: [
                  "إذا كانت البنت واحدة، فلها نصف التركة (½).",
                  "إن كانت بنتان أو أكثر، فلهما الثلثان (⅔) من التركة بالتساوي.",
                  "إذا كان مع البنات ذكر (ابن)، فلكل ذكر مثل حظ الأنثيين.",
                  "لا يسقط نصيب البنات بأي حال، إلا إن وُجد حاجب شرعي مثل الأب في حالات محددة.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "ميراث الحفيدة",
                content: [
                  "حفيدة الابن ترث نصيب أبيها إن كان متوفى قبل الجد، بشرط ألا يكون هناك ابن آخر للميت في درجته.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "ميراث الأخوات",
                content: [
                  "للأخت الواحدة نصف التركة إذا لم يكن للميت ولد أو أب.",
                  "للأختين الثلثان، وتقسّم التركة بينهن بالتساوي.",
                  "إذا وُجد أخ مع الأخت، فللذكر مثل حظ الأنثيين.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "ميراث الأم مع الأب",
                content: [
                  "إذا اجتمع الأب والأم دون ولد، للأم الثلث والباقي للأب.",
                  "إذا كان معهما ولد، للأم السدس والباقي للأب.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الوصية",
                content: [
                  "تجوز الوصية بما لا يتجاوز ثلث التركة إلا بإجازة الورثة.",
                  "يجوز أن تكون الوصية لصالح الأقارب أو الغير أو الأعمال الخيرية.",
                  "للمرأة أن تُوصي بمالها كما تشاء ضمن حدود الشرع.",
                  "لا تنفذ الوصية إلا بعد وفاة الموصي وبشروطها المقررة.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الهبة",
                content: [
                  "الهبة تصح من المرأة الراشدة بمالها دون إذن ولي أو زوج.",
                  "لا يجوز الرجوع في الهبة بعد القبض إلا في حالات خاصة يجيزها الشرع.",
                  "يجوز للزوجة أن تهب لزوجها أو أولادها ما شاءت ما لم يقصد بها حرمان الورثة.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الإرث بين الزوجين",
                content: [
                  "يرث كل من الزوجين الآخر إذا توفي أحدهما في عقد صحيح.",
                  "لا توارث بينهما إن كان الطلاق بائنًا وانقضت العدة.",
                  "ترث الزوجة من مؤخر مهرها قبل القسمة إن لم يُؤدَّ في حياته.",
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExpandableCard(BuildContext context,
      {required String title, required List<String> content}) {
    final fullText = content.join("\n• ");

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          iconColor: kDarkLavender,
          collapsedIconColor: kDarkLavender,
          title: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kDarkLavender,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy, size: 20, color: Colors.grey),
                onPressed: () => _copyText(context, fullText),
                tooltip: "نسخ النص",
              ),
            ],
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: content
                    .map(
                      (line) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      "• $line",
                      textAlign: TextAlign.justify,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.6,
                      ),
                    ),
                  ),
                )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

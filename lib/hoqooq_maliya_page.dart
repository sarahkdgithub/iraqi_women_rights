import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HoqooqMaliyaPage extends StatelessWidget {
  const HoqooqMaliyaPage({super.key});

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
            'الحقوق المالية بعد الطلاق',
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
                title: "النفقة الزوجية",
                content: [
                  "النفقة واجبة على الزوج لزوجته بعقد زواج صحيح، وتشمل جميع ما تحتاجه من طعام ولباس ومسكن وعلاج وخدمة بحسب حالها الاجتماعية.",
                  "النفقة لا تسقط عن الزوجة إلا في حال النشوز (امتناعها عن التمكين بلا سبب شرعي).",
                  "لا يُشترط فقر الزوجة لاستحقاق النفقة.",
                  "للزوجة المطالبة بالنفقة الماضية ما لم تُسقطها صراحة.",
                  "يُلزم القاضي الزوج بالنفقة، فإن امتنع وكان موسرًا، أُجبر على أدائها أو فُسخ العقد.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "نفقة المطلقة والمعتدة",
                content: [
                  "المطلقة الرجعية تستحق النفقة والسكن طول فترة العدة.",
                  "المطلقة البائن لا تستحق النفقة إلا إن كانت حاملًا، فتنفق عليها حتى الوضع.",
                  "المعتدة من وفاة زوجها تستحق النفقة من تركته حتى انتهاء العدة، إن لم تُقسم التركة.",
                  "إذا طُلقت المرأة بسبب تقصير أو ضرر من الزوج، استحقت نفقة خاصة وتعويضًا عن الضرر.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "نفقة الحامل",
                content: [
                  "نفقة الحامل واجبة على الزوج سواء كانت في عصمته أو مطلقة طلاقًا رجعيًا أو بائنًا.",
                  "تشمل النفقة الطعام والعلاج والرعاية اللازمة للحمل.",
                  "إن امتنع الزوج عن النفقة على الحامل، جاز للقاضي أن يقدّر نفقتها شهريًا ويأمر بتحصيلها من ماله.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "أجرة الإرضاع",
                content: [
                  "للأم أجرة على إرضاع ولدها إذا طلب الزوج منها ذلك أو كانت مطلقة.",
                  "تُقدّر الأجرة بحسب العرف، وتستحقها شهريًا أو دفعة واحدة حسب الاتفاق.",
                  "إذا لم ترضع الأم، يُستأجر لولدها مرضعة بأجرة عادلة، وتُستوفى من مال الأب.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "أجرة الحضانة",
                content: [
                  "إذا كانت الأم حاضنة بعد الطلاق، جاز لها طلب أجرة على الحضانة بحسب ما يراه القاضي مناسبًا.",
                  "تشمل الأجرة خدمة الطفل والعناية به خلال فترة الحضانة.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الحقوق المالية بعد الطلاق",
                content: [
                  "تستحق المرأة مؤخر الصداق إن لم يُدفع عند العقد أو أثناء الزواج.",
                  "تستحق المهر كاملًا بالدخول أو الخلوة الصحيحة.",
                  "إذا طُلقت قبل الدخول، فلها نصف المهر المسمى.",
                  "إذا لم يسمّ مهر في العقد، فلها مهر المثل.",
                  "لا يجوز للزوج استرداد شيء من المهر إلا برضاها أو في حالة الخلع.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "التعويض عن الضرر",
                content: [
                  "للقاضي تقدير تعويض مالي للزوجة عن الضرر المادي أو المعنوي الناتج عن إساءة معاملة أو ضرب أو طلاق تعسفي.",
                  "يُستوفى التعويض من مال الزوج ويُعدّ دينًا واجب الأداء.",
                  "يحق للزوجة الجمع بين التعويض والنفقة والمهر إن استحقت جميعها.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "النفقة للأولاد بعد الطلاق",
                content: [
                  "نفقة الأولاد واجبة على الأب إلى أن يستغنوا عنها بالعمل أو الزواج.",
                  "لا تسقط النفقة عن الأب بإسقاط الأم لها أو بطلاقها.",
                  "تشمل النفقة مصاريف الدراسة والعلاج وكل ما يحتاجه الطفل.",
                  "في حال وفاة الأب، تُستوفى النفقة من تركته.",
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

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EddaHoqooqhaPage extends StatelessWidget {
  const EddaHoqooqhaPage({super.key});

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
            'العدة وحقوقها',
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
                title: "تعريف العدة",
                content: [
                  "العِدّة: هي المدة التي تتربص فيها المرأة بعد الطلاق أو الوفاة أو انقضاء الزواج المؤقت، التزامًا بالأحكام الشرعية.",
                  "الغاية منها حفظ الأنساب وصيانة حق الزوج السابق وإتاحة المراجعة عند الطلاق الرجعي.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "عدة المطلقة",
                content: [
                  "عدة المطلقة التي تحيض: ثلاث حيضات كاملات بعد الطلاق.",
                  "عدة من لا تحيض: ثلاثة أشهر قمرية.",
                  "عدة الحامل: تنقضي بوضع الحمل.",
                  "المطلقة قبل الدخول بها لا عدة عليها.",
                  "إذا وقع الطلاق في طُهر لم تُجامَع فيه، تُحسب العدة من تاريخ الطلاق.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "عدة المتوفى عنها زوجها",
                content: [
                  "عدة المرأة المتوفى عنها زوجها أربعة أشهر وعشرة أيام كاملة.",
                  "إن كانت حاملًا، فعدتها إلى وضع حملها أيّهما أطول.",
                  "يجب على المعتدة الوفائية التربص في منزل الزوجية وعدم التزين أو الخروج إلا لحاجة ضرورية.",
                  "يجوز لها الخروج للعمل أو الدراسة عند الحاجة بشرط حفظ حدود العدة الشرعية.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "عدة الزواج المؤقت (المتعة)",
                content: [
                  "عدة المنقطعة (المتمتّع بها) حيضتان كاملتان إن كانت تحيض.",
                  "إن لم تكن تحيض، فعدتها خمسة وأربعون يومًا.",
                  "إن كانت حاملًا، فعدتها إلى وضع الحمل.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "عدة الفسخ والخلع والمباراة",
                content: [
                  "عدة المفارقة بالخلع أو المباراة كعدة المطلقة (ثلاث حيضات أو ثلاثة أشهر).",
                  "إن لم يحصل دخول قبل الطلاق أو الخلع، فلا عدة عليها.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "عدة الصغيرة واليائسة",
                content: [
                  "لا عدة على الصغيرة التي لم تبلغ تسع سنين.",
                  "عدة اليائسة (التي انقطع حيضها بعد سن الخمسين) ثلاثة أشهر قمرية.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "أحكام عامة للعدة",
                content: [
                  "لا يجوز للمرأة أن تتزوج أثناء عدتها، والزواج خلالها باطل.",
                  "يحرم التصريح بخطبتها في العدة، ويجوز التعريض غير المباشر للمعتدة من وفاة فقط.",
                  "للزوج مراجعة زوجته في العدة الرجعية دون عقد جديد، ولا يحق له مراجعتها في العدة البائن إلا بعقد ومهر جديدين.",
                  "المعتدة من وفاة زوجها تُعدّ زوجة له في الإرث إن كان موته أثناء الزوجية الصحيحة.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "النفقة أثناء العدة",
                content: [
                  "للمطلقة الرجعية النفقة والسكنى كاملة.",
                  "للمطلقة البائن نفقة إن كانت حاملًا فقط.",
                  "للمعتدة من وفاة زوجها نفقة من تركته إن لم تُقسم التركة بعد.",
                  "إذا كانت العدة بسبب فسخ لعذر من الزوج (كالعجز أو الإضرار)، تُعطى الزوجة كامل حقوقها المالية.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "مكان الاعتداد",
                content: [
                  "الأصل أن تعتد المرأة في منزلها الذي طلقت فيه، ولا يجوز إخراجها منه إلا لعذر شرعي.",
                  "يجوز للمعتدة من وفاة زوجها أن تبقى في بيتها أو تنتقل إذا خافت ضررًا أو لم يكن لها مأوى.",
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

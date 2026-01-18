import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TalaqFaskhPage extends StatelessWidget {
  const TalaqFaskhPage({super.key});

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
            'الطلاق والفسخ',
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
                title: "أنواع الطلاق",
                content: [
                  "الطلاق حلّ لعقد الزواج الصحيح بألفاظ مخصوصة صادرة من الزوج المختار العاقل القاصد.",
                  "لا يصح الطلاق من الصبي أو المجنون أو المكره.",
                  "لا يقع الطلاق إلا بحضور شاهدين عدلين وسماع الصيغة الشرعية.",
                  "الطلاق نوعان: رجعي وبائن.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الطلاق الرجعي",
                content: [
                  "الطلاق الرجعي لا يُزيل الزوجية فورًا، ويجوز للزوج مراجعة زوجته أثناء العدة دون عقد جديد.",
                  "تكون الزوجة في حكم الزوجة ما دامت في العدة، ولها النفقة والسكن.",
                  "إذا انقضت العدة دون مراجعة، صار الطلاق بائنًا.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الطلاق البائن",
                content: [
                  "البائن يُزيل الزوجية فور وقوعه ولا تحل المطلقة إلا بعقد جديد.",
                  "الطلاق البائن نوعان:",
                  "1. بينونة صغرى: لا تحل إلا بعقد ومهر جديدين بعد انتهاء العدة.",
                  "2. بينونة كبرى: لا تحل للزوج حتى تنكح زوجًا غيره ويدخل بها ثم يفارقها.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الخلع والمباراة",
                content: [
                  "الخلع: طلاق يقع برضا الزوجين عندما تكره الزوجة العيش مع زوجها وتفتدي نفسها بعوض مالي.",
                  "يشترط في الخلع رضا الطرفين وذكر العوض في العقد.",
                  "المباراة: طلاق باتفاق الطرفين مع كراهة كل منهما للآخر دون اشتراط العوض من الزوجة.",
                  "في كلا الحالتين، لا رجعة بعد الطلاق إلا بعقد جديد.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الطلاق بالوكالة",
                content: [
                  "يجوز للزوج أن يُوكّل زوجته في تطليق نفسها، توكيلًا عامًا أو مشروطًا.",
                  "إذا فوّضها بالطلاق، فلها أن تطلق نفسها متى شاءت دون إذنه.",
                  "الطلاق الصادر من الزوجة بصفتها وكيلة يقع صحيحًا وله أثره الشرعي الكامل.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الفسخ القضائي",
                content: [
                  "للقاضي فسخ عقد الزواج في الحالات الآتية:",
                  "1. إذا امتنع الزوج عن النفقة أو تعذّر تحصيلها منه.",
                  "2. إذا أضرّ بالزوجة ضررًا جسيمًا ماديًا أو معنويًا.",
                  "3. إذا هجر الزوج زوجته مدة طويلة دون عذر أو قصد الإضرار.",
                  "4. إذا كان الزوج مصابًا بعيب يمنع المعاشرة أو يسبب نفورًا دائمًا.",
                  "بعد الحكم بالفسخ، تستحق الزوجة جميع حقوقها المالية الشرعية.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الطلاق في حال الغياب",
                content: [
                  "إذا غاب الزوج أكثر من سنة ولم يترك نفقة أو تواصل، جاز للزوجة رفع دعوى الطلاق للغياب.",
                  "على القاضي أن يتحقق من غياب الزوج، فإن لم يثبت له عذر، حكم بالطلاق.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الطلاق بالإعسار أو الامتناع عن النفقة",
                content: [
                  "إذا امتنع الزوج عن الإنفاق وأُثبت إعساره، فللقاضي أن يمهله مدة محددة، فإن لم يُنفق طلّق القاضي الزوجة.",
                  "إذا كان موسرًا وامتنع عن النفقة عمدًا، يُلزم بها فورًا أو يُطلق عليه القاضي.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الحقوق بعد الطلاق",
                content: [
                  "المطلقة الرجعية تستحق النفقة والسكن طوال العدة.",
                  "المطلقة البائن لا نفقة لها إلا إذا كانت حاملًا.",
                  "تستحق الزوجة مؤخر المهر إن لم يُدفع سابقًا.",
                  "تبقى حضانة الأطفال مع الأم حتى سن السابعة، إلا إذا ثبت عدم صلاحها.",
                  "للزوجة الحق في إثبات نسب أولادها بعد الطلاق بالطرق الشرعية والعلمية.",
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
              Expanded( // ✅ هذا السطر هو الذي يمنع الخطأ
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kDarkLavender,
                  ),
                  overflow: TextOverflow.ellipsis, // يمنع تجاوز النص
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

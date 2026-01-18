import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HoqooqAlZawjaPage extends StatelessWidget {
  const HoqooqAlZawjaPage({super.key});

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
            'حقوق الزوجة',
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
                title: "الحقوق المتبادلة بين الزوجين",
                content: [
                  "يجب على الزوجين المعاشرة بالمعروف، والتعاون على الحياة المشتركة، وإقامة الأسرة على المودة والرحمة.",
                  "لا يجوز لأي من الطرفين إيذاء الآخر قولًا أو فعلًا.",
                  "يلتزم الزوج بالإنفاق، وتلتزم الزوجة بتمكينه من حقوقه الشرعية في حدود المعروف.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "النفقة الواجبة",
                content: [
                  "تجب النفقة على الزوج لزوجته ولو كانت غنية.",
                  "تشمل النفقة الطعام، الكسوة، المسكن، العلاج، وكل ما تحتاجه بحسب حالها الاجتماعي.",
                  "تسقط النفقة فقط إذا امتنعت الزوجة عن التمكين بلا مبرر شرعي (نشوز).",
                  "للزوجة المطالبة بالنفقة عن المدة الماضية ما لم تسقط بالإبراء أو الحكم القضائي.",
                  "يجوز للقاضي الحكم بنفقة شهرية تتناسب مع دخل الزوج.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "السكن",
                content: [
                  "يجب على الزوج أن يهيئ لزوجته مسكنًا لائقًا مستقلًا بحسب العرف.",
                  "لا يجوز إلزام الزوجة بالسكن مع أهل الزوج أو غيرهم إلا برضاها.",
                  "للزوجة حق الامتناع عن الانتقال إلى مسكن آخر إن كان فيه ضرر أو مخالفة للشرط.",
                  "إذا امتنع الزوج عن توفير المسكن، جاز للزوجة المطالبة بالنفقة والسكن أمام القاضي.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "المعاشرة والحقوق الخاصة",
                content: [
                  "يجب على الزوج أن يعاشر زوجته بالمعروف ولا يهجرها بغير سبب شرعي.",
                  "لا يجوز له هجرها أكثر من أربعة أشهر إلا بعذر أو رضاها.",
                  "يحرم ضرب الزوجة أو إيذاؤها، وللقاضي أن يتخذ الإجراءات الشرعية بحق المعتدي.",
                  "لا يجوز للزوج الامتناع عن المعاشرة دون مبرر، وتُعدّ إساءة معاملة موجبة للطلاق القضائي.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الاستقلال المالي والشخصي",
                content: [
                  "للمرأة ذمة مالية مستقلة، تملك التصرف بأموالها دون إذن زوجها.",
                  "لا يجوز للزوج إجبارها على التنازل عن مهرها أو مالها.",
                  "يجوز لها العمل أو الدراسة إذا لم يتعارض مع واجباتها الشرعية أو اتفاق العقد.",
                  "لا ولاية للزوج على مال زوجته أو تصرفاتها المالية.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "خروج الزوجة من البيت",
                content: [
                  "لا يجوز للزوج منع زوجته من زيارة والديها أو صلة رحمها ما لم يكن في ذلك ضرر بيّن.",
                  "يجوز لها الخروج لقضاء حاجاتها أو العمل المباح ضمن حدود الشرع.",
                  "للزوجة حق مراجعة القضاء إذا استُعمل المنع تعسفًا أو للإضرار بها.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "التعدد",
                content: [
                  "يجوز للزوج التعدد حتى أربع زوجات بشرط العدل بينهن في النفقة والمبيت والمعاملة.",
                  "للزوجة أن تشترط في العقد ألّا يتزوج عليها، فيصبح الشرط ملزمًا له شرعًا.",
                  "إذا خالف الشرط، يبقى الزواج صحيحًا، لكن للزوجة حق الفسخ أو المطالبة بالتعويض.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "المرض والعجز",
                content: [
                  "إذا أُصيب أحد الزوجين بمرض يمنع من المعاشرة أو يسبب ضررًا جسيمًا، جاز للآخر طلب الفسخ.",
                  "إذا امتنع الزوج عن علاج نفسه أو امتنع عن النفقة بسبب مرض دائم، يحق للزوجة رفع دعوى الطلاق للضرر.",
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kDarkLavender,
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

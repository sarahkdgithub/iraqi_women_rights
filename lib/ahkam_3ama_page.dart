import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Ahkam3amaPage extends StatelessWidget {
  const Ahkam3amaPage({super.key});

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
            'الأحكام العامة',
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
                title: "الأهلية القانونية للمرأة",
                content: [
                  "المرأة الكاملة الأهلية (البالغة العاقلة) مستقلة في ذمتها المالية والشرعية.",
                  "لها أن تبرم العقود، وتبيع وتشتري، وتملك وتتصرف في أموالها دون إذن من أحد.",
                  "تصحّ منها جميع التصرفات الشرعية من زواج وطلاق ووقف وهبة ووصية ضمن حدود الشرع.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الولاية العامة والخاصة",
                content: [
                  "الولاية على النفس تكون للمرأة نفسها إذا كانت راشدة.",
                  "لا ولاية لأحد عليها في اختيار الزواج أو فسخه إذا بلغت سن الرشد.",
                  "إذا كانت قاصرة أو فاقدة الأهلية، تكون الولاية للأب أو الجد، فإن لم يوجدا فللقاضي الشرعي.",
                  "للمرأة ولاية على أبنائها في التعليم والعلاج في حال غياب الأب أو فقدانه الأهلية.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "القوامة",
                content: [
                  "القوامة للرجل على الأسرة في الإدارة العامة والنفقة والحماية، لكنها لا تنفي حق المرأة في المشاركة في القرار الأسري.",
                  "لا يجوز استعمال القوامة للإساءة أو الإكراه، ومن فعل ذلك يُعدّ متعديًا ويحاسب شرعًا.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الشهادة",
                content: [
                  "شهادة المرأة مقبولة في جميع القضايا المدنية والأحوال الشخصية فيما تختص به النساء.",
                  "في المسائل المالية، تقبل شهادة امرأتين مع رجل واحد.",
                  "في مسائل الولادة والرضاع والحيض والنفاس والعدة، تُقبل شهادة النساء وحدهنّ.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الحماية من الضرر والعنف",
                content: [
                  "يحرم إيذاء المرأة بأي نوع من أنواع العنف الجسدي أو اللفظي أو النفسي.",
                  "يجوز للمرأة رفع دعوى أمام القاضي الشرعي لردّ الضرر وإلزام الزوج أو الولي بالكفّ عنه.",
                  "للقاضي أن يحكم بالتفريق أو التعويض عند ثبوت الضرر أو الإهانة أو التهديد.",
                  "تُعدّ إساءة المعاملة سببًا مشروعًا للفسخ أو الطلاق القضائي.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "التعويض والضمان",
                content: [
                  "تستحق المرأة التعويض عن كل ضرر لحق بها من فعل الزوج أو منعه أو طلاقه التعسفي.",
                  "يقدَّر التعويض حسب نوع الضرر ومدى تأثيره المادي والمعنوي.",
                  "يُعدّ التعويض دينًا في ذمة الزوج واجب الأداء، ويُستوفى عبر القضاء الشرعي.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الحبس والنفقة أثناء النزاع",
                content: [
                  "للقاضي أن يحكم بنفقة مؤقتة للمرأة أثناء نظر الدعوى الزوجية أو الطلاق.",
                  "إذا حُبس الزوج بسبب امتناعه عن النفقة، تبقى النفقة جارية من ماله أو من كفالته المالية.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "السفر والإقامة",
                content: [
                  "لا يجوز للزوج منع زوجته من السفر إلا لسبب شرعي معتبر أو إذا تعارض مع حقوقه الشرعية.",
                  "للمرأة السفر للحج أو العمرة أو العلاج أو الدراسة بإذن وليّها إن كانت غير مأمونة السفر، وإلا فلها الاستقلال إذا كانت رشيدة.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "التعليم والعمل",
                content: [
                  "التعليم حق للمرأة وواجب في حدود الشرع، ولا يجوز منعه إلا إذا كان فيه ضرر بيّن.",
                  "يجوز للمرأة العمل في المجالات المباحة شرعًا دون إذن الزوج إن لم يتعارض مع واجباتها الزوجية.",
                  "للمرأة الحق في أجرها الكامل عن عملها ولا يجوز للزوج المطالبة به.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "أحكام ختامية",
                content: [
                  "تُعامل المرأة في القضاء معاملة تحفظ كرامتها وخصوصيتها.",
                  "للقاضي الاستماع إلى المرأة في جلسة خاصة عند الضرورة.",
                  "كل نص يخالف حقوق المرأة الثابتة شرعًا يُفسَّر بما يوافق العدالة والمصلحة الشرعية.",
                  "لا يجوز التمييز ضد المرأة في تطبيق الأحكام القضائية.",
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

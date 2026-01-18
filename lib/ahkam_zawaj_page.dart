import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AhkamZawajPage extends StatelessWidget {
  const AhkamZawajPage({super.key});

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
            'أحكام الزواج والولاية',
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
                title: "تعريف الزواج وأركانه",
                content: [
                  "الزواج عقد شرعي بين رجل وامرأة على وجه الدوام أو المدة المعلومة (المتعة)، غايته إنشاء علقة زوجية قائمة على المودة والرحمة.",
                  "لا يصح العقد إلا بإيجاب من أحد الطرفين وقبول من الآخر، ويشترط تعيين الزوجين، وصيغة دالة على الإنشاء، وحضور شاهدين عدلين في الزواج الدائم.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "أهلية المرأة في الزواج",
                content: [
                  "يشترط في المرأة أن تكون مسلمة إذا كان الزوج مسلمًا.",
                  "يشترط رضا المرأة البكر والثيّب، ولا يجوز إجبارها على الزواج من غير رضاها الصريح.",
                  "للمرأة البالغة الرشيدة حق تزويج نفسها إذا امتنعت ولاية الأب أو الجدّ دون مبرر شرعي.",
                  "لا ولاية لأحد على المرأة البالغة العاقلة الرشيدة إلا إذا فوّضت ذلك باختيارها.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الولاية في النكاح",
                content: [
                  "الولاية في زواج البكر على الأب أو الجد من الأب، فإن فقدا أو امتنعا عن تزويجها من كفء، تنتقل الولاية إلى القاضي الشرعي.",
                  "تسقط الولاية إذا كان الوليّ غير عدل، أو امتنع دون سبب شرعي.",
                  "الولاية في زواج الثيب (المطلقة أو الأرملة) للمرأة نفسها فقط.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الشروط في عقد الزواج",
                content: [
                  "يجوز اشتراط أي شرط لا يخالف مقتضى العقد، مثل:",
                  "أن تكون الزوجة وكيلة عن نفسها في الطلاق.",
                  "أن لا يتزوج الزوج عليها.",
                  "أن تسكن في دار مستقلة أو بلد معين.",
                  "أن تعمل أو تدرس متى شاءت ما لم يتعارض مع واجباتها الشرعية.",
                  "الشروط الملزمة واجبة الوفاء، ومن أخلّ بها يتحمّل الأثر الشرعي المترتب.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الزواج المؤقت (المتعة)",
                content: [
                  "يصح بعقد محدد المدة والمهر المعلوم.",
                  "لا يقع فيه طلاق، وتنتهي العلاقة بانتهاء المدة.",
                  "يشترط رضا المرأة وذكر الأجل والمهر في العقد.",
                  "لا يجوز الجمع بين أكثر من أربع زوجات في الدائم، أما في المؤقت فالمحدودية بعدم القدرة على العدل والإنفاق.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "المحرّمات من النساء",
                content: [
                  "يحرم الزواج بالأم والجدة، والبنت والحفيدة، والأخت والعمة والخالة، وبنات الأخ والأخت.",
                  "يحرم الجمع بين المرأة وعمتها أو خالتها.",
                  "تحرم زوجة الأب وزوجة الابن، والمطلقة ثلاثًا حتى تنكح زوجًا غيره.",
                  "تحرم المرأة المعتدة من غيره حتى تنقضي عدتها.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "بطلان الزواج",
                content: [
                  "يبطل الزواج إذا خلا من رضا أحد الطرفين، أو من الإيجاب والقبول، أو إذا كان أحد الطرفين في عدّة.",
                  "يبطل زواج المسلمة من غير المسلم، أو المسلمة المكرهة، أو العقد الصادر عن وليّ دون إذنها.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "المهر (الصداق)",
                content: [
                  "المهر حق واجب للزوجة بمجرد العقد الصحيح.",
                  "يصح أن يكون حالًا أو مؤجلاً أو مقسومًا بينهما.",
                  "للزوجة الامتناع عن التمكين حتى تقبض مهرها الحال.",
                  "لا يجوز للزوج مطالبتها بردّ المهر إلا في الخلع أو الفسخ القضائي.",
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


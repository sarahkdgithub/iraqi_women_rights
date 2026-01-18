import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NafqaHadanaArdaaPage extends StatelessWidget {
  const NafqaHadanaArdaaPage({super.key});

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
            'النفقة والحضانة والإرضاع',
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
                title: "الحضانة وحق الأم",
                content: [
                  "الحضانة حفظ الطفل ورعايته وتربيته بما يحقق مصلحته في دينه ودنياه.",
                  "الأم أحق بحضانة ولدها ذكراً كان أو أنثى حتى يتم السابعة من عمره ما لم يثبت عدم صلاحها لذلك.",
                  "بعد بلوغ الطفل سبع سنوات، تنتقل الحضانة إلى الأب إن كان أصلح لمصلحة الطفل.",
                  "إذا كانت الأم أصلح من الأب أو ثبت تقصير الأب، جاز للقاضي أن يبقي الحضانة عند الأم.",
                  "لا تسقط حضانة الأم إلا بأحد الأسباب الآتية:",
                  "1. إصابتها بمرض يمنعها من الرعاية.",
                  "2. فساد الأخلاق بما يضرّ بالطفل.",
                  "3. زواجها من رجل أجنبي عن الطفل، إلا إن رأى القاضي مصلحة ببقاء الطفل معها.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "حضانة الطفل بعد وفاة أحد الأبوين",
                content: [
                  "إذا توفي الأب، تكون الحضانة للأم، ما لم تسقط بأحد الأسباب الشرعية.",
                  "إذا توفيت الأم، تنتقل الحضانة إلى الجدة من جهة الأم، ثم الجدة من جهة الأب، ثم الأقرب فالأقرب.",
                  "في جميع الأحوال، يُراعى في الحضانة مصلحة الطفل أولًا.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "حق الرؤية والتواصل",
                content: [
                  "لكل من الأبوين حق في رؤية الطفل ومحادثته وتواصله معه.",
                  "لا يجوز منع أحد الأبوين من رؤية الطفل إلا بحكم قضائي مسبب.",
                  "للقاضي تحديد أوقات الرؤية وزيارات الأبناء إذا كان الوالدان منفصلين.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "النفقة على الطفل المحضون",
                content: [
                  "نفقة الطفل واجبة على الأب وتشمل المأكل والملبس والتعليم والعلاج وكل ما يلزمه لحياة كريمة.",
                  "إذا عجز الأب عن النفقة، تُستوفى من أمواله إن وُجدت، أو يُلزم ذووه بها مؤقتًا إلى أن يُيسر.",
                  "للأم حق المطالبة بنفقة الطفل ما دامت الحضانة عندها.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الإرضاع",
                content: [
                  "الأم أحق بإرضاع ولدها إن رغبت، ولا يجوز منعها منه ما دام لم يضرّ بالطفل.",
                  "إذا لم ترغب الأم في الإرضاع، يجوز استئجار مرضعة بأجرة عادلة.",
                  "إن أرضعت الأم ولدها بطلب من الأب، فلها أجرة المثل.",
                  "تستمر فترة الإرضاع حولين كاملين إذا اقتضت مصلحة الطفل ذلك.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "الولاية على الأطفال",
                content: [
                  "الولاية على الطفل بعد الطلاق للأب، إلا إذا ثبت عجزه أو ضرره، فتنقل للأم أو لوليّ من قبل القاضي.",
                  "تشمل الولاية إدارة شؤون التعليم والعلاج والقرارات الحياتية الأساسية.",
                  "لا يجوز للأب أو الأم إسقاط الولاية عن الآخر إلا بقرار قضائي.",
                  "في حالة غياب الأب، يجوز للأم مراجعة الدوائر الرسمية والمحاكم بالنيابة عن الطفل بعد إذن القاضي.",
                ],
              ),
              _buildExpandableCard(
                context,
                title: "إسقاط الحضانة أو الولاية",
                content: [
                  "تسقط الحضانة أو الولاية بقرار قضائي إذا ثبت الإهمال أو إساءة معاملة الطفل.",
                  "يجوز استرداد الحضانة بعد زوال السبب الذي أدى إلى إسقاطها.",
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

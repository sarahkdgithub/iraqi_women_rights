
import 'package:flutter/material.dart';
import 'ahkam_zawaj_page.dart'; // ✅ صفحة أحكام الزواج والولاية
import 'hoqooq_al_zawja_page.dart'; // ✅ صفحة حقوق الزوجة
import 'talaq_faskh_page.dart'; // ✅ صفحة الطلاق والفسخ
import 'edda_hoqooqha_page.dart'; // ✅ صفحة العدة وحقوقها
import 'nafqa_hadana_ardaa_page.dart'; // ✅ صفحة النفقة والحضانة والإرضاع
import 'hoqooq_maliya_page.dart'; // ✅ صفحة الحقوق المالية بعد الطلاق
import 'irth_wasiya_page.dart'; // ✅ صفحة الإرث والوصاية
import 'ahkam_3ama_page.dart'; // ✅ صفحة الأحكام العامة

const Color kDarkLavender = Color(0xFF76579D); // بنفسجي غامق
const Color kLightLavender = Color(0xFFEDE7F6); // بنفسجي فاتح جداً

class PersonalStatusPage extends StatelessWidget {
const PersonalStatusPage({super.key});

@override
Widget build(BuildContext context) {
return Directionality(
textDirection: TextDirection.rtl,
child: Scaffold(
appBar: AppBar(
backgroundColor: kDarkLavender,
centerTitle: true,
iconTheme: const IconThemeData(color: Colors.white),
title: const Text(
'قانون الأحوال الشخصية',
style: TextStyle(
fontSize: 20,
fontWeight: FontWeight.bold,
color: Colors.white,
fontFamily: 'Roboto',
),
),
),
backgroundColor: Colors.white,
body: SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
child: Column(
crossAxisAlignment: CrossAxisAlignment.center,
children: [
// ✅ المقدمة
Container(
width: double.infinity,
padding: const EdgeInsets.all(14),
decoration: BoxDecoration(
color: kLightLavender,
borderRadius: BorderRadius.circular(12),
border: Border.all(color: kDarkLavender, width: 1),
),
child: const Text(
'تهدف هذه النسخة إلى التوعية والتعليم وليست بديلاً عن النص القضائي الرسمي، '
'ولا يجوز اعتمادها في التوثيق أو الحكم القضائي، وإنما كمرجع فهم وتطبيق عملي للأحكام.',
textAlign: TextAlign.justify,
style: TextStyle(
fontSize: 15,
color: Colors.black87,
height: 1.6,
fontFamily: 'Roboto',
),
),
),

const SizedBox(height: 30),

// ✅ المستطيلات (العناوين الصحيحة + التنقل)
_CategoryButton(
title: "أحكام الزواج والولاية",
onTap: () {
Navigator.push(context,
MaterialPageRoute(builder: (_) => AhkamZawajPage()));
},
),
_CategoryButton(
title: "حقوق الزوجة",
onTap: () {
Navigator.push(context,
MaterialPageRoute(builder: (_) => HoqooqAlZawjaPage()));
},
),
_CategoryButton(
title: "الطلاق والفسخ",
onTap: () {
Navigator.push(context,
MaterialPageRoute(builder: (_) => TalaqFaskhPage()));
},
),

_CategoryButton(
title: "العدة وحقوقها",
onTap: () {
Navigator.push(context,
MaterialPageRoute(builder: (_) => EddaHoqooqhaPage()));
},
),
_CategoryButton(
title: "النفقة والحضانة والإرضاع",
onTap: () {
Navigator.push(context,
MaterialPageRoute(builder: (_) => NafqaHadanaArdaaPage()));
},
),
_CategoryButton(
title: "الحقوق المالية بعد الطلاق",
onTap: () {
Navigator.push(context,
MaterialPageRoute(builder: (_) => HoqooqMaliyaPage()));
},
),
_CategoryButton(
title: "الإرث والوصاية",
onTap: () {
Navigator.push(context,
MaterialPageRoute(builder: (_) => IrthWasiyaPage()));
},
),
_CategoryButton(
title: "الأحكام العامة",
onTap: () {
Navigator.push(context,
MaterialPageRoute(builder: (_) => Ahkam3amaPage()));
},
),
],
),
),
),
),
);
}
}

// ✅ تصميم المستطيلات
class _CategoryButton extends StatelessWidget {
final String title;
final VoidCallback onTap;

const _CategoryButton({
  required this.title,
  required this.onTap,
  super.key,
});



@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.symmetric(vertical: 6),
child: SizedBox(
width: double.infinity,
child: ElevatedButton(
onPressed: onTap,
style: ElevatedButton.styleFrom(
backgroundColor: kDarkLavender,
foregroundColor: Colors.white,
minimumSize: const Size.fromHeight(56),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(24),
),
elevation: 4,
  shadowColor: kDarkLavender.withValues(alpha: 0.4),

),
child: Text(
title,
style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
),
),
),
);
}
}
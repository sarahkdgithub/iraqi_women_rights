import 'package:flutter/material.dart';
import 'civil_rights_page.dart';
import 'political_rights_page.dart';
import 'social_rights_page.dart';
import 'economic_rights_page.dart';
import 'cultural_education_rights_page.dart';
import 'freedoms_page.dart';
import 'personal_status_page.dart';
import 'home_page.dart';

const Color kDarkLavender = Color(0xFF76579D);

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        // سهم الرجوع (كما هو)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kDarkLavender),
          onPressed: () => Navigator.pop(context),
        ),

        // أيقونة Home مزحوفة قليلًا لليسار
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: IconButton(
              icon: const Icon(
                Icons.home,
                size: 30,
                color: kDarkLavender,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomePage(),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              const Text(
                "القوانين والحريات",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 55),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _CategoryButton(
                        title: "الحقوق المدنية",
                        onTap: () => _go(context, const CivilRightsPage()),
                      ),
                      _CategoryButton(
                        title: "الحقوق السياسية",
                        onTap: () => _go(context, const PoliticalRightsPage()),
                      ),
                      _CategoryButton(
                        title: "الحقوق الاجتماعية",
                        onTap: () => _go(context, const SocialRightsPage()),
                      ),
                      _CategoryButton(
                        title: "الحقوق الاقتصادية",
                        onTap: () => _go(context, const EconomicRightsPage()),
                      ),
                      _CategoryButton(
                        title: "الحقوق الثقافية والتعليمية",
                        onTap: () =>
                            _go(context, const CulturalEducationRightsPage()),
                      ),
                      _CategoryButton(
                        title: "الحريات",
                        onTap: () => _go(context, const FreedomsPage()),
                      ),
                      _CategoryButton(
                        title: "قانون الأحوال الشخصية",
                        onTap: () =>
                            _go(context, const PersonalStatusPage()),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void _go(BuildContext context, Widget page) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => page),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _CategoryButton({required this.title, required this.onTap});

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
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

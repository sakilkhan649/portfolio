// =============================================================================
// File: test/widget_test.dart
// Purpose: Comprehensive smoke tests verifying PortfolioApp and all sections
//          build and render cleanly without layout overflow or timer errors,
//          using GetX for state management.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:portfolio/main.dart';
import 'package:portfolio/controllers/portfolio_controller.dart';
import 'package:portfolio/widgets/navbar.dart';
import 'package:portfolio/widgets/hero_section.dart';
import 'package:portfolio/widgets/about_section.dart';
import 'package:portfolio/widgets/skills_section.dart';
import 'package:portfolio/widgets/projects_section.dart';
import 'package:portfolio/widgets/experience_section.dart';
import 'package:portfolio/widgets/education_section.dart';
import 'package:portfolio/widgets/contact_section.dart';
import 'package:portfolio/widgets/footer.dart';

void main() {
  setUpAll(() {
    Animate.restartOnHotReload = false;
    Animate.defaultDuration = Duration.zero;
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Portfolio app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    expect(find.text('Sakil Hossen'), findsWidgets);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('AboutSection renders bio correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GetMaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(child: AboutSection()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ABOUT ME'), findsOneWidget);
    expect(find.text('Passionate About Clean Code & Proportional Design'), findsOneWidget);
  });

  testWidgets('SkillsSection renders skills correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GetMaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(child: SkillsSection()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Technical Skills'), findsOneWidget);
    expect(find.text('Flutter & Dart'), findsOneWidget);
    expect(find.text('Tool Stack'), findsOneWidget);
    expect(find.text('VS Code'), findsOneWidget);
    expect(find.text('Android Studio'), findsOneWidget);
    expect(find.text('Figma'), findsOneWidget);
  });

  testWidgets('ProjectsSection renders projects correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GetMaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(child: ProjectsSection()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('FEATURED PROJECTS'), findsOneWidget);
    expect(find.text('COP UK- PIWC Stoneyburn'), findsOneWidget);
    expect(find.text('Ekkali'), findsOneWidget);
    expect(find.text('DramaBox'), findsOneWidget);
  });

  testWidgets('ContactSection and Footer render correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GetMaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                ContactSection(),
                Footer(),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('GET IN TOUCH'), findsOneWidget);
    expect(
        find.text('© 2026 Sakil Hossen. All rights reserved.'),
        findsOneWidget);
    expect(
        find.text(
            'Special thanks to Flutter, Dart, GetX, and ScreenUtil for empowering the development of this portfolio.'),
        findsOneWidget);
  });

  testWidgets('ExperienceSection and EducationSection render correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GetMaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                ExperienceSection(),
                EducationSection(),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Work Experience'), findsOneWidget);
    expect(find.text('Education & Certifications'), findsOneWidget);
    expect(find.text('Verified Course & Diploma Certificates'), findsOneWidget);
    expect(
        find.text('App Development with Flutter Course Complete Certificate'),
        findsOneWidget);
    expect(
        find.text(
            'Diploma in Computer Science & Technology Complete Certificate'),
        findsOneWidget);
    expect(
        find.textContaining('SparkTech Agency (Btupia Group)'), findsWidgets);
    expect(find.textContaining('BDCalling Academy'), findsWidgets);
    expect(
        find.textContaining('Northern University Bangladesh'), findsWidgets);
    expect(find.textContaining('Feni Polytechnic Institute'), findsWidgets);
  });

  testWidgets('HeroSection and Navbar render correctly',
      (WidgetTester tester) async {
    Get.put(PortfolioController());
    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(80),
            child: Navbar(
              navItems: const [
                'Home',
                'About',
                'Skills',
                'Projects',
                'Experience',
                'Education',
                'Contact'
              ],
              onNavTap: (_) {},
            ),
          ),
          body: SingleChildScrollView(
            child: HeroSection(
              onExploreProjects: () {},
              onContactTap: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text("Hi, I'm Sakil Hossen"), findsOneWidget);
  });
}

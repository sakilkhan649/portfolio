// =============================================================================
// File: lib/screens/home_screen.dart
// Purpose: Main screen that combines all portfolio sections (Navbar, Hero,
//          About, Skills, Projects, Contact, and Footer) with smooth scrolling
//          navigation and reactive active section highlighting using GetX.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/portfolio_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/navbar.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/education_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/footer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PortfolioController controller = Get.put(PortfolioController());

    return Obx(
      () {
        final _ = controller.isDarkMode.value;
        return Scaffold(
          backgroundColor: AppTheme.background,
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
              onNavTap: controller.scrollToSection,
            ),
          ),
          body: MouseRegion(
            cursor: SystemMouseCursors.none,
            onHover: (event) => controller.updateMousePosition(event.position),
            child: Stack(
              children: [
                // 1. BACKGROUND LAYER: Soft Ambient Glow Spotlight (260x260)
                if (AppTheme.isDesktop(context))
                  Obx(() {
                    final pos = controller.mousePosition.value;
                    return AnimatedPositioned(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOutCubic,
                      left: pos.dx - 130,
                      top: pos.dy - 130,
                      child: IgnorePointer(
                        child: Container(
                          width: 260,
                          height: 260,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppTheme.primaryAccent.withValues(
                                    alpha: controller.isDarkMode.value
                                        ? 0.15
                                        : 0.08),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),

                // 2. MAIN SCROLLABLE WEBSITE CONTENT (MIDDLE LAYER)
                SingleChildScrollView(
                  controller: controller.scrollController,
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      HeroSection(
                        key: controller.heroKey,
                        onExploreProjects: () => controller.scrollToSection(3),
                        onContactTap: () => controller.scrollToSection(6),
                      ),
                      AboutSection(key: controller.aboutKey),
                      SkillsSection(key: controller.skillsKey),
                      ProjectsSection(key: controller.projectsKey),
                      ExperienceSection(key: controller.experienceKey),
                      EducationSection(key: controller.educationKey),
                      ContactSection(key: controller.contactKey),
                      Footer(),
                    ],
                  ),
                ),

                // 3. FOREGROUND CURSOR LAYERS: Always ON TOP of all containers
                if (AppTheme.isDesktop(context)) ...[
                  // Layer B: Outer Cyber-Golden Trailing Halo Ring (44x44)
                  Obx(() {
                    final pos = controller.mousePosition.value;
                    return AnimatedPositioned(
                      duration: const Duration(milliseconds: 160),
                      curve: Curves.easeOutCubic,
                      left: pos.dx - 22,
                      top: pos.dy - 22,
                      child: IgnorePointer(
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppTheme.primaryAccent.withValues(alpha: 0.08),
                            border: Border.all(
                              color: AppTheme.primaryAccent.withValues(alpha: 0.75),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryAccent.withValues(alpha: 0.35),
                                blurRadius: 14,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),

                  // Layer C: Inner Neon Solid Gold Core Dot (10x10 - Zero Latency)
                  Obx(() {
                    final pos = controller.mousePosition.value;
                    return Positioned(
                      left: pos.dx - 5,
                      top: pos.dy - 5,
                      child: IgnorePointer(
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppTheme.primaryAccent,
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryAccent,
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

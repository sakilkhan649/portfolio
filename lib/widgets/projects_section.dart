// =============================================================================
// File: lib/widgets/projects_section.dart
// Purpose: Projects section displaying featured apps in a proportional grid
//          with reactive GetX category filtering pills.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import '../controllers/portfolio_controller.dart';
import '../models/project_model.dart';
import '../theme/app_theme.dart';
import 'project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PortfolioController());
    final width = MediaQuery.of(context).size.width;
    final horizontalPadding = AppTheme.getHorizontalPadding(context);

    int crossAxisCount = 3;
    if (width < 768) {
      crossAxisCount = 1;
    } else if (width < 1200) {
      crossAxisCount = 2;
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ===================================================================
          // 1. SECTION HEADER
          // ===================================================================
          Text(
            'FEATURED PROJECTS',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.primaryAccent,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Real-World Mobile & Web Applications',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 12),
          Container(
            width: 60,
            height: 4,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 32),

          // ===================================================================
          // 2. GETX REACTIVE CATEGORY FILTER PILLS
          // ===================================================================
          Obx(
            () => Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: controller.categories.map((category) {
                final isSelected =
                    controller.selectedCategory.value == category;
                return InkWell(
                  onTap: () => controller.filterByCategory(category),
                  borderRadius: BorderRadius.circular(25),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppTheme.primaryAccent
                          : AppTheme.cardColor,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: isSelected
                            ? AppTheme.primaryAccent
                            : AppTheme.borderColor,
                      ),
                    ),
                    child: Text(
                      category,
                      style: TextStyle(
                        color: isSelected
                            ? AppTheme.background
                            : AppTheme.textPrimary,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 40),

          // ===================================================================
          // 3. RESPONSIVE PROJECT CARDS GRID (GETX REACTIVE + ANIMATED SWITCHER)
          // ===================================================================
          Obx(
            () => AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.05),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: KeyedSubtree(
                key: ValueKey(controller.selectedCategory.value),
                child: _buildProjectsGrid(
                  controller.filteredProjects,
                  crossAxisCount,
                  controller.selectedCategory.value,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectsGrid(
    List<ProjectModel> projects,
    int columns,
    String category,
  ) {
    if (projects.isEmpty) {
      return const SizedBox();
    }

    if (columns == 1) {
      return Column(
        children: [
          for (int i = 0; i < projects.length; i++) ...[
            ProjectCard(project: projects[i])
                .animate(
                  key: ValueKey('${projects[i].title}_$category'),
                  delay: (100 * i).ms,
                )
                .fadeIn(duration: 500.ms, curve: Curves.easeOutCubic)
                .scale(
                  begin: const Offset(0.92, 0.92),
                  end: const Offset(1, 1),
                  duration: 500.ms,
                  curve: Curves.easeOutBack,
                )
                .slideY(
                  begin: 0.2,
                  end: 0,
                  duration: 500.ms,
                  curve: Curves.easeOutCubic,
                )
                .shimmer(
                  duration: 2000.ms,
                  delay: (800 + i * 250).ms,
                  color: Colors.white.withValues(alpha: 0.25),
                ),
            if (i < projects.length - 1) const SizedBox(height: 24),
          ],
        ],
      );
    }

    final List<Widget> rows = [];
    for (int i = 0; i < projects.length; i += columns) {
      final int end =
          (i + columns < projects.length) ? i + columns : projects.length;
      final rowProjects = projects.sublist(i, end);

      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int j = 0; j < columns; j++) ...[
              if (j < rowProjects.length)
                Expanded(
                  child: ProjectCard(project: rowProjects[j])
                      .animate(
                        key: ValueKey('${rowProjects[j].title}_$category'),
                        delay: (100 * (i + j)).ms,
                      )
                      .fadeIn(duration: 500.ms, curve: Curves.easeOutCubic)
                      .scale(
                        begin: const Offset(0.92, 0.92),
                        end: const Offset(1, 1),
                        duration: 500.ms,
                        curve: Curves.easeOutBack,
                      )
                      .slideY(
                        begin: 0.2,
                        end: 0,
                        duration: 500.ms,
                        curve: Curves.easeOutCubic,
                      )
                      .shimmer(
                        duration: 2000.ms,
                        delay: (800 + (i + j) * 250).ms,
                        color: Colors.white.withValues(alpha: 0.25),
                      ),
                )
              else
                const Expanded(child: SizedBox()),
              if (j < columns - 1) const SizedBox(width: 24),
            ],
          ],
        ),
      );
      if (end < projects.length) {
        rows.add(const SizedBox(height: 24));
      }
    }

    return Column(children: rows);
  }
}

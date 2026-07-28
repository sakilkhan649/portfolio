// =============================================================================
// File: lib/widgets/skills_section.dart
// Purpose: Technical Skills section categorized into glowing dark glassmorphic
//          cards with golden borders, showcasing Sakil's mobile & cloud expertise.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_theme.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const List<Map<String, dynamic>> _skillCategories = [
    {
      'title': 'CORE MOBILE & WEB',
      'subtitle': 'Cross-Platform Architecture',
      'icon': Icons.phone_android_outlined,
      'skills': [
        {'name': 'Flutter & Dart', 'level': 'Advanced Production Apps'},
        {'name': 'GetX State Management', 'level': 'Reactive & Clean Architecture'},
        {'name': 'Responsive UI/UX', 'level': 'ScreenUtil & Proportional Design'},
        {'name': '60FPS Animations', 'level': 'Custom Animations & Micro-interactions'},
      ],
    },
    {
      'title': 'BACKEND & DEPLOYMENT',
      'subtitle': 'Cloud & Store Publishing',
      'icon': Icons.cloud_done_outlined,
      'skills': [
        {'name': 'App Store & Play Store Publishing', 'level': 'iOS & Android Store Deployment'},
        {'name': 'REST API & Socket.io', 'level': 'Real-Time Chat & JSON Integration'},
        {'name': 'Firebase Authentication', 'level': 'Secure User & Social Login'},
        {'name': 'Firestore & Storage', 'level': 'Real-time Database & Cloud Storage'},
      ],
    },
    {
      'title': 'LANGUAGES & TOOLS',
      'subtitle': 'Programming & DevOps',
      'icon': Icons.terminal_outlined,
      'skills': [
        {'name': 'C / C++', 'level': 'Strong Algorithms & Data Structures'},
        {'name': 'Java', 'level': 'Object-Oriented Architecture'},
        {'name': 'Python', 'level': 'Backend Scripting & Automation'},
        {'name': 'Git & GitHub', 'level': 'Version Control & CI/CD Workflow'},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final horizontalPadding = AppTheme.getHorizontalPadding(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 80.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ===================================================================
          // 1. SECTION HEADER
          // ===================================================================
          Text(
            'Technical Skills',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: isMobile ? 30.sp : 38.sp,
                ),
          ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2, end: 0),
          SizedBox(height: 12.h),
          Container(
            width: 70.w,
            height: 4.h,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
              ),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 48.h),

          // ===================================================================
          // 2. CATEGORIZED SKILL CARDS
          // ===================================================================
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 950;
              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int i = 0; i < _skillCategories.length; i++) ...[
                      Expanded(
                        child: _SkillCategoryCard(
                          category: _skillCategories[i],
                          index: i,
                        ),
                      ),
                      if (i < _skillCategories.length - 1) SizedBox(width: 24.w),
                    ],
                  ],
                );
              } else {
                return Column(
                  children: [
                    for (int i = 0; i < _skillCategories.length; i++) ...[
                      _SkillCategoryCard(
                        category: _skillCategories[i],
                        index: i,
                      ),
                      if (i < _skillCategories.length - 1) SizedBox(height: 24.h),
                    ],
                  ],
                );
              }
            },
          ),
          SizedBox(height: 70.h),

          // ===================================================================
          // 3. SECTION HEADER: TOOL STACK (MATCHING TECHNICAL SKILLS)
          // ===================================================================
          Text(
            'Tool Stack',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: isMobile ? 30.sp : 38.sp,
                ),
          ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2, end: 0),
          SizedBox(height: 12.h),
          Container(
            width: 70.w,
            height: 4.h,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
              ),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 40.h),

          // ===================================================================
          // 4. TOOL STACK CARD
          // ===================================================================
          const _ToolStackCard(),
        ],
      ),
    );
  }
}

class _SkillCategoryCard extends StatefulWidget {
  final Map<String, dynamic> category;
  final int index;

  const _SkillCategoryCard({required this.category, required this.index});

  @override
  State<_SkillCategoryCard> createState() => _SkillCategoryCardState();
}

class _SkillCategoryCardState extends State<_SkillCategoryCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final category = widget.category;
    final index = widget.index;
    final skills = category['skills'] as List<Map<String, String>>;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.all(isMobile ? 24.w : 28.w),
        decoration: BoxDecoration(
          color: _isHovered ? AppTheme.cardHoverColor : AppTheme.cardColor,
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(
            color: _isHovered
                ? AppTheme.primaryAccent
                : AppTheme.primaryAccent.withValues(alpha: 0.35),
            width: _isHovered ? 1.5 : 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ]
              : [
                  BoxShadow(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.05),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Header
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Icon(
                    category['icon'] as IconData,
                    color: AppTheme.primaryAccent,
                    size: 26.sp,
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category['title'] as String,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 18.sp,
                            ),
                      ),
                      SizedBox(height: 4.h),
                      Container(
                        height: 3.h,
                        width: 40.w,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryAccent,
                          borderRadius: BorderRadius.circular(2.r),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Divider(
              color: AppTheme.borderColor.withValues(alpha: 0.5),
              height: 1,
            ),
            SizedBox(height: 24.h),

            // Skills List
            for (final skill in skills) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 3.h),
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryAccent.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check,
                      color: AppTheme.primaryAccent,
                      size: 13.sp,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          skill['name']!,
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 15.sp,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          skill['level']!,
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (skill != skills.last) SizedBox(height: 18.h),
            ],
          ],
        ),
      ),
    )
        .animate(delay: (index * 180).ms)
        .fadeIn(duration: 600.ms)
        .slideX(
          begin: index.isEven ? -0.25 : 0.25,
          end: 0,
          curve: Curves.easeOutCubic,
        )
        .shimmer(
          duration: 2000.ms,
          delay: (1200 + index * 300).ms,
          color: AppTheme.primaryAccent.withValues(alpha: 0.2),
        );
  }
}

class _ToolStackCard extends StatefulWidget {
  const _ToolStackCard();

  @override
  State<_ToolStackCard> createState() => _ToolStackCardState();
}

class _ToolStackCardState extends State<_ToolStackCard> {
  bool _isHovered = false;

  static const List<Map<String, String>> _toolStack = [
    {'name': 'VS Code', 'level': 'Experienced'},
    {'name': 'Android Studio', 'level': 'Experienced'},
    {'name': 'Postman', 'level': 'Intermediate'},
    {'name': 'Git/GitHub', 'level': 'Experienced'},
    {'name': 'Figma', 'level': 'Intermediate'},
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: double.infinity,
        padding: EdgeInsets.all(isMobile ? 24.w : 36.w),
        decoration: BoxDecoration(
          color: _isHovered ? AppTheme.cardHoverColor : AppTheme.cardColor,
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(
            color: _isHovered
                ? AppTheme.primaryAccent
                : AppTheme.primaryAccent.withValues(alpha: 0.35),
            width: _isHovered ? 1.5 : 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ]
              : [
                  BoxShadow(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.05),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            int columns = constraints.maxWidth >= 850
                ? 3
                : (constraints.maxWidth >= 550 ? 2 : 1);
            double spacing = 28.w;
            double itemWidth =
                (constraints.maxWidth - ((columns - 1) * spacing)) / columns;

            return Wrap(
              spacing: spacing,
              runSpacing: 28.h,
              children: _toolStack.map((tool) {
                return SizedBox(
                  width: itemWidth,
                  child: _ToolStackItem(
                    name: tool['name']!,
                    level: tool['level']!,
                  ),
                );
              }).toList(),
            );
          },
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideY(begin: 0.15, end: 0);
  }
}

class _ToolStackItem extends StatelessWidget {
  final String name;
  final String level;

  const _ToolStackItem({required this.name, required this.level});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppTheme.primaryAccent.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(
            Icons.workspace_premium,
            color: AppTheme.primaryAccent,
            size: 22.sp,
          ),
        ),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 16.sp,
                ),
              ),
              SizedBox(height: 3.h),
              Text(
                level,
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.w500,
                  fontSize: 13.sp,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

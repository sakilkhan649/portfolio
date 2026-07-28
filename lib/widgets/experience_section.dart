// =============================================================================
// File: lib/widgets/experience_section.dart
// Purpose: Work Experience section featuring a sleek vertical timeline, glowing
//          golden node badges, and detailed role cards with achievements & tech chips.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_theme.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  static const List<Map<String, dynamic>> _experiences = [
    {
      'role': 'Flutter Developer – SparkTech Agency (Btupia Group)',
      'period': 'Present | Dhaka, Bangladesh',
      'icon': Icons.rocket_launch_outlined,
      'bullets': [
        'Working as a Flutter Developer at SparkTech Agency (Btupia Group), building high-performance, scalable mobile and web applications.',
        'Developing and publishing production-ready applications on Apple App Store & Google Play Store (e.g., COP UK- PIWC Stoneyburn, Ekkali, DramaBox).',
        'Architected real-time messaging systems using Socket.io, REST APIs, and Firebase Cloud services with responsive ScreenUtil layouts.',
      ],
      'skills': ['Flutter & Dart', 'GetX', 'App Store & Play Store', 'Socket.io', 'REST API', 'Firebase'],
    },
    {
      'role': 'Flutter Developer (Industrial Attachment) – BDCalling Academy',
      'period': 'Industrial Attachment & Professional Training | Dhaka, Bangladesh',
      'icon': Icons.business_center_outlined,
      'bullets': [
        'Completed intensive Industrial Attachment on Flutter & Cross-Platform Mobile Application Development at BDCalling Academy.',
        'Gained hands-on industry experience in clean architecture, GetX state management, REST API integration, and Firebase real-time database.',
        'Collaborated in team workflows using Git & GitHub for agile mobile application delivery and UI/UX optimization.',
      ],
      'skills': ['Flutter', 'Dart', 'GetX', 'Responsive UI', 'REST API', 'Git & GitHub'],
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
          // 1. SECTION TITLE & GOLDEN ACCENT BAR
          // ===================================================================
          Text(
            'Work Experience',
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
          // 2. VERTICAL TIMELINE CARDS
          // ===================================================================
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _experiences.length,
            separatorBuilder: (context, index) => SizedBox(height: 32.h),
            itemBuilder: (context, index) {
              final exp = _experiences[index];
              return _ExperienceTimelineItem(
                role: exp['role'] as String,
                period: exp['period'] as String,
                icon: exp['icon'] as IconData,
                bullets: exp['bullets'] as List<String>,
                skills: exp['skills'] as List<String>,
                isLast: index == _experiences.length - 1,
              )
                  .animate(delay: (index * 200).ms)
                  .fadeIn(duration: 650.ms)
                  .slideY(
                    begin: -0.25,
                    end: 0,
                    curve: Curves.easeOutCubic,
                  )
                  .shimmer(
                    duration: 2000.ms,
                    delay: (1200 + index * 400).ms,
                    color: AppTheme.primaryAccent.withValues(alpha: 0.25),
                  );
            },
          ),
        ],
      ),
    );
  }
}

class _ExperienceTimelineItem extends StatelessWidget {
  final String role;
  final String period;
  final IconData icon;
  final List<String> bullets;
  final List<String> skills;
  final bool isLast;

  const _ExperienceTimelineItem({
    required this.role,
    required this.period,
    required this.icon,
    required this.bullets,
    required this.skills,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. LEFT TIMELINE NODE & LINE
        Column(
          children: [
            Container(
              width: 46.w,
              height: 46.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.cardColor,
                border: Border.all(color: AppTheme.primaryAccent, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.3),
                    blurRadius: 14,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Icon(icon, color: AppTheme.primaryAccent, size: 22.sp),
              ),
            ),
            if (!isLast)
              Container(
                width: 2.w,
                height: isMobile ? 260.h : 220.h,
                margin: EdgeInsets.symmetric(vertical: 4.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primaryAccent,
                      AppTheme.primaryAccent.withValues(alpha: 0.1),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(width: 24.w),

        // 2. EXPERIENCE DETAILS CARD
        Expanded(
          child: Container(
            padding: EdgeInsets.all(isMobile ? 20.w : 28.w),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: AppTheme.primaryAccent.withValues(alpha: 0.25),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryAccent.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Role & Date Row
                Text(
                  role,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppTheme.primaryAccent,
                        fontWeight: FontWeight.w800,
                        fontSize: isMobile ? 18.sp : 22.sp,
                      ),
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    Icon(Icons.calendar_month_outlined, size: 14.sp, color: AppTheme.textSecondary),
                    SizedBox(width: 6.w),
                    Text(
                      period,
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: isMobile ? 13.sp : 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 18.h),

                // Achievement Bullet Points
                for (final bullet in bullets)
                  Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: AppTheme.primaryAccent,
                          size: 16.sp,
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Text(
                            bullet,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppTheme.textPrimary,
                                  height: 1.5,
                                  fontSize: 14.sp,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                SizedBox(height: 12.h),

                // Tech Chips
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: skills.map((skill) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: AppTheme.background,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppTheme.borderColor),
                      ),
                      child: Text(
                        skill,
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

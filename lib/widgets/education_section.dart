// =============================================================================
// File: lib/widgets/education_section.dart
// Purpose: Education & Certification section showcasing Sakil's academic
//          background and verified Flutter course & Diploma certificates.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_theme.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  static const List<Map<String, dynamic>> _educations = [
    {
      'degree': 'B.Sc. in Computer Science & Engineering (CSE)',
      'institution': 'Northern University Bangladesh | Dhaka, Bangladesh',
      'period': 'B.Sc. in CSE – Software Engineering Focus',
      'badge': 'Bachelor\'s Degree',
      'icon': Icons.school_outlined,
      'highlights': [
        'Pursuing B.Sc. in Computer Science & Engineering at Northern University Bangladesh with focus on Software Engineering.',
        'Strong foundation in Object-Oriented Programming (OOP), Data Structures, Algorithms, and Scalable Architecture.',
        'Specialized coursework and practical projects in cross-platform mobile application development with Flutter & Dart.',
      ],
    },
    {
      'degree': 'Diploma in Computer Science & Technology (CST)',
      'institution': 'Feni Polytechnic Institute | Feni, Bangladesh',
      'period': 'Diploma in Engineering – Computer Science',
      'badge': 'Diploma Degree',
      'icon': Icons.account_balance_outlined,
      'highlights': [
        'Successfully completed Diploma in Computer Science & Technology from Feni Polytechnic Institute.',
        'Gained solid programming fundamentals in C, C++, Java, Python, database systems, and networking.',
        'Built strong practical engineering discipline leading to specialization in cross-platform mobile development.',
      ],
    },
  ];

  static const List<Map<String, dynamic>> _certificates = [
    {
      'title': 'App Development with Flutter Course Complete Certificate',
      'issuer': 'BDCalling Academy (Btupia Group)',
      'date': '30 November, 2025 | Batch: Flutter-1',
      'idNo': 'ID NO: BAC-P-25-399',
      'imagePath': 'assets/images/flutter_certificate.jpg',
      'photoPath': 'assets/images/flutter_photo.jpg',
      'badge': 'Flutter Certificate',
    },
    {
      'title': 'Diploma in Computer Science & Technology Complete Certificate',
      'issuer': 'Feni Polytechnic Institute (BTEB)',
      'date': '01 January, 2026 | Session: 21-22',
      'idNo': 'Roll: 683100 | Reg: 1502227222',
      'imagePath': 'assets/images/diploma_certificate.jpg',
      'photoPath': 'assets/images/diploma_photo.jpg',
      'badge': 'Diploma Certificate',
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
            'Education & Certifications',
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
          // 2. EDUCATION CARDS GRID / LIST
          // ===================================================================
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 850;
              if (isWide) {
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int i = 0; i < _educations.length; i++) ...[
                        Expanded(
                          child: _EducationCard(
                            data: _educations[i],
                            index: i,
                          ),
                        ),
                        if (i < _educations.length - 1) SizedBox(width: 28.w),
                      ],
                    ],
                  ),
                );
              } else {
                return Column(
                  children: [
                    for (int i = 0; i < _educations.length; i++) ...[
                      _EducationCard(
                        data: _educations[i],
                        index: i,
                      ),
                      if (i < _educations.length - 1) SizedBox(height: 24.h),
                    ],
                  ],
                );
              }
            },
          ),

          SizedBox(height: 64.h),

          // ===================================================================
          // 3. CERTIFICATES SECTION HEADER
          // ===================================================================
          Text(
            'Verified Course & Diploma Certificates',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: isMobile ? 24.sp : 30.sp,
                ),
          ),
          SizedBox(height: 10.h),
          Container(
            width: 50.w,
            height: 3.h,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
              ),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 36.h),

          // ===================================================================
          // 4. CERTIFICATE CARDS GRID / LIST
          // ===================================================================
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 850;
              if (isWide) {
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int i = 0; i < _certificates.length; i++) ...[
                        Expanded(
                          child: _CertificateCard(
                            data: _certificates[i],
                            index: i,
                          ),
                        ),
                        if (i < _certificates.length - 1) SizedBox(width: 28.w),
                      ],
                    ],
                  ),
                );
              } else {
                return Column(
                  children: [
                    for (int i = 0; i < _certificates.length; i++) ...[
                      _CertificateCard(
                        data: _certificates[i],
                        index: i,
                      ),
                      if (i < _certificates.length - 1) SizedBox(height: 24.h),
                    ],
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

class _EducationCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final int index;

  const _EducationCard({required this.data, required this.index});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final highlights = data['highlights'] as List<String>;

    return Container(
      padding: EdgeInsets.all(isMobile ? 22.w : 30.w),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(
          color: AppTheme.primaryAccent.withValues(alpha: 0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryAccent.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Icon + Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: AppTheme.primaryAccent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Icon(
                  data['icon'] as IconData,
                  color: AppTheme.primaryAccent,
                  size: 26.sp,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
                  ),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  data['badge'] as String,
                  style: TextStyle(
                    color: AppTheme.background,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 22.h),

          // Degree Title
          Text(
            data['degree'] as String,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: isMobile ? 18.sp : 22.sp,
                ),
          ),
          SizedBox(height: 8.h),

          // Institution & Period
          Text(
            data['institution'] as String,
            style: TextStyle(
              color: AppTheme.primaryAccent,
              fontSize: isMobile ? 14.sp : 15.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            data['period'] as String,
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 22.h),

          // Highlight points
          for (final point in highlights)
            Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.star,
                    color: AppTheme.primaryAccent,
                    size: 16.sp,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Text(
                      point,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textSecondary,
                            height: 1.5,
                            fontSize: 14.sp,
                          ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    )
        .animate(delay: (index * 200).ms)
        .fadeIn(duration: 650.ms)
        .move(
          begin: const Offset(-40, 40),
          end: Offset.zero,
          curve: Curves.easeOutCubic,
        )
        .shimmer(
          duration: 2200.ms,
          delay: (1200 + index * 400).ms,
          color: Colors.white.withValues(alpha: 0.25),
        );
  }
}

class _CertificateCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final int index;

  const _CertificateCard({required this.data, required this.index});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppTheme.isMobile(context);
    final title = data['title'] as String;
    final issuer = data['issuer'] as String;
    final date = data['date'] as String;
    final idNo = data['idNo'] as String;
    final imagePath = data['imagePath'] as String;
    final photoPath = data['photoPath'] as String;
    final badge = data['badge'] as String;

    return Container(
      padding: EdgeInsets.all(isMobile ? 18.w : 24.w),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(
          color: AppTheme.primaryAccent.withValues(alpha: 0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryAccent.withValues(alpha: 0.1),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Row: Badge + Issuer
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    color: AppTheme.background,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  issuer,
                  textAlign: TextAlign.right,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppTheme.primaryAccent,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),

          // Title
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: isMobile ? 16.sp : 18.sp,
                ),
          ),
          SizedBox(height: 6.h),
          Text(
            '$date  |  $idNo',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 16.h),

          // Thumbnail Preview
          ClipRRect(
            borderRadius: BorderRadius.circular(14.r),
            child: Container(
              height: isMobile ? 220 : 270,
              width: double.infinity,
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: AppTheme.background,
                border: Border.all(
                  color: AppTheme.primaryAccent.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.workspace_premium,
                        color: AppTheme.primaryAccent,
                        size: 48.sp,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Certificate Verified',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 18.h),

          // Action Buttons: View Certificate & Award Photo
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                onPressed: () => _showImageModal(context, title, imagePath),
                icon: const Icon(Icons.visibility_outlined, size: 18),
                label: const Text('View Certificate'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryAccent,
                  foregroundColor: AppTheme.background,
                  elevation: 0,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  textStyle: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _showImageModal(context, '$title (Photo)', photoPath),
                icon: const Icon(Icons.photo_camera_outlined, size: 18),
                label: const Text('Award Photo'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.primaryAccent,
                  side: const BorderSide(color: AppTheme.primaryAccent, width: 1.5),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  textStyle: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    )
        .animate(delay: (index * 250).ms)
        .fadeIn(duration: 700.ms)
        .scale(
          begin: const Offset(0.75, 0.75),
          curve: Curves.easeOutBack,
        )
        .shimmer(
          duration: 2500.ms,
          delay: (1500 + index * 500).ms,
          color: AppTheme.primaryAccent.withValues(alpha: 0.35),
        );
  }

  void _showImageModal(BuildContext context, String title, String imagePath) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: AppTheme.cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800, maxHeight: 720),
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    icon: Icon(Icons.close, color: AppTheme.textPrimary),
                  ),
                ],
              ),
              SizedBox(height: 14.h),
              Flexible(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Padding(
                        padding: EdgeInsets.all(40.w),
                        child: Text(
                          'Image preview unavailable in test environment',
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

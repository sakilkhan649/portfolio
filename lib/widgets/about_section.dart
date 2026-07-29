// =============================================================================
// File: lib/widgets/about_section.dart
// Purpose: About Me section featuring detailed professional bio, core strengths,
//          and quick highlight badges in a proportional responsive grid.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import '../controllers/portfolio_controller.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = !AppTheme.isDesktop(context);
    final horizontalPadding = AppTheme.getHorizontalPadding(context);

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
          // 1. SECTION TITLE
          // ===================================================================
          Text(
            'ABOUT ME',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.primaryAccent,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Passionate About Clean Code & Proportional Design',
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
          const SizedBox(height: 48),

          // ===================================================================
          // 2. MAIN BIO & HIGHLIGHTS GRID
          // ===================================================================
          isMobile
              ? Column(
                  children: [
                    _buildBioCard(context),
                    const SizedBox(height: 32),
                    _buildHighlightsGrid(context, isMobile: true),
                  ],
                )
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 6,
                        child: _buildBioCard(context),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        flex: 5,
                        child: _buildHighlightsGrid(context, isMobile: false),
                      ),
                    ],
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildBioCard(BuildContext context) {
    final isMobile = !AppTheme.isDesktop(context);
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.primaryAccent.withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryAccent.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 5,
            height: isMobile ? 280 : 210,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.terminal,
                      color: AppTheme.primaryAccent,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Who am I?',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  AppConstants.aboutMeDetailed,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.textSecondary,
                        height: 1.7,
                        fontSize: 16,
                      ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => Get.find<PortfolioController>().downloadCV(),
                  icon: const Icon(Icons.file_download_outlined, size: 20),
                  label: const Text('Download Resume (PDF)'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryAccent,
                    foregroundColor: AppTheme.background,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildHighlightsGrid(BuildContext context, {required bool isMobile}) {
    final List<Map<String, dynamic>> highlights = [
      {
        'title': 'Cross-Platform',
        'subtitle': 'iOS, Android & Web',
        'icon': Icons.devices,
      },
      {
        'title': 'Backend Ready',
        'subtitle': 'Firebase Auth & Cloud',
        'icon': Icons.cloud_done_outlined,
      },
      {
        'title': 'Clean Architecture',
        'subtitle': 'Modular & Maintainable',
        'icon': Icons.architecture,
      },
      {
        'title': 'Location',
        'subtitle': AppConstants.location,
        'icon': Icons.location_on_outlined,
      },
    ];

    if (!isMobile) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildHighlightCard(context, highlights[0], 0)),
                const SizedBox(width: 16),
                Expanded(child: _buildHighlightCard(context, highlights[1], 1)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildHighlightCard(context, highlights[2], 2)),
                const SizedBox(width: 16),
                Expanded(child: _buildHighlightCard(context, highlights[3], 3)),
              ],
            ),
          ),
        ],
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: highlights.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isMobile ? 2 : 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: isMobile
            ? (MediaQuery.of(context).size.width < 400 ? 0.90 : 1.05)
            : 1.4,
      ),
      itemBuilder: (context, index) =>
          _buildHighlightCard(context, highlights[index], index, isMobile: isMobile),
    );
  }

  Widget _buildHighlightCard(
      BuildContext context, Map<String, dynamic> item, int index, {bool isMobile = false}) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 14 : 20),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 8 : 10),
            decoration: BoxDecoration(
              color: AppTheme.primaryAccent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              item['icon'] as IconData,
              color: AppTheme.primaryAccent,
              size: isMobile ? 20 : 24,
            ),
          ),
          SizedBox(height: isMobile ? 8 : 12),
          Text(
            item['title'] as String,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: isMobile ? 14 : 17,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            item['subtitle'] as String,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                  fontSize: isMobile ? 11 : 13,
                ),
          ),
        ],
      ),
    )
        .animate(delay: (150 * index).ms)
        .fadeIn(duration: 600.ms)
        .scale(
          begin: const Offset(0.7, 0.7),
          curve: Curves.easeOutBack,
        )
        .shimmer(
          duration: 1800.ms,
          delay: (1000 + index * 400).ms,
          color: Colors.white.withValues(alpha: 0.25),
        );
  }
}

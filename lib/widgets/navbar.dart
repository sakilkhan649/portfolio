// =============================================================================
// File: lib/widgets/navbar.dart
// Purpose: Responsive navigation bar featuring brand logo, navigation links
//          (Home, About, Skills, Projects, Contact), and a mobile menu drawer.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/portfolio_controller.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';

class Navbar extends StatelessWidget implements PreferredSizeWidget {
  final Function(int) onNavTap;
  final List<String> navItems;
  final int activeIndex;

  const Navbar({
    super.key,
    required this.onNavTap,
    required this.navItems,
    this.activeIndex = 0,
  });

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    final PortfolioController controller = Get.find<PortfolioController>();
    final isMobile = !AppTheme.isDesktop(context);
    final horizontalPadding = AppTheme.getHorizontalPadding(context);

    return Container(
      height: 80,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      decoration: BoxDecoration(
        color: AppTheme.background.withValues(alpha: 0.92),
        border: Border(
          bottom: BorderSide(color: AppTheme.borderColor, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // ===================================================================
          // 1. BRAND LOGO / NAME
          // ===================================================================
          InkWell(
            onTap: () => onNavTap(0),
            borderRadius: BorderRadius.circular(8.r),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    'S',
                    style: TextStyle(
                      color: AppTheme.background,
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  AppConstants.name,
                  style: GoogleFonts.satisfy(
                    color: AppTheme.primaryAccent,
                    fontWeight: FontWeight.w700,
                    fontSize: 28,
                  ),
                ),
                const SizedBox(width: 4),
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryAccent,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2, end: 0),

          // ===================================================================
          // 2. DESKTOP/TABLET NAV LINKS & CTA BUTTON
          // ===================================================================
          if (!isMobile)
            Flexible(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Obx(
                  () => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (int i = 0; i < navItems.length; i++)
                        _NavButton(
                          title: navItems[i],
                          isActive: controller.activeNavIndex.value == i,
                          onTap: () => onNavTap(i),
                        ),
                      const SizedBox(width: 16),
                      _DownloadCVButton(
                        onTap: () => controller.downloadCV(),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        tooltip: controller.isDarkMode.value
                            ? 'Light Mode'
                            : 'Dark Mode',
                        icon: Icon(
                          controller.isDarkMode.value
                              ? Icons.dark_mode_outlined
                              : Icons.light_mode_outlined,
                          color: AppTheme.getTextPrimary(context),
                          size: 22,
                        ),
                        onPressed: () => controller.toggleTheme(),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: 'More Menu',
                        icon: Icon(
                          Icons.menu,
                          color: AppTheme.getTextPrimary(context),
                          size: 26,
                        ),
                        onPressed: () =>
                            _showExpandedMenuModal(context, controller),
                      ),
                    ],
                  ),
                ),
              ),
            ).animate().fadeIn(duration: 600.ms).slideX(begin: 0.2, end: 0),

          // ===================================================================
          // 3. MOBILE MENU ACTIONS
          // ===================================================================
          if (isMobile)
            Flexible(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Obx(
                  () => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _DownloadCVButton(
                        onTap: () => controller.downloadCV(),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: controller.isDarkMode.value
                            ? 'Light Mode'
                            : 'Dark Mode',
                        icon: Icon(
                          controller.isDarkMode.value
                              ? Icons.dark_mode_outlined
                              : Icons.light_mode_outlined,
                          color: AppTheme.getTextPrimary(context),
                          size: 22,
                        ),
                        onPressed: () => controller.toggleTheme(),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.menu,
                          color: AppTheme.getTextPrimary(context),
                          size: 26,
                        ),
                        onPressed: () =>
                            _showExpandedMenuModal(context, controller),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showMobileMenu(BuildContext context, PortfolioController controller) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.borderColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                Obx(
                  () => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (int i = 0; i < navItems.length; i++)
                        ListTile(
                          title: Text(
                            navItems[i],
                            style: TextStyle(
                              color: controller.activeNavIndex.value == i
                                  ? AppTheme.primaryAccent
                                  : AppTheme.textPrimary,
                              fontWeight: controller.activeNavIndex.value == i
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                          trailing: controller.activeNavIndex.value == i
                              ? const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                  color: AppTheme.primaryAccent,
                                )
                              : null,
                          onTap: () {
                            Navigator.pop(context);
                            onNavTap(i);
                          },
                        ),
                      Divider(color: AppTheme.borderColor),
                      ListTile(
                        leading: const Icon(
                          Icons.file_download_outlined,
                          color: AppTheme.primaryAccent,
                        ),
                        title: const Text(
                          'Download CV',
                          style: TextStyle(
                            color: AppTheme.primaryAccent,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          controller.downloadCV();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showExpandedMenuModal(
    BuildContext context,
    PortfolioController controller,
  ) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Close Menu',
      barrierColor: Colors.black.withValues(alpha: 0.85),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        final bool mobile = AppTheme.isMobile(context);
        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: mobile ? double.infinity : 920,
              height: mobile ? double.infinity : 620,
              margin: mobile ? EdgeInsets.zero : const EdgeInsets.all(24),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
              decoration: BoxDecoration(
                color: AppTheme.getBg(context),
                borderRadius: BorderRadius.circular(mobile ? 0 : 24),
                border: Border.all(
                  color: AppTheme.primaryAccent.withValues(alpha: 0.35),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.15),
                    blurRadius: 40,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row: Menu & Close X
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Menu',
                        style: TextStyle(
                          color: AppTheme.primaryAccent,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.close,
                          color: AppTheme.getTextPrimary(context),
                          size: 26,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Script / Styled Name and Subtitle
                  Text(
                    AppConstants.name,
                    style: GoogleFonts.satisfy(
                      color: AppTheme.getTextPrimary(context),
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Text(
                    AppConstants.role,
                    style: TextStyle(
                      color: AppTheme.primaryAccent,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Divider(color: AppTheme.borderColor),
                  const SizedBox(height: 20),
                  // Content: Left Nav Links + Right Photo
                  Expanded(
                    child: mobile
                        ? SingleChildScrollView(
                            child: _buildMenuLinksColumn(
                              context,
                              controller,
                            ),
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Left Column: Links
                              Expanded(
                                flex: 3,
                                child: _buildMenuLinksColumn(
                                  context,
                                  controller,
                                ),
                              ),
                              const SizedBox(width: 40),
                              // Right Column: Profile Photo Card
                              Expanded(
                                flex: 2,
                                child: Center(
                                  child: _buildMenuProfileCard(),
                                ),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMenuLinksColumn(
    BuildContext context,
    PortfolioController controller,
  ) {
    final List<String> menuTitles = [
      'About',
      'Skills',
      'Projects',
      'Work Experience',
      'Education',
      'Contact',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < menuTitles.length; i++)
          InkWell(
            onTap: () {
              Navigator.pop(context);
              onNavTap(i + 1 <= 5 ? i + 1 : 6);
            },
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: Text(
                menuTitles[i],
                style: TextStyle(
                  color: AppTheme.getTextPrimary(context),
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () {
            Navigator.pop(context);
            controller.downloadCV();
          },
          borderRadius: BorderRadius.circular(8),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Text(
              'DOWNLOAD CV',
              style: TextStyle(
                color: AppTheme.primaryAccent,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const Spacer(),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                controller.downloadCV();
              },
              icon: const Icon(Icons.file_download_outlined, size: 18),
              label: const Text('Download CV'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryAccent,
                foregroundColor: AppTheme.background,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                onNavTap(6);
              },
              icon: const Icon(Icons.send_outlined, size: 18),
              label: const Text('Contact Me'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.getTextPrimary(context),
                side: BorderSide(color: AppTheme.borderColor),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMenuProfileCard() {
    return Container(
      width: 240,
      height: 320,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.primaryAccent.withValues(alpha: 0.5),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryAccent.withValues(alpha: 0.2),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.asset(
          AppConstants.profileImagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: AppTheme.cardColor,
            child: const Icon(
              Icons.person,
              size: 80,
              color: AppTheme.primaryAccent,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatefulWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _NavButton({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.isActive || _isHovered
        ? AppTheme.primaryAccent
        : AppTheme.textSecondary;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.title,
                style: TextStyle(
                  color: color,
                  fontWeight:
                      widget.isActive ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: widget.isActive || _isHovered ? 20 : 0,
                decoration: BoxDecoration(
                  color: AppTheme.primaryAccent,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DownloadCVButton extends StatefulWidget {
  final VoidCallback onTap;

  const _DownloadCVButton({required this.onTap});

  @override
  State<_DownloadCVButton> createState() => _DownloadCVButtonState();
}

class _DownloadCVButtonState extends State<_DownloadCVButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.primaryAccent, AppTheme.secondaryAccent],
          ),
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppTheme.primaryAccent.withValues(alpha: 0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(10.r),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.file_download_outlined,
                    color: AppTheme.background,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Download CV',
                    style: TextStyle(
                      color: AppTheme.background,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      )
          .animate(
            onPlay: (c) => Animate.defaultDuration != Duration.zero
                ? c.repeat(reverse: false)
                : null,
          )
          .shimmer(
            duration: 2500.ms,
            delay: 2000.ms,
            color: Colors.white.withValues(alpha: 0.4),
          ),
    );
  }
}

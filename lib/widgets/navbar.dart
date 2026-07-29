// =============================================================================
// File: lib/widgets/navbar.dart
// Purpose: Responsive navigation bar featuring brand logo, navigation links
//          (Home, About, Skills, Projects, Contact), and a mobile menu drawer.
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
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
  Size get preferredSize => const Size.fromHeight(90);

  @override
  Widget build(BuildContext context) {
    final PortfolioController controller = Get.find<PortfolioController>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 1180;
    final horizontalPadding = AppTheme.getHorizontalPadding(context);

    return Container(
      height: 90,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      decoration: BoxDecoration(
        color: AppTheme.background.withValues(alpha: 0.92),
        border: Border(
          bottom: BorderSide(color: AppTheme.borderColor, width: 1),
        ),
      ),
      child: Row(
        children: [
          // ===================================================================
          // 1. BRAND LOGO / NAME
          // ===================================================================
          // 1. BRAND LOGO / NAME (CURSIVE SCRIPT STYLE LIKE MEICLOUDIE)
          // ===================================================================
          InkWell(
            onTap: () => onNavTap(0),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: Text(
                AppConstants.name,
                style: GoogleFonts.satisfy(
                  color: AppTheme.primaryAccent,
                  fontWeight: FontWeight.w700,
                  fontSize: isMobile ? 26 : 30,
                ),
              ),
            ),
          ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2, end: 0),

          if (!isMobile) const Spacer(),

          // ===================================================================
          // 2. DESKTOP NAV LINKS & CTA BUTTON (ON THE RIGHT LIKE MEICLOUDIE)
          // ===================================================================
          if (!isMobile)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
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
                    const SizedBox(width: 14),
                    _DownloadCVButton(onTap: () => controller.downloadCV()),
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip:
                          controller.isDarkMode.value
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
            ).animate().fadeIn(duration: 600.ms).slideX(begin: 0.2, end: 0),
          if (isMobile) const Spacer(),

          // ===================================================================
          // 3. MOBILE/TABLET MENU ACTIONS
          // ===================================================================
          if (isMobile)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _DownloadCVButton(onTap: () => controller.downloadCV()),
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
                    size: 24,
                  ),
                  onPressed: () => controller.toggleTheme(),
                ),
                IconButton(
                  icon: Icon(
                    Icons.menu,
                    color: AppTheme.getTextPrimary(context),
                    size: 28,
                  ),
                  onPressed: () => _showExpandedMenuModal(context, controller),
                ),
              ],
            ),
        ],
      ),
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
              padding: EdgeInsets.symmetric(
                horizontal: mobile ? 20 : 40,
                vertical: mobile ? 20 : 32,
              ),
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
                            child: _buildMenuLinksColumn(context, controller),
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
                                child: Center(child: _buildMenuProfileCard()),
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
                foregroundColor: const Color(0xFF0B0F19),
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

class _NavButton extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _NavButton({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final RxBool isHovered = false.obs;

    return Obx(() {
      final bool hovered = isHovered.value;
      final color = isActive || hovered
          ? AppTheme.primaryAccent
          : AppTheme.textSecondary;

      return MouseRegion(
        onEnter: (_) => isHovered.value = true,
        onExit: (_) => isHovered.value = false,
        child: GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 3,
                  width: isActive || hovered ? 22 : 0,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryAccent,
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _DownloadCVButton extends StatelessWidget {
  final VoidCallback onTap;

  const _DownloadCVButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final RxBool isHovered = false.obs;
    final bool isSmallMobile = MediaQuery.of(context).size.width < 420;

    return Obx(() {
      final bool hovered = isHovered.value;

      return MouseRegion(
        onEnter: (_) => isHovered.value = true,
        onExit: (_) => isHovered.value = false,
        child:
            AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryAccent,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryAccent.withValues(
                          alpha: hovered ? 0.45 : 0.0,
                        ),
                        blurRadius: hovered ? 16.0 : 0.0,
                        offset: hovered ? const Offset(0, 4) : Offset.zero,
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onTap,
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isSmallMobile ? 10 : 16,
                          vertical: isSmallMobile ? 8 : 10,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.file_download_outlined,
                              color: const Color(0xFF0B0F19),
                              size: isSmallMobile ? 16 : 18,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Download CV',
                              style: TextStyle(
                                color: const Color(0xFF0B0F19),
                                fontWeight: FontWeight.w800,
                                fontSize: isSmallMobile ? 13 : 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
      );
    });
  }
}

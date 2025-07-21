import 'package:flutter/material.dart';

class NavBarItem {
  final IconData icon;
  final String label;
  final bool adminOnly;

  NavBarItem({
    required this.icon,
    required this.label,
    this.adminOnly = false,
  });
}

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final bool isAdmin;
  final bool isDark;

  const CustomBottomNavBar({super.key, 
    required this.selectedIndex,
    required this.onTap,
    this.isAdmin = false,
    this.isDark = false,
  });

  List<NavBarItem> get items => [
        NavBarItem(icon: Icons.home, label: 'Home'),
        NavBarItem(icon: Icons.account_balance_wallet, label: 'Wallet'),
        NavBarItem(icon: Icons.pie_chart, label: 'Analysis'),
        NavBarItem(icon: Icons.person, label: 'Profile'),
        if (isAdmin) NavBarItem(icon: Icons.admin_panel_settings, label: 'Admin', adminOnly: true),
      ];

  @override
  Widget build(BuildContext context) {
    final bgColor = isDark ? const Color(0xFF181A20) : Colors.white;
    final pillColor = const Color(0xFF6C4DFF);
    final inactiveColor = isDark ? Colors.white.withOpacity(0.5) : const Color(0xFFB6B8C6);

    final double barHeight = 64;
    final double pillHeight = 44;
    final double iconSize = 22;

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(16),
        height: barHeight,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(barHeight / 2),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black.withOpacity(0.2) : Colors.grey.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemCount = items.length;
            final segmentWidth = constraints.maxWidth / itemCount;

            // Calculate pill width based on label length
            final label = items[selectedIndex].label;
            final pillWidth = (label.length * 10.0) + 48; // icon + label + padding

            return Stack(
              alignment: Alignment.centerLeft,
              children: [
                // Animated pill overlay
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOutCubic,
                  left: selectedIndex * segmentWidth + (segmentWidth - pillWidth) / 2,
                  top: (barHeight - pillHeight) / 2,
                  width: pillWidth,
                  height: pillHeight,
                  child: Container(
                    decoration: BoxDecoration(
                      color: pillColor,
                      borderRadius: BorderRadius.circular(pillHeight / 2),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(items[selectedIndex].icon, color: Colors.white, size: iconSize),
                          const SizedBox(width: 8),
                          Text(
                            items[selectedIndex].label,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Row of icons (inactive and active)
                Row(
                  children: List.generate(itemCount, (index) {
                    final item = items[index];
                    final selected = selectedIndex == index;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => onTap(index),
                        behavior: HitTestBehavior.opaque,
                        child: SizedBox(
                          height: barHeight,
                          child: Center(
                            child: selected
                                ? Opacity(
                                    opacity: 0, // Hide the icon under the pill
                                    child: Icon(item.icon, size: iconSize),
                                  )
                                : Icon(
                                    item.icon,
                                    color: inactiveColor,
                                    size: iconSize,
                                  ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
} 
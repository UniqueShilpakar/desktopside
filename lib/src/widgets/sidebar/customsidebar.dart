import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:desktopside/src/controllers/dashboard_controller/sidebarController.dart';

class CustomSidebar extends StatelessWidget {
  CustomSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Sidebarcontroller());
    
    return Obx(() {
      final state = controller.sidebarState.value;

      if (state == SidebarState.drawer) {
        return const SizedBox.shrink();
      }

      return _buildSidebar(
        context: context, 
        controller: controller,
        isExpanded: state == SidebarState.expanded,
      );
    });
  }

  Widget _buildSidebar({
    required BuildContext context, 
    required Sidebarcontroller controller,
    required bool isExpanded,
  }) {
    return Container(
      width: isExpanded ? 220 : 70,
      decoration: const BoxDecoration(
        color: Color(0xFF113C7C),
      ),
      child: Column(
        children: [
          // Hamburger Menu
          Container(
            height: 70,
            alignment: Alignment.center,
            child: IconButton(
              icon: Icon(
                Icons.menu,
                color: Colors.white,
                size: 26,
              ),
              onPressed: () => controller.toggleSidebar(),
            ),
          ),

          // Logo Section
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Container(
              width: 54,
              height: 54,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.business, 
                  size: 26,
                  color: Color(0xFF113C7C),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Menu Items
          Expanded(
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(context).copyWith(
                scrollbars: false,
              ),
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                itemCount: controller.menuItems.length,
                separatorBuilder: (context, index) {
                  if (index == controller.menuItems.length - 2) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Divider(
                        color: Colors.white.withValues(alpha: 0.2),
                        thickness: 0.5,
                        height: 1,
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
                itemBuilder: (context, index) {
                  return Obx(() => SidebarMenuItem(
                    item: controller.menuItems[index],
                    isSelected: controller.selectedIndex.value == index,
                    isExpanded: isExpanded,
                    onTap: () => controller.selectMenuItem(index),
                  ));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Sidebar Menu Item Widget
class SidebarMenuItem extends StatefulWidget {
  final MenuItem item;
  final bool isSelected;
  final bool isExpanded;
  final VoidCallback onTap;

  const SidebarMenuItem({
    super.key,
    required this.item,
    required this.isSelected,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  State<SidebarMenuItem> createState() => _SidebarMenuItemState();
}

class _SidebarMenuItemState extends State<SidebarMenuItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.isExpanded ? '' : widget.item.title,
      waitDuration: const Duration(milliseconds: 500),
      child: MouseRegion(
        onEnter: (_) => setState(() => isHovered = true),
        onExit: (_) => setState(() => isHovered = false),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 56,
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: EdgeInsets.symmetric(
              horizontal: widget.isExpanded ? 16 : 0,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? const Color(0xFF0A2A52)
                  : isHovered
                      ? Colors.white.withValues(alpha: 0.2)
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: widget.isExpanded
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              children: [
                // SVG Icon
                SvgPicture.asset(
                  widget.item.iconPath,
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),

                // Title (only show if expanded)
                if (widget.isExpanded) ...[
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      widget.item.title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: widget.isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
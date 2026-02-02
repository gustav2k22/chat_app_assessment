import 'package:flutter/material.dart';

class ActiveTabToggle extends StatefulWidget {
  const ActiveTabToggle({super.key});

  @override
  State<ActiveTabToggle> createState() => _ActiveTabToggleState();
}

class _ActiveTabToggleState extends State<ActiveTabToggle> {
  int _selectedIndex = 0; // 0 for Chats, 1 for Groups

  @override
  Widget build(BuildContext context) {
    return Container(
      // The outer container padding
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F7), // Softer light grey background
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.grey.shade300, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [_buildTabItem("Chats", 0), _buildTabItem("Groups", 1)],
        ),
      ),
    );
  }

  Widget _buildTabItem(String title, int index) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedIndex = index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF0F3D35) // Dark Green for Selected
              : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected
                ? Colors.white
                : const Color(0xFFB0B0B0), // White on green, grey otherwise
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'chat_list_page.dart';
import 'calls_page.dart';
import 'camera_page.dart';
import 'profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const ChatListPage(),
    const CallsPage(),
    const Center(
      child: Text("Add New", style: TextStyle(color: Colors.white)),
    ),
    const CameraPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF003B2F), // Use exact WhatsApp dark green
      extendBody: true,
      body: _pages[_currentIndex],
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBottomNavigationBar() {
    return SafeArea(
      bottom: false, // Ensure no padding below for true floating over content
      child: Container(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
        decoration: const BoxDecoration(color: Colors.transparent),
        child: Container(
          height: 75,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF064D3F), // Slightly lighter green
                Color(0xFF00231D), // Very deep green/black
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 25,
                spreadRadius: 2,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(Icons.home, 0),
              _buildNavItem(Icons.call_outlined, 1),
              _buildAddButton(),
              _buildNavItem(Icons.camera_alt_outlined, 3),
              _buildNavItem(Icons.person_outline, 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    final bool isSelected = _currentIndex == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        setState(() => _currentIndex = index);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected
                ? Colors.white
                : const Color(0xFF7A817F), // Muted greyish-green
            size: 30, // Slightly larger
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 0), // Touching the icon
              width: 5,
              height: 5,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            )
          else
            const SizedBox(height: 5),
        ],
      ),
    );
  }

  Widget _buildAddButton() {
    return GestureDetector(
      onTap: () {
        // Maybe open create chat
      },
      child: Container(
        width: 55,
        height: 55,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.add, color: AppColors.primaryGreen, size: 32),
      ),
    );
  }
}

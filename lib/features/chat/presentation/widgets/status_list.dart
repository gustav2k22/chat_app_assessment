import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';

class StatusList extends StatelessWidget {
  const StatusList({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for visual match
    final statuses = [
      {
        'name': 'John',
        'img':
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&h=200&fit=crop',
      },
      {
        'name': 'Sheril',
        'img':
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&h=200&fit=crop',
      },
      {
        'name': 'Mark',
        'img':
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop',
      },
      {
        'name': 'Alex',
        'img':
            'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200&h=200&fit=crop',
      },
    ];

    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 20),
        itemCount: statuses.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildAddStatus();
          }
          return _buildStatusItem(statuses[index - 1]);
        },
      ),
    );
  }

  Widget _buildAddStatus() {
    return Column(
      children: [
        Container(
          width: 65, // slightly larger to accommodate border
          height: 65,
          margin: const EdgeInsets.symmetric(horizontal: 5),
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(64, 64),
                painter: DashedCirclePainter(
                  color: const Color(0xFF25D366),
                  dashes: 40, // More dashes for a finer look
                  gapSize: 4,
                ),
              ),
              Container(
                width: 54,
                height: 54,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                ),
                child: const Center(
                  child: Icon(
                    Icons.add,
                    color: AppColors.accentGreen,
                    size: 30,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 5),
        const Text("Add", style: TextStyle(color: Colors.white, fontSize: 13)),
      ],
    );
  }

  Widget _buildStatusItem(Map<String, String> status) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF25D366),
              width: 2.2,
            ), // Ring color
          ),
          child: Padding(
            padding: const EdgeInsets.all(2.0),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: status['img']!,
                width: 50,
                height: 50,
                memCacheWidth: 100, // 2x for density
                memCacheHeight: 100,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey.shade100, // Light grey background
                ),
                errorWidget: (context, url, error) =>
                    _buildInitialAvatar(status['name']!),
              ),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          status['name']!,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildInitialAvatar(String name) {
    final List<Color> colors = [
      const Color(0xFF128C7E),
      const Color(0xFF075E54),
      const Color(0xFF34B7F1),
      const Color(0xFF25D366),
      const Color(0xFFDC6EBE),
    ];
    final Color bgColor = colors[name.length % colors.length];

    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.8),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          name.isNotEmpty ? name.substring(0, 1).toUpperCase() : '?',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}

class DashedCirclePainter extends CustomPainter {
  final int dashes;
  final Color color;
  final double gapSize;

  DashedCirclePainter({
    required this.dashes,
    required this.color,
    required this.gapSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double dashAngle = (2 * pi / dashes);
    final double gapAngle = (gapSize * pi / 180);

    final Paint paint = Paint()
      ..color = color
      ..strokeWidth =
          1.8 // Slightly thinner
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < dashes; i++) {
      canvas.drawArc(
        Rect.fromLTWH(0, 0, size.width, size.height),
        i * dashAngle,
        dashAngle - gapAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant DashedCirclePainter oldDelegate) {
    return dashes != oldDelegate.dashes || color != oldDelegate.color;
  }
}

import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for calls
    final calls = [
      {
        'name': 'John Doe',
        'img': 'https://i.pravatar.cc/150?u=1',
        'time': 'Today, 10:20 AM',
        'isMissed': true,
        'isIncoming': true,
      },
      {
        'name': 'Michal',
        'img': 'https://i.pravatar.cc/150?u=2',
        'time': 'Yesterday, 9:22 PM',
        'isMissed': false,
        'isIncoming': false,
      },
      {
        'name': 'Mom',
        'img': 'https://i.pravatar.cc/150?u=8',
        'time': 'Yesterday, 8:00 PM',
        'isMissed': true,
        'isIncoming': true,
      },
      {
        'name': 'Dad',
        'img': 'https://i.pravatar.cc/150?u=9',
        'time': 'Oct 30, 11:00 AM',
        'isMissed': false,
        'isIncoming': true,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                "Calls Request",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryGreen,
                ),
              ), // Matching screenshot title style roughly
            ),
            Expanded(
              child: ListView.builder(
                itemCount: calls.length,
                itemBuilder: (context, index) {
                  final call = calls[index];
                  final isMissed = call['isMissed'] as bool;
                  final isIncoming = call['isIncoming'] as bool;

                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 5,
                    ),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage(call['img'] as String),
                      backgroundColor: Colors.grey.shade300,
                    ),
                    title: Text(
                      call['name'] as String,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Row(
                      children: [
                        Icon(
                          isIncoming ? Icons.call_received : Icons.call_made,
                          size: 16,
                          color: isMissed ? Colors.red : AppColors.primaryGreen,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          call['time'] as String,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    trailing: const Icon(
                      Icons.call,
                      color: AppColors.primaryGreen,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

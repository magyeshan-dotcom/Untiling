import 'package:flutter/material.dart';

import '../services/live_status_service.dart';
import '../widgets/info_card.dart';

class LiveStatusCard extends StatelessWidget {
  const LiveStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    final title = LiveStatusService.getTitle();
    final subtitle = LiveStatusService.getSubtitle();

    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
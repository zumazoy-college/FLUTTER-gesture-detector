import 'package:flutter/material.dart';
import '../models/gesture_model.dart';

class GestureHistoryWidget extends StatelessWidget {
  final List<GestureModel> gestureHistory;

  const GestureHistoryWidget({super.key, required this.gestureHistory});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'История жестов:',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          gestureHistory.isEmpty
              ? Text(
                  'История пуста',
                  style: TextStyle(
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                )
              : Column(
                  children: gestureHistory
                      .asMap()
                      .entries
                      .map(
                        (entry) => ListTile(
                          leading: CircleAvatar(
                            backgroundColor: entry.value.type.color,
                            child: Text(
                              '${entry.key + 1}',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            entry.value.name,
                            style: TextStyle(fontSize: 14),
                          ),
                          trailing: Text(
                            _formatTime(entry.value.timestamp),
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                      )
                      .toList(),
                ),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    return '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}:${timestamp.second.toString().padLeft(2, '0')}';
  }
}

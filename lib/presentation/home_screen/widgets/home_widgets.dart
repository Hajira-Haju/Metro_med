import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/home_controller.dart';
class HomeWidgets{
  static Widget appointmentListCard(Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () {
        Get.dialog(
          Dialog(
            backgroundColor: Colors.white,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['title'] ?? '',
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0b2240))),
                  const SizedBox(height: 10),
                  Text("Category: ${item['category'] ?? '-'}",
                      style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 10),
                  Text("Time: ${item['time'] ?? '-'}",
                      style: const TextStyle(color: Colors.black54)),
                  const Divider(),
                  Text(item['description'] ?? '',
                      style:
                      const TextStyle(color: Colors.black87, height: 1.4)),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0b2240),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () => Get.back(),
                      child: const Text("Close",
                          style: TextStyle(color: Colors.white)),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
      child: Container(
        decoration: boxDecoration(),
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 60,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF0b2240).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.access_time,
                        color: Color(0xFF0b2240), size: 16),
                    const SizedBox(height: 6),
                    Text(item['time'] ?? '',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Color(0xFF0b2240),
                            fontWeight: FontWeight.bold,
                            fontSize: 14)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(item['category'] ?? '',
                            style: const TextStyle(
                                fontSize: 10,
                                color: Color(0xFF0b2240),
                                fontWeight: FontWeight.w600)),
                      ),
                      const Spacer(),
                      const Icon(Icons.arrow_forward_ios,
                          color: Color(0xFF0b2240), size: 14),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(item['title'] ?? '',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF0b2240))),
                  const SizedBox(height: 6),
                  Text(item['description'] ?? '',
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[700],
                          height: 1.4),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

// 🔹 Meeting Card with Dialog
  static Widget meetingListCard(Map<String, dynamic> meeting) {
    return GestureDetector(
      onTap: () {
        Get.dialog(
          Dialog(
            backgroundColor: Colors.white,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meeting['title'] ?? '',
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0b2240))),
                  const SizedBox(height: 10),
                  Text("Host: ${meeting['host'] ?? '-'}",
                      style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 10),
                  Text(
                      "Time: ${meeting['timeFrom']} - ${meeting['timeTo']}",
                      style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 10),
                  Text("Attendees: ${meeting['attendees'] ?? '-'}",
                      style: const TextStyle(color: Colors.black54)),
                  const Divider(),
                  const Text("Discussion: Meeting details go here.",
                      style: TextStyle(color: Colors.black87, height: 1.4)),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0b2240),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () => Get.back(),
                      child: const Text("Close",
                          style: TextStyle(color: Colors.white)),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
      child: Container(
        decoration: boxDecoration(),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 60,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF0b2240).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.groups,
                        color: Color(0xFF0b2240), size: 16),
                    const SizedBox(height: 6),
                    Text(meeting['timeFrom'] ?? '',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Color(0xFF0b2240),
                            fontWeight: FontWeight.bold,
                            fontSize: 14)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text('Meeting',
                            style: TextStyle(
                                fontSize: 10,
                                color: Color(0xFF0b2240),
                                fontWeight: FontWeight.w600)),
                      ),
                      const Spacer(),
                      const Icon(Icons.arrow_forward_ios,
                          color: Color(0xFF0b2240), size: 14),
                    ]),
                    const SizedBox(height: 8),
                    Text(meeting['title'] ?? '',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFF0b2240))),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.person,
                          size: 12, color: Color(0xFF0b2240)),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text("Host: ${meeting['host']}",
                            style: const TextStyle(
                                fontSize: 12, color: Color(0xFF0b2240)),
                            overflow: TextOverflow.ellipsis),
                      ),
                    ]),
                    const SizedBox(height: 4),
                    Row(children: [
                      const Icon(Icons.access_time,
                          size: 12, color: Color(0xFF0b2240)),
                      const SizedBox(width: 4),
                      Text("${meeting['timeFrom']} - ${meeting['timeTo']}",
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFF0b2240))),
                    ]),
                    const SizedBox(height: 4),
                    Text("Attendees: ${meeting['attendees']}",
                        style: TextStyle(
                            fontSize: 11, color: Colors.grey[700]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis)
                  ]),
            )
          ],
        ),
      ),
    );
  }

// Box Decoration
  static BoxDecoration boxDecoration() => BoxDecoration(
    gradient: const LinearGradient(
      colors: [Colors.white, Color(0xFFf8f9fa)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 4))
    ],
  );
  static Widget drawerItem({
    required IconData icon,
    required String title,
    required int index,
    required HomeController controller,
    required VoidCallback onTap,
    Color? color,
  }) {
    final isSelected = controller.selectedDrawerIndex.value == index;
    return Container(
      color: isSelected
          ? const Color(0xFF1a3a5f).withOpacity(0.5)
          : Colors.transparent,
      child: ListTile(
        leading: Icon(icon, color: color ?? Colors.white70),
        title: Text(title,
            style: TextStyle(
                color: color ?? (isSelected ? Colors.white : Colors.white70),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
        onTap: onTap,
      ),
    );
  }
}





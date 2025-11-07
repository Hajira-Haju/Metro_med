// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:flutter_snake_navigationbar/flutter_snake_navigationbar.dart';
//
// class AppointmentScreen extends StatelessWidget {
//   const AppointmentScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final tabController = Get.put(AppointmentTabController());
//     final scaffoldKey = GlobalKey<ScaffoldState>();
//
//     return Scaffold(
//       key: scaffoldKey,
//       backgroundColor: const Color(0xFF0b2240),
//
//       // 🔹 Drawer
//       drawer: Drawer(
//         backgroundColor: const Color(0xFF0b2240),
//         child: Obx(() => ListView(
//           padding: EdgeInsets.zero,
//           children: [
//             DrawerHeader(
//               decoration: const BoxDecoration(color: Color(0xFF1a3a5f)),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Image.asset('assets/mlogo.png',
//                       height: 60, width: 120, fit: BoxFit.contain),
//                   const SizedBox(height: 10),
//                   const Text("Hello, Dr. Smith",
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold)),
//                   const Text("Cardiology Department",
//                       style: TextStyle(color: Colors.white70)),
//                 ],
//               ),
//             ),
//             _drawerItem(
//               icon: Icons.home,
//               title: "Home",
//               index: 0,
//               controller: tabController,
//               onTap: () {
//                 tabController.selectedDrawerIndex.value = 0;
//                 tabController.changeTab(0);
//                 Get.back();
//               },
//             ),
//             _drawerItem(
//               icon: Icons.pending_actions,
//               title: "Pending Appointments",
//               index: 1,
//               controller: tabController,
//               onTap: () {
//                 tabController.selectedDrawerIndex.value = 1;
//                 Get.back();
//                 Get.to(() => PendingAppointmentsPage()); // Replaces current screen
//               },
//             ),
//             _drawerItem(
//               icon: Icons.block,
//               title: "Rejected Appointments",
//               index: 2,
//               controller: tabController,
//               onTap: () {
//                 tabController.selectedDrawerIndex.value = 2;
//                 Get.back();
//                 Get.to(() => RejectedAppointmentsPage());
//               },
//             ),
//             _drawerItem(
//               icon: Icons.support,
//               title: "Support",
//               index: 3,
//               controller: tabController,
//               onTap: () {
//                 tabController.selectedDrawerIndex.value = 3;
//                 Get.back();
//               },
//             ),
//             _drawerItem(
//               icon: Icons.logout,
//               title: "Logout",
//               index: 4,
//               controller: tabController,
//               color: Colors.redAccent,
//               onTap: () {},
//             ),
//           ],
//         )),
//       ),
//
//       // 🔹 Bottom Navigation Bar
//       bottomNavigationBar: Obx(() => Container(
//         margin: const EdgeInsets.only(bottom: 16),
//         child: SnakeNavigationBar.gradient(
//           behaviour: SnakeBarBehaviour.floating,
//           snakeShape: SnakeShape.circle,
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.all(Radius.circular(25)),
//           ),
//           padding: const EdgeInsets.all(12),
//           snakeViewGradient:
//           const LinearGradient(colors: [Colors.white, Colors.white]),
//           selectedItemGradient: const LinearGradient(
//               colors: [Color(0xFF0b2240), Color(0xFF0b2240)]),
//           unselectedItemGradient:
//           const LinearGradient(colors: [Colors.white, Colors.white]),
//           backgroundGradient: const LinearGradient(
//               colors: [Color(0xFF1a3a5f), Color(0xFF1a3a5f)]),
//           showUnselectedLabels: true,
//           showSelectedLabels: true,
//           currentIndex: tabController.selectedIndex.value,
//           onTap: (index) => tabController.changeTab(index),
//           items: const [
//             BottomNavigationBarItem(
//                 icon: Icon(Icons.calendar_today, size: 22),
//                 label: 'Appointments'),
//             BottomNavigationBarItem(
//                 icon: Icon(Icons.people, size: 22), label: 'Meetings'),
//           ],
//         ),
//       )),
//
//       // 🔹 Body
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Custom AppBar
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF0b2240),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.3),
//                     blurRadius: 10,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: IconButton(
//                       onPressed: () => scaffoldKey.currentState?.openDrawer(),
//                       icon:
//                       const Icon(Icons.menu, color: Colors.white, size: 22),
//                     ),
//                   ),
//                   Column(
//                     children: [
//                       Image.asset('assets/mlogo.png',
//                           height: 50, width: 120, fit: BoxFit.contain),
//                       const SizedBox(height: 4),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 12, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: const Row(
//                           children: [
//                             Icon(Icons.calendar_today,
//                                 color: Colors.white70, size: 14),
//                             SizedBox(width: 6),
//                             Text("June 23, 2024",
//                                 style: TextStyle(
//                                     color: Colors.white70, fontSize: 12)),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: IconButton(
//                       onPressed: () {},
//                       icon: const Icon(Icons.notifications_none,
//                           color: Colors.white, size: 22),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             // 🔹 Tab List Section
//             Expanded(
//               child: Obx(() {
//                 final currentTab = tabController.selectedIndex.value;
//                 final list = currentTab == 0
//                     ? tabController.appointments
//                     : tabController.meetings;
//
//                 return ListView.builder(
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   itemCount: list.length,
//                   itemBuilder: (context, index) {
//                     final item = list[index];
//                     return Container(
//                       margin: const EdgeInsets.only(bottom: 12),
//                       child: currentTab == 0
//                           ? _appointmentListCard(item)
//                           : _meetingListCard(item),
//                     );
//                   },
//                 );
//               }),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // 🔹 Appointment Card with Dialog
//   Widget _appointmentListCard(Map<String, dynamic> item) {
//     return GestureDetector(
//       onTap: () {
//         Get.dialog(
//           Dialog(
//             backgroundColor: Colors.white,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(item['title'] ?? '',
//                       style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF0b2240))),
//                   const SizedBox(height: 10),
//                   Text("Category: ${item['category'] ?? '-'}",
//                       style: const TextStyle(color: Colors.black54)),
//                   const SizedBox(height: 10),
//                   Text("Time: ${item['time'] ?? '-'}",
//                       style: const TextStyle(color: Colors.black54)),
//                   const Divider(),
//                   Text(item['description'] ?? '',
//                       style:
//                       const TextStyle(color: Colors.black87, height: 1.4)),
//                   const SizedBox(height: 16),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF0b2240),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10)),
//                       ),
//                       onPressed: () => Get.back(),
//                       child: const Text("Close",
//                           style: TextStyle(color: Colors.white)),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//       child: Container(
//         decoration: _boxDecoration(),
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               width: 60,
//               padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF0b2240).withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(Icons.access_time,
//                         color: Color(0xFF0b2240), size: 16),
//                     const SizedBox(height: 6),
//                     Text(item['time'] ?? '',
//                         textAlign: TextAlign.center,
//                         style: const TextStyle(
//                             color: Color(0xFF0b2240),
//                             fontWeight: FontWeight.bold,
//                             fontSize: 14)),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: Colors.blue[50],
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Text(item['category'] ?? '',
//                             style: const TextStyle(
//                                 fontSize: 10,
//                                 color: Color(0xFF0b2240),
//                                 fontWeight: FontWeight.w600)),
//                       ),
//                       const Spacer(),
//                       const Icon(Icons.arrow_forward_ios,
//                           color: Color(0xFF0b2240), size: 14),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Text(item['title'] ?? '',
//                       style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                           color: Color(0xFF0b2240))),
//                   const SizedBox(height: 6),
//                   Text(item['description'] ?? '',
//                       style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey[700],
//                           height: 1.4),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // 🔹 Meeting Card with Dialog
//   Widget _meetingListCard(Map<String, dynamic> meeting) {
//     return GestureDetector(
//       onTap: () {
//         Get.dialog(
//           Dialog(
//             backgroundColor: Colors.white,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(meeting['title'] ?? '',
//                       style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF0b2240))),
//                   const SizedBox(height: 10),
//                   Text("Host: ${meeting['host'] ?? '-'}",
//                       style: const TextStyle(color: Colors.black54)),
//                   const SizedBox(height: 10),
//                   Text(
//                       "Time: ${meeting['timeFrom']} - ${meeting['timeTo']}",
//                       style: const TextStyle(color: Colors.black54)),
//                   const SizedBox(height: 10),
//                   Text("Attendees: ${meeting['attendees'] ?? '-'}",
//                       style: const TextStyle(color: Colors.black54)),
//                   const Divider(),
//                   const Text("Discussion: Meeting details go here.",
//                       style: TextStyle(color: Colors.black87, height: 1.4)),
//                   const SizedBox(height: 16),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF0b2240),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10)),
//                       ),
//                       onPressed: () => Get.back(),
//                       child: const Text("Close",
//                           style: TextStyle(color: Colors.white)),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//       child: Container(
//         decoration: _boxDecoration(),
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           children: [
//             Container(
//               width: 60,
//               padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF0b2240).withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(Icons.groups,
//                         color: Color(0xFF0b2240), size: 16),
//                     const SizedBox(height: 6),
//                     Text(meeting['timeFrom'] ?? '',
//                         textAlign: TextAlign.center,
//                         style: const TextStyle(
//                             color: Color(0xFF0b2240),
//                             fontWeight: FontWeight.bold,
//                             fontSize: 14)),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: Colors.green[50],
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: const Text('Meeting',
//                             style: TextStyle(
//                                 fontSize: 10,
//                                 color: Color(0xFF0b2240),
//                                 fontWeight: FontWeight.w600)),
//                       ),
//                       const Spacer(),
//                       const Icon(Icons.arrow_forward_ios,
//                           color: Color(0xFF0b2240), size: 14),
//                     ]),
//                     const SizedBox(height: 8),
//                     Text(meeting['title'] ?? '',
//                         style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                             color: Color(0xFF0b2240))),
//                     const SizedBox(height: 6),
//                     Row(children: [
//                       const Icon(Icons.person,
//                           size: 12, color: Color(0xFF0b2240)),
//                       const SizedBox(width: 4),
//                       Expanded(
//                         child: Text("Host: ${meeting['host']}",
//                             style: const TextStyle(
//                                 fontSize: 12, color: Color(0xFF0b2240)),
//                             overflow: TextOverflow.ellipsis),
//                       ),
//                     ]),
//                     const SizedBox(height: 4),
//                     Row(children: [
//                       const Icon(Icons.access_time,
//                           size: 12, color: Color(0xFF0b2240)),
//                       const SizedBox(width: 4),
//                       Text("${meeting['timeFrom']} - ${meeting['timeTo']}",
//                           style: const TextStyle(
//                               fontSize: 12, color: Color(0xFF0b2240))),
//                     ]),
//                     const SizedBox(height: 4),
//                     Text("Attendees: ${meeting['attendees']}",
//                         style: TextStyle(
//                             fontSize: 11, color: Colors.grey[700]),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis)
//                   ]),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Box Decoration
//   BoxDecoration _boxDecoration() => BoxDecoration(
//     gradient: const LinearGradient(
//       colors: [Colors.white, Color(0xFFf8f9fa)],
//       begin: Alignment.topLeft,
//       end: Alignment.bottomRight,
//     ),
//     borderRadius: BorderRadius.circular(16),
//     boxShadow: [
//       BoxShadow(
//           color: Colors.black.withOpacity(0.1),
//           blurRadius: 10,
//           offset: const Offset(0, 4))
//     ],
//   );
// }
//
// // Drawer Item Helper
// Widget _drawerItem({
//   required IconData icon,
//   required String title,
//   required int index,
//   required AppointmentTabController controller,
//   required VoidCallback onTap,
//   Color? color,
// }) {
//   final isSelected = controller.selectedDrawerIndex.value == index;
//   return Container(
//     color: isSelected
//         ? const Color(0xFF1a3a5f).withOpacity(0.5)
//         : Colors.transparent,
//     child: ListTile(
//       leading: Icon(icon, color: color ?? Colors.white70),
//       title: Text(title,
//           style: TextStyle(
//               color: color ?? (isSelected ? Colors.white : Colors.white70),
//               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
//       onTap: onTap,
//     ),
//   );
// }
// // 🔹 Controller
// // class AppointmentTabController extends GetxController {
// //   var selectedIndex = 0.obs;
// //   var selectedDrawerIndex = 0.obs; // default: Home
// //
// //   void changeTab(int index) => selectedIndex.value = index;
// //
// //   final appointments = [
// //     {
// //       "time": "2:00 PM",
// //       "title": "Tylis Manalo",
// //       "category": "Supplier",
// //       "description":
// //       "Discussion on latest supplier updates, delivery timelines, and next order planning."
// //     },
// //     {
// //       "time": "3:30 PM",
// //       "title": "Wing Up Session",
// //       "category": "Physical Therapy",
// //       "description":
// //       "Weekly physical therapy session focusing on movement and stretching."
// //     },
// //     {
// //       "time": "4:15 PM",
// //       "title": "Nutrition Consult",
// //       "category": "Diet Planning",
// //       "description":
// //       "Diet plan discussion and nutritional guidance session."
// //     },
// //     {
// //       "time": "5:00 PM",
// //       "title": "Follow-up Check",
// //       "category": "General",
// //       "description": "Regular follow-up appointment for progress monitoring."
// //     },
// //   ].obs;
// //
// //   final meetings = [
// //     {
// //       "title": "Team Strategy Meeting",
// //       "host": "Dr. Williams",
// //       "timeFrom": "10:00 AM",
// //       "timeTo": "11:30 AM",
// //       "attendees": "Dr. Smith, Dr. Adams, Nurse Amy, Technician John",
// //     },
// //     {
// //       "title": "Inter-Department Sync",
// //       "host": "Dr. Johnson",
// //       "timeFrom": "2:00 PM",
// //       "timeTo": "3:00 PM",
// //       "attendees": "Admin Staff, IT Team, HR Representatives",
// //     },
// //     {
// //       "title": "Training Session",
// //       "host": "Dr. Anderson",
// //       "timeFrom": "4:00 PM",
// //       "timeTo": "5:30 PM",
// //       "attendees": "Medical Staff, Technicians",
// //     },
// //     {
// //       "title": "Case Review",
// //       "host": "Dr. Martinez",
// //       "timeFrom": "6:00 PM",
// //       "timeTo": "7:00 PM",
// //       "attendees": "Senior Doctors, Specialists",
// //     },
// //   ].obs;
// // }
//
//
//
//
// class RejectedAppointmentsPage extends StatelessWidget {
//   RejectedAppointmentsPage({super.key});
//
//   final RejectedAppointmentController controller = Get.put(RejectedAppointmentController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text(
//           'Rejected Appointments',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//             fontSize: 18.sp,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: const Color(0xFF0b2240),
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.white),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_new_rounded),
//           onPressed: () {
//             Get.back();
//           },
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.filter_list),
//             onPressed: () {
//               // Add filter functionality
//             },
//           ),
//         ],
//       ),
//       body: Obx(() {
//         if (controller.rejectedAppointments.isEmpty) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.block_outlined,
//                   size: 80.w,
//                   color: const Color(0xFF0b2240).withOpacity(0.3),
//                 ),
//                 SizedBox(height: 16.h),
//                 Text(
//                   'No Rejected Appointments',
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     color: const Color(0xFF0b2240).withOpacity(0.6),
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 SizedBox(height: 8.h),
//                 Text(
//                   'All appointments are approved or pending',
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: const Color(0xFF0b2240).withOpacity(0.4),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         }
//
//         return Column(
//           children: [
//             // Header stats
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(16.w),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF0b2240),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(20.r),
//                   bottomRight: Radius.circular(20.r),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   _buildStatItem(
//                     '${controller.rejectedAppointments.length}',
//                     'Total Rejected',
//                     Colors.white,
//                   ),
//
//                 ],
//               ),
//             ),
//             SizedBox(height: 16.h),
//             Expanded(
//               child: ListView.builder(
//                 padding: EdgeInsets.all(16.w),
//                 itemCount: controller.rejectedAppointments.length,
//                 itemBuilder: (context, index) {
//                   final appointment = controller.rejectedAppointments[index];
//                   return _buildAppointmentCard(appointment, index);
//                 },
//               ),
//             ),
//           ],
//         );
//       }),
//     );
//   }
//
//   Widget _buildStatItem(String value, String label, Color color) {
//     return Column(
//       children: [
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 24.sp,
//             fontWeight: FontWeight.bold,
//             color: color,
//           ),
//         ),
//         SizedBox(height: 4.h),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 12.sp,
//             color: color.withOpacity(0.8),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildAppointmentCard(Appointment appointment, int index) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 12.h),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFF0b2240).withOpacity(0.08),
//             blurRadius: 8.r,
//             offset: const Offset(0, 2),
//           ),
//         ],
//         border: Border.all(
//           color: const Color(0xFF0b2240).withOpacity(0.08),
//           width: 0.5.w,
//         ),
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(12.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header row with time and status
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF0b2240),
//                     borderRadius: BorderRadius.circular(6.r),
//                   ),
//                   child: Text(
//                     appointment.time,
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 10.sp,
//                     ),
//                   ),
//                 ),
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
//                   decoration: BoxDecoration(
//                     color: Colors.red.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(6.r),
//                     border: Border.all(color: Colors.red.withOpacity(0.3)),
//                   ),
//                   child: Text(
//                     appointment.status,
//                     style: TextStyle(
//                       color: Colors.red,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 10.sp,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             SizedBox(height: 12.h),
//
//             // Title and category row
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Icon placeholder
//                 Container(
//                   width: 32.w,
//                   height: 32.w,
//                   decoration: BoxDecoration(
//                     color: Colors.red.withOpacity(0.08),
//                     borderRadius: BorderRadius.circular(8.r),
//                   ),
//                   child: Icon(
//                     Icons.block,
//                     size: 16.w,
//                     color: Colors.red,
//                   ),
//                 ),
//                 SizedBox(width: 10.w),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         appointment.title,
//                         style: TextStyle(
//                           fontSize: 15.sp,
//                           fontWeight: FontWeight.w600,
//                           color: const Color(0xFF0b2240),
//                         ),
//                       ),
//                       SizedBox(height: 2.h),
//                       Text(
//                         appointment.category,
//                         style: TextStyle(
//                           fontSize: 12.sp,
//                           color: const Color(0xFF0b2240).withOpacity(0.6),
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//
//             SizedBox(height: 8.h),
//
//             // Description
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(10.w),
//               decoration: BoxDecoration(
//                 color: Colors.red.withOpacity(0.03),
//                 borderRadius: BorderRadius.circular(6.r),
//               ),
//               child: Text(
//                 appointment.description,
//                 style: TextStyle(
//                   fontSize: 12.sp,
//                   color: const Color(0xFF0b2240).withOpacity(0.7),
//                   height: 1.3,
//                 ),
//               ),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
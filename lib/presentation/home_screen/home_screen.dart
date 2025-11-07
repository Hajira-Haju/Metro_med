import 'package:flutter/material.dart';
import 'package:flutter_snake_navigationbar/flutter_snake_navigationbar.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:metro_med_grp/presentation/home_screen/widgets/home_widgets.dart';

import '../pending_appointment_screen/pending_appointment_screen.dart';
import '../rejected_appointment_screen/rejected_appointment_screen.dart';
import 'controller/home_controller.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabController = Get.put(HomeController());
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: const Color(0xFF0b2240),

      // 🔹 Drawer
      drawer: Drawer(
        backgroundColor: const Color(0xFF0b2240),
        child: Obx(() =>
            ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: const BoxDecoration(color: Color(0xFF1a3a5f)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset('assets/mlogo.png',
                          height: 60, width: 120, fit: BoxFit.contain),
                      const SizedBox(height: 10),
                      const Text("Hello, Dr. Smith",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      const Text("Cardiology Department",
                          style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                HomeWidgets.drawerItem(
                  icon: Icons.home,
                  title: "Home",
                  index: 0,
                  controller: tabController,
                  onTap: () {
                    tabController.selectedDrawerIndex.value = 0;
                    tabController.changeTab(0);
                    Get.back();
                  },
                ),
                HomeWidgets.drawerItem(
                  icon: Icons.pending_actions,
                  title: "Pending Appointments",
                  index: 1,
                  controller: tabController,
                  onTap: () {
                    tabController.selectedDrawerIndex.value = 1;
                    Get.back();
                    Get.to(() =>
                        PendingAppointmentsPage()); // Replaces current screen
                  },
                ),
                HomeWidgets.drawerItem(
                  icon: Icons.block,
                  title: "Rejected Appointments",
                  index: 2,
                  controller: tabController,
                  onTap: () {
                    tabController.selectedDrawerIndex.value = 2;
                    Get.back();
                    Get.to(() => RejectedAppointmentsPage());
                  },
                ),
                HomeWidgets.drawerItem(
                  icon: Icons.support,
                  title: "Support",
                  index: 3,
                  controller: tabController,
                  onTap: () {
                    tabController.selectedDrawerIndex.value = 3;
                    Get.back();
                  },
                ),
                HomeWidgets.drawerItem(
                  icon: Icons.logout,
                  title: "Logout",
                  index: 4,
                  controller: tabController,
                  color: Colors.redAccent,
                  onTap: () {},
                ),
              ],
            )),
      ),

      // 🔹 Bottom Navigation Bar
      bottomNavigationBar: Obx(() =>
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            child: SnakeNavigationBar.gradient(
              behaviour: SnakeBarBehaviour.floating,
              snakeShape: SnakeShape.circle,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(25)),
              ),
              padding: const EdgeInsets.all(12),
              snakeViewGradient:
              const LinearGradient(colors: [Colors.white, Colors.white]),
              selectedItemGradient: const LinearGradient(
                  colors: [Color(0xFF0b2240), Color(0xFF0b2240)]),
              unselectedItemGradient:
              const LinearGradient(colors: [Colors.white, Colors.white]),
              backgroundGradient: const LinearGradient(
                  colors: [Color(0xFF1a3a5f), Color(0xFF1a3a5f)]),
              showUnselectedLabels: true,
              showSelectedLabels: true,
              currentIndex: tabController.selectedIndex.value,
              onTap: (index) => tabController.changeTab(index),
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.calendar_today, size: 22),
                    label: 'Appointments'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.people, size: 22), label: 'Meetings'),
              ],
            ),
          )),

      // 🔹 Body
      body: SafeArea(
        child: Column(
          children: [
            // Custom AppBar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF0b2240),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      onPressed: () => scaffoldKey.currentState?.openDrawer(),
                      icon:
                      const Icon(Icons.menu, color: Colors.white, size: 22),
                    ),
                  ),
                  Column(
                    children: [
                      Image.asset('assets/mlogo.png',
                          height: 50, width: 120, fit: BoxFit.contain),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.calendar_today,
                                color: Colors.white70, size: 14),
                            SizedBox(width: 6),
                            Text("June 23, 2024",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none,
                          color: Colors.white, size: 22),
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Tab List Section
            Expanded(
              child: Obx(() {
                final currentTab = tabController.selectedIndex.value;
                final list = currentTab == 0
                    ? tabController.appointments
                    : tabController.meetings;

                return ListView.builder(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final item = list[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: currentTab == 0
                          ? HomeWidgets.appointmentListCard(item)
                          : HomeWidgets.meetingListCard(item),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
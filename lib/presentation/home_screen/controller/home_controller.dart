import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class HomeController extends GetxController {
  var selectedIndex = 0.obs;
  var selectedDrawerIndex = 0.obs; // default: Home

  void changeTab(int index) => selectedIndex.value = index;

  final appointments = [
    {
      "time": "2:00 PM",
      "title": "Tylis Manalo",
      "category": "Supplier",
      "description":
      "Discussion on latest supplier updates, delivery timelines, and next order planning."
    },
    {
      "time": "3:30 PM",
      "title": "Wing Up Session",
      "category": "Physical Therapy",
      "description":
      "Weekly physical therapy session focusing on movement and stretching."
    },
    {
      "time": "4:15 PM",
      "title": "Nutrition Consult",
      "category": "Diet Planning",
      "description":
      "Diet plan discussion and nutritional guidance session."
    },
    {
      "time": "5:00 PM",
      "title": "Follow-up Check",
      "category": "General",
      "description": "Regular follow-up appointment for progress monitoring."
    },
  ].obs;

  final meetings = [
    {
      "title": "Team Strategy Meeting",
      "host": "Dr. Williams",
      "timeFrom": "10:00 AM",
      "timeTo": "11:30 AM",
      "attendees": "Dr. Smith, Dr. Adams, Nurse Amy, Technician John",
    },
    {
      "title": "Inter-Department Sync",
      "host": "Dr. Johnson",
      "timeFrom": "2:00 PM",
      "timeTo": "3:00 PM",
      "attendees": "Admin Staff, IT Team, HR Representatives",
    },
    {
      "title": "Training Session",
      "host": "Dr. Anderson",
      "timeFrom": "4:00 PM",
      "timeTo": "5:30 PM",
      "attendees": "Medical Staff, Technicians",
    },
    {
      "title": "Case Review",
      "host": "Dr. Martinez",
      "timeFrom": "6:00 PM",
      "timeTo": "7:00 PM",
      "attendees": "Senior Doctors, Specialists",
    },
  ].obs;
}
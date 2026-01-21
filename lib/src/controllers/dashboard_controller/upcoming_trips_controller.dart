import 'package:get/get.dart';

class UpcomingTripsController extends GetxController {
  //observale trip
  var trips = <TripModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadTrips();
  }

  void loadTrips() {
    trips.value = [
      TripModel(
        activity: 'Book Flight to Tokyo',
        date: 'Nov 25, 2025',
        status: TripStatus.confirmed,
      ),
      TripModel(
        activity: 'Approve expense for NYC',
        date: 'Nov 29, 2025',
        status: TripStatus.pending,
      ),
      TripModel(
        activity: 'Pre-Booking',
        date: 'Nov 29, 2025',
        status: TripStatus.processing,
      ),
      TripModel(
        activity: 'Pre-Booking',
        date: 'Nov 30, 2025',
        status: TripStatus.cancelled,
      ),
      TripModel(
        activity: 'Cooridinate Group Visa for Europe',
        date: 'Dec 12, 2025',
        status: TripStatus.processing,
      ),
      TripModel(
        activity: 'Cooridinate Group Visa for Europe',
        date: 'Nov 29, 2025',
        status: TripStatus.confirmed,
      ),
    ];
  }

  void addNewTrip() {
    Get.snackbar(
      'New Trip',
      'Add new trip functionality',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void deleteTrip(int index) {
    trips.removeAt(index);
  }

  void updateTripStatus(int index, TripStatus newStatus) {
    trips[index].status = newStatus;
    trips.refresh();
  }
}

//trip status enum
enum TripStatus { confirmed, pending, processing, cancelled }

//trip model
class TripModel {
  String activity;
  String date;
  TripStatus status;

  TripModel({
    required this.activity,
    required this.date,
    required this.status,
  });
}

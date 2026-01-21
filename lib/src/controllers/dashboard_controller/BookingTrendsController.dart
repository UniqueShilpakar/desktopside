
import 'package:get/get.dart';

class Bookingtrendscontroller extends GetxController {
  var selectedView = 'Monthly'.obs;

  final List<String> months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  //data of points
  final List<double> bookingsData = [
    40, 65, 85, 110, 120, 100,
    130, 180, 160, 230, 240, 260,
  ];

  final List<double> revenueData = [
    50,
    80,
    100,
    150,
    160,
    140,
    180,
    250,
    220,
    310,
    320,
    350,
  ];

  void changeView(String view) {
    selectedView.value = view;
  }
}


import 'package:get/get.dart';

class ChartsController extends GetxController {
  //here are the top 10 airlines
  final List<AirlineData> airlinesData = [
    AirlineData(name: 'Qatar Airways', percentage: 14.74, value: 500),
    AirlineData(name: 'Thai Airlines', percentage: 13.22, value: 450),
    AirlineData(name: 'Emirates', percentage: 8.56, value: 291),
    AirlineData(name: 'Etihad', percentage: 11.74, value: 399),
    AirlineData(name: 'Turkish Airlines', percentage: 10.59, value: 360),
    AirlineData(name: 'Oman Air', percentage: 8.82, value: 300),
    AirlineData(name: 'Singapore', percentage: 10.29, value: 350),
    AirlineData(name: 'Malaysia', percentage: 11.76, value: 400),
    AirlineData(name: 'Others', percentage: 8.24, value: 280),
    AirlineData(name: 'Air India', percentage: 2.04, value: 69),
  ];

  //datas of bargraph(agent performance data)
  final List<AgentData> agentsData = [
    AgentData(name: 'Agent A', bookings: 220, revenue: 180),
    AgentData(name: 'Agent B', bookings: 200, revenue: 150),
    AgentData(name: 'Agent C', bookings: 100, revenue: 60),
    AgentData(name: 'Agent D', bookings: 160, revenue: 80),
    AgentData(name: 'Agent E', bookings: 240, revenue: 100),
  ];
}

class AirlineData {
  final String name;
  final double percentage;
  final int value;

  AirlineData({
    required this.name,
    required this.percentage,
    required this.value,
  });
}

class AgentData {
  final String name;
  final int bookings;
  final int revenue;

  AgentData({
    required this.name,
    required this.bookings,
    required this.revenue,
  });
}

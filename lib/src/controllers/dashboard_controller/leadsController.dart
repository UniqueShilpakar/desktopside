import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LeadsController extends GetxController {
  final RxList<LeadStatusData> leadStatusData = <LeadStatusData>[].obs;
  final RxList<SectorData> topSectorsData = <SectorData>[].obs;
  final RxList<RecentLead> recentLeads = <RecentLead>[].obs; 

  @override
  void onInit() {
    super.onInit();
    fetchLeadStatusData();
    fetchTopSectorsData();
    fetchRecentLeads(); 
  }

  void fetchLeadStatusData() {
    leadStatusData.value = [
      LeadStatusData(status: 'New', count: 120, color: const Color(0xFF0082E0)),
      LeadStatusData(status: 'In Progress', count: 175, color: const Color(0xFFE48100)),
      LeadStatusData(status: 'Converted', count: 50, color: const Color(0xFF00CB08)),
      LeadStatusData(status: 'Closed/Lost', count: 20, color: const Color(0xFFD30000)),
    ];
  }

  void fetchTopSectorsData() {
    topSectorsData.value = [
      SectorData(route: 'KTM-DOH', percentage: 12.05, color: const Color(0xFFB39DDB)),
      SectorData(route: 'KTM-DXB', percentage: 17.87, color: const Color(0xFFF48FB1)),
      SectorData(route: 'KTM-DEL', percentage: 15.60, color: const Color(0xFF80DEEA)),
      SectorData(route: 'KTM-NYC', percentage: 16.10, color: const Color(0xFFFFA726)),
      SectorData(route: 'KTM-LON', percentage: 10.71, color: const Color(0xFF7986CB)),
      SectorData(route: 'KTM-TOK', percentage: 4.22, color: const Color(0xFF81C784)),
      SectorData(route: 'KTM-MAN', percentage: 7.16, color: const Color(0xFFBA68C8)),
      SectorData(route: 'KTM-QTR', percentage: 4.76, color: const Color(0xFF4FC3F7)),
      SectorData(route: 'KTM-SIN', percentage: 3.67, color: const Color(0xFF64B5F6)),
      SectorData(route: 'KTM-KUL', percentage: 7.86, color: const Color(0xFFFFD54F)),
    ];
  }

  // method to fetch recent leads
  void fetchRecentLeads() {
    recentLeads.value = [
      RecentLead(
        pnr: 'ABC001',
        passengerName: 'Ram Kumar Sharma',
        airline: 'Qatar Airways',
        sector: 'KTM-DOH-LHR',
        departureDate: 'Nov 25, 2025',
        agent: 'Agent A',
        status: 'Confirmed',
        statusColor: const Color(0xFF10B981),
        amount: 125000,
      ),
      RecentLead(
        pnr: 'DEF456',
        passengerName: 'Sita Adhikari',
        airline: 'Emirates',
        sector: 'KTM-DXB-SYD',
        departureDate: 'Nov 28, 2025',
        agent: 'Agent B',
        status: 'Pending',
        statusColor: const Color(0xFFF59E0B),
        amount: 185000,
      ),
      RecentLead(
        pnr: 'GHI789',
        passengerName: 'Hari Bahadur Thapa',
        airline: 'Turkish Airlines',
        sector: 'KTM-IST-JFK',
        departureDate: 'Dec 01, 2025',
        agent: 'Agent C',
        status: 'Confirmed',
        statusColor: const Color(0xFF10B981),
        amount: 165000,
      ),
      RecentLead(
        pnr: 'JKL012',
        passengerName: 'Maya Gurung',
        airline: 'Thai Airways',
        sector: 'KTM-BKK',
        departureDate: 'Nov 30, 2025',
        agent: 'Agent A',
        status: 'Processing',
        statusColor: const Color(0xFF3B82F6),
        amount: 45000,
      ),
      RecentLead(
        pnr: 'MNO345',
        passengerName: 'Krishna Prasad Oli',
        airline: 'Etihad Airways',
        sector: 'KTM-AUH-LHR',
        departureDate: 'Dec 05, 2025',
        agent: 'Agent D',
        status: 'Cancelled',
        statusColor: const Color(0xFFEF4444),
        amount: 138000,
      ),
    ];
  }
}

class LeadStatusData {
  final String status;
  final int count;
  final Color color;

  LeadStatusData({
    required this.status,
    required this.count,
    required this.color,
  });
}

class SectorData {
  final String route;
  final double percentage;
  final Color color;

  SectorData({
    required this.route,
    required this.percentage,
    required this.color,
  });
}

//  RecentLead model
class RecentLead {
  final String pnr;
  final String passengerName;
  final String airline;
  final String sector;
  final String departureDate;
  final String agent;
  final String status;
  final Color statusColor;
  final int amount;

  RecentLead({
    required this.pnr,
    required this.passengerName,
    required this.airline,
    required this.sector,
    required this.departureDate,
    required this.agent,
    required this.status,
    required this.statusColor,
    required this.amount,
  });
}
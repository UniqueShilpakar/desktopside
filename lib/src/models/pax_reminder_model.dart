class PaxReminderModel {
  final String sn;
  final String paxName;
  final String flightTime;
  final String route;
  final String paymentStatus;
  final String channel;
  final String action;
  final String? countdown;

  PaxReminderModel({
    required this.sn,
    required this.paxName,
    required this.flightTime,
    required this.route,
    required this.paymentStatus,
    required this.channel,
    required this.action,
    this.countdown,
  });
}

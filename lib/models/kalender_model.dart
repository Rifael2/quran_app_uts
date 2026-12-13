class KalenderModel {
  final String ceToday;
  final String ceDayName;
  final String hijrToday;
  final String hijrDayName;

  KalenderModel({
    required this.ceToday,
    required this.ceDayName,
    required this.hijrToday,
    required this.hijrDayName,
  });

  factory KalenderModel.fromJson(Map<String, dynamic> json) {
    final ce = json['ce'] as Map<String, dynamic>? ?? {};
    final hijr = json['hijr'] as Map<String, dynamic>? ?? {};

    return KalenderModel(
      ceToday: ce['today'] ?? '-',
      ceDayName: ce['dayName'] ?? '-',
      hijrToday: hijr['today'] ?? '-',
      hijrDayName: hijr['dayName'] ?? '-',
    );
  }
}
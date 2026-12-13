class HusnaModel {
  final int id;
  final String arab;
  final String latin;
  final String indo;

  HusnaModel({
    required this.id,
    required this.arab,
    required this.latin,
    required this.indo,
  });

  factory HusnaModel.fromJson(Map<String, dynamic> json) {
    return HusnaModel(
      id: json['id'] ?? 0,
      arab: json['arab'] ?? '',
      latin: json['latin'] ?? '',
      indo: json['indo'] ?? '',
    );
  }
}
// Model untuk menampilkan detail hadits (Random & Show)
class HaditsModel {
  final int id;
  final String arab;
  final String indo;
  final String grade;
  final String takhrij;
  final String hikmah;

  HaditsModel({
    required this.id,
    required this.arab,
    required this.indo,
    required this.grade,
    required this.takhrij,
    required this.hikmah,
  });

  factory HaditsModel.fromJson(Map<String, dynamic> json) {
    final text = json['text'] as Map<String, dynamic>? ?? {};
    return HaditsModel(
      id: json['id'] ?? 0,
      arab: text['ar'] ?? '',
      indo: text['id'] ?? '',
      grade: json['grade'] ?? '-',
      takhrij: json['takhrij'] ?? '-',
      hikmah: json['hikmah'] ?? '-',
    );
  }
}

// Model untuk list hasil pencarian
class HaditsSearchModel {
  final int id;
  final String text;
  final List<String> focus;

  HaditsSearchModel({
    required this.id,
    required this.text,
    required this.focus,
  });

  factory HaditsSearchModel.fromJson(Map<String, dynamic> json) {
    return HaditsSearchModel(
      id: json['id'] ?? 0,
      text: json['text'] ?? '',
      focus: (json['focus'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
    );
  }
}
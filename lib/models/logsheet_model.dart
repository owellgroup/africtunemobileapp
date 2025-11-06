import 'company_model.dart';
import 'music_model.dart';

class LogSheet {
  final int id;
  final String title;
  final String? createdDate;
  final Company? company;
  final List<ArtistWork>? selectedMusic;

  LogSheet({
    required this.id,
    required this.title,
    this.createdDate,
    this.company,
    this.selectedMusic,
  });

  factory LogSheet.fromJson(Map<String, dynamic> json) {
    return LogSheet(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      createdDate: json['createdDate'],
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
      selectedMusic: json['selectedMusic'] != null
          ? (json['selectedMusic'] as List).map((e) => ArtistWork.fromJson(e)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'createdDate': createdDate,
      'company': company?.toJson(),
      'selectedMusic': selectedMusic?.map((e) => e.toJson()).toList(),
    };
  }
}


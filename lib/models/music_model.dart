import 'user_model.dart';

class ArtistWork {
  final int id;
  final String? artistId;
  final String title;
  final String? albumName;
  final String? artist;
  final String? groupOrBandOrStageName;
  final String? featuredArtist;
  final String? producer;
  final String? workId;
  final String? duration;
  final String fileUrl;
  final String fileType;
  final String? country;
  final String? uploadedDate;
  final Map<String, dynamic>? artistUploadType;
  final Map<String, dynamic>? artistWorkType;
  final Map<String, dynamic>? status;
  final String? isrcCode;
  final String? notes;
  final User? user;

  ArtistWork({
    required this.id,
    this.artistId,
    required this.title,
    this.albumName,
    this.artist,
    this.groupOrBandOrStageName,
    this.featuredArtist,
    this.producer,
    this.workId,
    this.duration,
    required this.fileUrl,
    required this.fileType,
    this.country,
    this.uploadedDate,
    this.artistUploadType,
    this.artistWorkType,
    this.status,
    this.isrcCode,
    this.notes,
    this.user,
  });

  factory ArtistWork.fromJson(Map<String, dynamic> json) {
    return ArtistWork(
      id: json['id'] ?? 0,
      artistId: json['ArtistId'] ?? json['artistId'],
      title: json['title'] ?? '',
      albumName: json['albumName'],
      artist: json['artist'],
      groupOrBandOrStageName: json['GroupOrBandOrStageName'] ?? json['groupOrBandOrStageName'],
      featuredArtist: json['featuredArtist'],
      producer: json['producer'],
      workId: json['workId'],
      duration: json['Duration'] ?? json['duration'],
      fileUrl: json['fileUrl'] ?? '',
      fileType: json['fileType'] ?? '',
      country: json['country'],
      uploadedDate: json['uploadedDate'],
      artistUploadType: json['artistUploadType'],
      artistWorkType: json['artistWorkType'],
      status: json['status'],
      isrcCode: json['ISRC_code'] ?? json['isrcCode'],
      notes: json['notes'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ArtistId': artistId,
      'title': title,
      'albumName': albumName,
      'artist': artist,
      'GroupOrBandOrStageName': groupOrBandOrStageName,
      'featuredArtist': featuredArtist,
      'producer': producer,
      'workId': workId,
      'Duration': duration,
      'fileUrl': fileUrl,
      'fileType': fileType,
      'country': country,
      'uploadedDate': uploadedDate,
      'isrcCode': isrcCode,
      'notes': notes,
    };
  }

  bool get isVideo {
    final type = fileType.toLowerCase();
    final url = fileUrl.toLowerCase();
    return type.contains('video') || 
           url.contains('.mp4') || 
           url.contains('.avi') || 
           url.contains('.mov') ||
           url.contains('.wmv') ||
           url.contains('.flv') ||
           url.contains('.webm');
  }

  bool get isAudio {
    return !isVideo;
  }
}


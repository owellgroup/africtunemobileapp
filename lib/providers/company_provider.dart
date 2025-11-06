import 'package:flutter/foundation.dart';
import '../models/company_model.dart';
import '../models/music_model.dart';
import '../models/logsheet_model.dart';
import '../services/api_service.dart';

class CompanyProvider with ChangeNotifier {
  Company? _profile;
  List<ArtistWork> _approvedMusic = [];
  List<LogSheet> _logSheets = [];
  Map<String, dynamic>? _stats;
  bool _isLoading = false;
  String? _error;

  Company? get profile => _profile;
  List<ArtistWork> get approvedMusic => _approvedMusic;
  List<LogSheet> get logSheets => _logSheets;
  Map<String, dynamic>? get stats => _stats;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadProfile() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getCompanyProfile();
      _profile = Company.fromJson(data);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadApprovedMusic() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getApprovedMusic();
      _approvedMusic = (data as List).map((e) => ArtistWork.fromJson(e)).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadLogSheets() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getLogSheets();
      _logSheets = (data as List).map((e) => LogSheet.fromJson(e)).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadStats() async {
    try {
      _isLoading = true;
      notifyListeners();
      _stats = await ApiService.getCompanyStats();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
}


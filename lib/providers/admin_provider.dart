import 'package:flutter/foundation.dart';
import '../models/artist_model.dart';
import '../models/music_model.dart';
import '../models/company_model.dart';
import '../models/logsheet_model.dart';
import '../services/api_service.dart';

class AdminProvider with ChangeNotifier {
  List<MemberDetails> _pendingProfiles = [];
  List<ArtistWork> _pendingMusic = [];
  List<dynamic> _allUsers = [];
  List<Company> _allCompanies = [];
  List<LogSheet> _allLogSheets = [];
  List<ArtistWork> _allMusic = [];
  Map<String, dynamic>? _stats;
  bool _isLoading = false;
  String? _error;

  List<MemberDetails> get pendingProfiles => _pendingProfiles;
  List<ArtistWork> get pendingMusic => _pendingMusic;
  List<dynamic> get allUsers => _allUsers;
  List<Company> get allCompanies => _allCompanies;
  List<LogSheet> get allLogSheets => _allLogSheets;
  List<ArtistWork> get allMusic => _allMusic;
  Map<String, dynamic>? get stats => _stats;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadPendingProfiles() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getPendingProfiles();
      _pendingProfiles = (data as List).map((e) => MemberDetails.fromJson(e)).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadPendingMusic() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getPendingMusic();
      _pendingMusic = (data as List).map((e) => ArtistWork.fromJson(e)).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAllUsers() async {
    try {
      _isLoading = true;
      notifyListeners();
      _allUsers = await ApiService.getAllUsers();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAllCompanies() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getAllCompanies();
      _allCompanies = (data as List).map((e) => Company.fromJson(e)).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAllLogSheets() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getAllLogSheets();
      _allLogSheets = (data as List).map((e) => LogSheet.fromJson(e)).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAllMusic() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getAllMusic();
      _allMusic = (data as List).map((e) => ArtistWork.fromJson(e)).toList();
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
      _stats = await ApiService.getDashboardStats();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
}


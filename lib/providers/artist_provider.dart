import 'package:flutter/foundation.dart';
import '../models/artist_model.dart';
import '../models/music_model.dart';
import '../services/api_service.dart';

class ArtistProvider with ChangeNotifier {
  MemberDetails? _profile;
  List<ArtistWork> _music = [];
  Map<String, dynamic>? _stats;
  bool _isLoading = false;
  String? _error;

  MemberDetails? get profile => _profile;
  List<ArtistWork> get music => _music;
  Map<String, dynamic>? get stats => _stats;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadProfile() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getProfile();
      _profile = MemberDetails.fromJson(data);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMusic() async {
    try {
      _isLoading = true;
      notifyListeners();
      final data = await ApiService.getMyMusic();
      _music = (data as List).map((e) => ArtistWork.fromJson(e)).toList();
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
      _stats = await ApiService.getArtistStats();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
}


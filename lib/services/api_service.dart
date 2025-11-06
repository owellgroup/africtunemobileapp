import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/artist_model.dart';
import '../models/company_model.dart';
import '../models/music_model.dart';
import '../models/logsheet_model.dart';

class ApiService {
  static const String baseUrl = 'https://api.owellserver.ggff.net';
  static late Dio _dio;
  static SharedPreferences? _prefs;

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    // Request interceptor
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = _prefs?.getString('token');
        if (token != null && !options.path.contains('/api/auth/')) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (error, handler) {
        if (error.response?.statusCode == 401) {
          _prefs?.remove('token');
          _prefs?.remove('user');
        }
        return handler.next(error);
      },
    ));
  }

  // Auth API
  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _dio.post('/api/auth/login', data: {
      'email': email.trim().toLowerCase(),
      'password': password.trim(),
    });
    return response.data;
  }

  static Future<Map<String, dynamic>> registerArtist(String email, String password) async {
    final response = await _dio.post('/api/auth/register/artist', data: {
      'email': email.trim().toLowerCase(),
      'password': password.trim(),
    });
    return response.data;
  }

  static Future<Map<String, dynamic>> registerCompany(String email, String password) async {
    final response = await _dio.post('/api/auth/register/company', data: {
      'email': email.trim().toLowerCase(),
      'password': password.trim(),
    });
    return response.data;
  }

  static Future<Map<String, dynamic>> verifyEmail(String token) async {
    final response = await _dio.get('/api/auth/verify', queryParameters: {'token': token});
    return response.data;
  }

  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    final response = await _dio.post('/api/auth/forgot-password', data: {'email': email});
    return response.data;
  }

  static Future<Map<String, dynamic>> resetPassword(String token, String newPassword) async {
    final response = await _dio.post('/api/auth/reset-password', data: {
      'token': token,
      'newPassword': newPassword,
    });
    return response.data;
  }

  // Artist API
  static Future<Map<String, dynamic>> createProfile(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/artist/profile', data: data);
    return response.data;
  }

  static Future<Map<String, dynamic>> getProfile() async {
    final response = await _dio.get('/api/artist/profile');
    return response.data;
  }

  static Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> data) async {
    final response = await _dio.put('/api/artist/profile', data: data);
    return response.data;
  }

  static Future<Map<String, dynamic>> uploadPassportPhoto(FormData formData) async {
    final response = await _dio.post(
      '/api/artist/passport-photo',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.data;
  }

  static Future<Map<String, dynamic>> uploadProofOfPayment(FormData formData) async {
    final response = await _dio.post(
      '/api/artist/proof-of-payment',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.data;
  }

  static Future<Map<String, dynamic>> uploadBankConfirmationLetter(FormData formData) async {
    final response = await _dio.post(
      '/api/artist/bank-confirmation-letter',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.data;
  }

  static Future<Map<String, dynamic>> uploadIdDocument(FormData formData) async {
    final response = await _dio.post(
      '/api/artist/id-document',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.data;
  }

  static Future<Map<String, dynamic>> uploadMusic(FormData formData) async {
    final response = await _dio.post(
      '/api/artist/music/upload',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.data;
  }

  static Future<List<dynamic>> getMyMusic() async {
    final response = await _dio.get('/api/artist/music');
    return response.data;
  }

  static Future<Map<String, dynamic>> getDocuments() async {
    final response = await _dio.get('/api/artist/documentsandprofile');
    return response.data;
  }

  static Future<Map<String, dynamic>> getArtistStats() async {
    final response = await _dio.get('/api/artist/stats');
    return response.data;
  }

  // Company API
  static Future<Map<String, dynamic>> getCompanyProfile() async {
    final response = await _dio.get('/api/company/profile');
    return response.data;
  }

  static Future<Map<String, dynamic>> updateCompanyProfile(Map<String, dynamic> data) async {
    final response = await _dio.put('/api/company/profile', data: data);
    return response.data;
  }

  static Future<List<dynamic>> getApprovedMusic() async {
    final response = await _dio.get('/api/company/approved-music');
    return response.data;
  }

  static Future<Map<String, dynamic>> createLogSheet(String title, List<int> musicIds) async {
    final response = await _dio.post('/api/company/logsheet', data: {
      'title': title,
      'musicIds': musicIds,
    });
    return response.data;
  }

  static Future<List<dynamic>> getLogSheets() async {
    final response = await _dio.get('/api/company/logsheets');
    return response.data;
  }

  static Future<Map<String, dynamic>> getLogSheetById(int id) async {
    final response = await _dio.get('/api/company/logsheet/$id');
    return response.data;
  }

  static Future<Map<String, dynamic>> getCompanyStats() async {
    final response = await _dio.get('/api/company/stats');
    return response.data;
  }

  // Admin API
  static Future<List<dynamic>> getPendingProfiles() async {
    final response = await _dio.get('/api/admin/pending-profiles');
    return response.data;
  }

  static Future<Map<String, dynamic>> approveProfile(int memberId, String ipiNumber) async {
    final response = await _dio.post('/api/admin/profile/approve/$memberId', data: {
      'ipiNumber': ipiNumber,
    });
    return response.data;
  }

  static Future<Map<String, dynamic>> rejectProfile(int memberId, String notes) async {
    final response = await _dio.post('/api/admin/profile/reject/$memberId', data: {
      'notes': notes,
    });
    return response.data;
  }

  static Future<List<dynamic>> getPendingMusic() async {
    final response = await _dio.get('/api/admin/pending-music');
    return response.data;
  }

  static Future<Map<String, dynamic>> approveMusic(int musicId, String isrcCode) async {
    final response = await _dio.post('/api/admin/music/approve/$musicId', data: {
      'isrcCode': isrcCode,
    });
    return response.data;
  }

  static Future<Map<String, dynamic>> rejectMusic(int musicId, String notes) async {
    final response = await _dio.post('/api/admin/music/reject/$musicId', data: {
      'notes': notes,
    });
    return response.data;
  }

  static Future<List<dynamic>> getAllUsers() async {
    final response = await _dio.get('/api/admin/users');
    return response.data;
  }

  static Future<List<dynamic>> getAllCompanies() async {
    final response = await _dio.get('/api/admin/getllcompanies');
    return response.data;
  }

  static Future<Map<String, dynamic>> createCompany(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/admin/company/create', data: data);
    return response.data;
  }

  static Future<List<dynamic>> getAllLogSheets() async {
    final response = await _dio.get('/api/admin/getallsheets');
    return response.data;
  }

  static Future<List<dynamic>> getAllMusic() async {
    final response = await _dio.get('/api/admin/getllmusic');
    return response.data;
  }

  static Future<Map<String, dynamic>> getDashboardStats() async {
    final response = await _dio.get('/api/admin/stats');
    return response.data;
  }

  // Lookup APIs
  static Future<List<dynamic>> getTitles() async {
    final response = await _dio.get('/api/tittle/all');
    return response.data;
  }

  static Future<List<dynamic>> getBankNames() async {
    final response = await _dio.get('/api/bankname/all');
    return response.data;
  }

  static Future<List<dynamic>> getMaritalStatuses() async {
    final response = await _dio.get('/api/martial/all');
    return response.data;
  }

  static Future<List<dynamic>> getMemberCategories() async {
    final response = await _dio.get('/api/members/all');
    return response.data;
  }

  static Future<List<dynamic>> getGenders() async {
    final response = await _dio.get('/api/gender/all');
    return response.data;
  }

  static Future<List<dynamic>> getArtistUploadTypes() async {
    final response = await _dio.get('/api/uploadtype/all');
    return response.data;
  }

  static Future<List<dynamic>> getArtistWorkTypes() async {
    final response = await _dio.get('/api/worktype/all');
    return response.data;
  }
}


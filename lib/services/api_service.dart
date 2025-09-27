import 'dart:io';
import 'package:flutter/material.dart';
import 'package:free_n_fair/models/report_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService with ChangeNotifier {
  final String baseUrl = 'http://localhost:3000';
  String? token;

  Future<void> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    if (response.statusCode == 200) {
      token = jsonDecode(response.body)['token'];
      notifyListeners();
    } else {
      throw Exception('Login failed');
    }
  }

  Future<String> uploadDataset(File file) async {
    final request = http.MultipartRequest('POST', Uri.parse('$baseUrl/upload'));
    request.files.add(await http.MultipartFile.fromPath('dataset', file.path));
    final response = await request.send();
    if (response.statusCode == 200) {
      final respStr = await response.stream.bytesToString();
      return jsonDecode(respStr)['fileId'];
    }
    throw Exception('Upload failed');
  }

  Future<ReportModel> analyzeDataset(String fileId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/analyze'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'fileId': fileId}),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return ReportModel.fromJson(data['summary']);
    }
    throw Exception('Analysis failed');
  }

  Future<String> storeOnFilecoin(String fileId, String reportId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/store'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'fileId': fileId, 'reportId': reportId}),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['cid'];
    }
    throw Exception('Storage failed');
  }

  Future<Map<String, dynamic>> verifyByCID(String cid) async {
    final response = await http.get(Uri.parse('$baseUrl/verify/$cid'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Verification failed');
  }
}

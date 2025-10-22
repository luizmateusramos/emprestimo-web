import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService extends ChangeNotifier {
  User? _user;
  String? _token;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _token != null && _user != null;

  // Construtor - verifica se já tem token salvo
  AuthService() {
    _loadToken();
  }

  // Carregar token do SharedPreferences
  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
    
    if (_token != null) {
      // Buscar dados do usuário
      await _fetchUserData();
    }
    
    notifyListeners();
  }

  // Buscar dados do usuário
  Future<void> _fetchUserData() async {
    if (_token == null) return;

    final result = await ApiService.getMe(_token!);
    
    if (result['success']) {
      _user = User.fromJson(result['data']);
      notifyListeners();
    }
  }

  // Registrar
  Future<bool> register({
    required String name,
    required String username,
    required String email,
    required String cpf,
    required String phone,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await ApiService.register(
      name: name,
      username: username,
      email: email,
      cpf: cpf,
      phone: phone,
      password: password,
    );

    _isLoading = false;

    if (result['success']) {
      notifyListeners();
      return true;
    } else {
      _error = result['error'];
      notifyListeners();
      return false;
    }
  }

  // Login
  Future<bool> login({
    required String username,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await ApiService.login(
      username: username,
      password: password,
    );

    _isLoading = false;

    if (result['success']) {
      _token = result['data']['token'];
      _user = User.fromJson(result['data']['user']);
      
      // Salvar token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);
      
      notifyListeners();
      return true;
    } else {
      _error = result['error'];
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    _token = null;
    _user = null;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    
    notifyListeners();
  }

  // Limpar erro
  void clearError() {
    _error = null;
    notifyListeners();
  }
}


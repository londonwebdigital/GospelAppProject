import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JournalEntry {
  final String id;
  final DateTime createdAt;
  final String mood;
  final String text;

  JournalEntry({
    required this.id,
    required this.createdAt,
    required this.mood,
    required this.text,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'createdAt': createdAt.toIso8601String(),
        'mood': mood,
        'text': text,
      };

  static JournalEntry fromJson(Map<String, dynamic> json) => JournalEntry(
        id: json['id'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
        mood: json['mood'] as String,
        text: json['text'] as String,
      );
}

class AppState extends ChangeNotifier {
  bool _isLoaded = false;
  bool _hasOnboarded = false;
  int _revealLevel = 0;
  String _needs = 'Peace';
  String _pace = 'Gentle';
  bool _notificationsEnabled = false;
  List<String> _topics = [];
  List<JournalEntry> _entries = [];

  bool get isLoaded => _isLoaded;
  bool get hasOnboarded => _hasOnboarded;
  int get revealLevel => _revealLevel;
  String get needs => _needs;
  String get pace => _pace;
  bool get notificationsEnabled => _notificationsEnabled;
  List<String> get topics => _topics;
  List<JournalEntry> get entries => _entries;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _hasOnboarded = prefs.getBool('hasOnboarded') ?? false;
    _revealLevel = prefs.getInt('revealLevel') ?? 0;
    _needs = prefs.getString('needs') ?? 'Peace';
    _pace = prefs.getString('pace') ?? 'Gentle';
    _notificationsEnabled = prefs.getBool('notificationsEnabled') ?? false;
    _topics = prefs.getStringList('topics') ?? [];
    final entriesJson = prefs.getString('journalEntries');
    if (entriesJson != null) {
      final decoded = jsonDecode(entriesJson) as List<dynamic>;
      _entries = decoded
          .map((entry) => JournalEntry.fromJson(entry as Map<String, dynamic>))
          .toList()
          .reversed
          .toList();
    }
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> setOnboarded() async {
    _hasOnboarded = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasOnboarded', true);
    notifyListeners();
  }

  Future<void> updateRevealLevel(int level) async {
    _revealLevel = level;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('revealLevel', level);
    notifyListeners();
  }

  Future<void> updateNeeds(String needs) async {
    _needs = needs;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('needs', needs);
    notifyListeners();
  }

  Future<void> updatePace(String pace) async {
    _pace = pace;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('pace', pace);
    notifyListeners();
  }

  Future<void> updateTopics(List<String> topics) async {
    _topics = topics;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('topics', topics);
    notifyListeners();
  }

  Future<void> updateNotifications(bool enabled) async {
    _notificationsEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notificationsEnabled', enabled);
    notifyListeners();
  }

  Future<void> addEntry(JournalEntry entry) async {
    _entries = [entry, ..._entries];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'journalEntries',
      jsonEncode(_entries.reversed.map((entry) => entry.toJson()).toList()),
    );
    notifyListeners();
  }
}

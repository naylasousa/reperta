import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/essay_entry.dart';

class DraftService {

  static const String draftKey = "essay_draft";
  static const String draftTitleKey = "essay_draft_title";
  static const String historyKey = "essay_history";

  // ─── Rascunho atual (auto-save enquanto o usuário digita) ─────────

  Future<void> saveDraft(String text, {String titulo = ''}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(draftKey, text);
    await prefs.setString(draftTitleKey, titulo);
  }

  Future<String> loadDraft() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(draftKey) ?? "";
  }

  Future<String> loadDraftTitle() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(draftTitleKey) ?? "";
  }

  Future<void> deleteDraft() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(draftKey);
    await prefs.remove(draftTitleKey);
  }

  // ─── Histórico de redações salvas ──────────────────────────────────

  Future<List<EssayEntry>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(historyKey) ?? [];

    final entries = raw
        .map((e) {
          try {
            return EssayEntry.fromJson(jsonDecode(e) as Map<String, dynamic>);
          } catch (_) {
            return null;
          }
        })
        .whereType<EssayEntry>()
        .toList();

    entries.sort((a, b) => b.data.compareTo(a.data));
    return entries;
  }

  Future<EssayEntry> addToHistory({
    required String titulo,
    required String texto,
    required int palavras,
    int? nota,
  }) async {
    final entry = EssayEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      titulo: titulo.trim().isEmpty ? 'Redação sem título' : titulo.trim(),
      texto: texto,
      palavras: palavras,
      nota: nota,
      data: DateTime.now(),
    );

    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(historyKey) ?? [];
    raw.add(jsonEncode(entry.toJson()));
    await prefs.setStringList(historyKey, raw);

    return entry;
  }

  Future<void> removeFromHistory(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(historyKey) ?? [];

    final restante = raw.where((e) {
      try {
        final map = jsonDecode(e) as Map<String, dynamic>;
        return map['id'] != id;
      } catch (_) {
        return true;
      }
    }).toList();

    await prefs.setStringList(historyKey, restante);
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(historyKey);
  }
}
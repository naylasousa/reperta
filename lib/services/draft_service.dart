import 'package:shared_preferences/shared_preferences.dart';

class DraftService {

  static const String draftKey = "essay_draft";

  Future<void> saveDraft(String text) async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(draftKey, text);

  }

  Future<String> loadDraft() async {

    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(draftKey) ?? "";

  }

  Future<void> deleteDraft() async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(draftKey);

  }

}
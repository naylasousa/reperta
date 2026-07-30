/// Representa uma redação salva no histórico do usuário.
class EssayEntry {
  final String id;
  final String titulo;
  final String texto;
  final int palavras;
  final int? nota; // 0-1000, opcional (o usuário pode não ter uma nota ainda)
  final DateTime data;

  EssayEntry({
    required this.id,
    required this.titulo,
    required this.texto,
    required this.palavras,
    required this.data,
    this.nota,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'titulo': titulo,
        'texto': texto,
        'palavras': palavras,
        'nota': nota,
        'data': data.toIso8601String(),
      };

  factory EssayEntry.fromJson(Map<String, dynamic> json) => EssayEntry(
        id: json['id'] as String,
        titulo: (json['titulo'] as String?)?.trim().isNotEmpty == true
            ? json['titulo'] as String
            : 'Redação sem título',
        texto: json['texto'] as String? ?? '',
        palavras: json['palavras'] as int? ?? 0,
        nota: json['nota'] as int?,
        data: DateTime.tryParse(json['data'] as String? ?? '') ?? DateTime.now(),
      );
}
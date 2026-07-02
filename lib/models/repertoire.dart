class Repertorio {
  final String id;
  final String titulo;
  final String autor;
  final String categoria;
  final String citacao;
  final String contexto;
  final String comoUsar;
  final bool destaque;
  bool isFavorito;

  Repertorio({
    required this.id,
    required this.titulo,
    required this.autor,
    required this.categoria,
    required this.citacao,
    required this.contexto,
    required this.comoUsar,
    this.destaque = false,
    this.isFavorito = false,
  });
}

/// Periodo scelto nelle Statistiche, con entrambi gli estremi inclusi.
/// Unica sorgente per il filtro a schermo, il nome del CSV e la richiesta
/// del PDF, così i tre non possono divergere.
class StatsPeriod {
  /// 'Giorno', 'Mese', 'Anno' o 'Periodo': è anche il `period_type` atteso
  /// dalla edge function generate-stat-pdf.
  final String type;
  final DateTime from;
  final DateTime to;

  StatsPeriod.day(DateTime day) : type = 'Giorno', from = _dateOnly(day), to = _dateOnly(day);

  StatsPeriod.month(int year, int month)
    : type = 'Mese',
      from = DateTime(year, month),
      to = DateTime(year, month + 1, 0);

  StatsPeriod.year(int year) : type = 'Anno', from = DateTime(year), to = DateTime(year, 12, 31);

  StatsPeriod.range(DateTime from, DateTime to)
    : type = 'Periodo',
      from = _dateOnly(from),
      to = _dateOnly(to);

  bool contains(DateTime date) {
    final day = _dateOnly(date);
    return !day.isBefore(from) && !day.isAfter(to);
  }

  /// Parte del nome file che identifica il periodo.
  String get fileLabel => switch (type) {
    'Giorno' => _iso(from),
    'Mese' => _iso(from).substring(0, 7),
    'Anno' => _iso(from).substring(0, 4),
    _ => '${_iso(from)}_${_iso(to)}',
  };

  /// Parametri del periodo per la edge function. Per 'Periodo' non si invia
  /// `year`: una versione della funzione che non conosce ancora le date
  /// risponde con un errore invece di un PDF con tutte le attività.
  Map<String, Object> toPdfRequest() => type == 'Periodo'
      ? {'period_type': type, 'date_from': _iso(from), 'date_to': _iso(to)}
      : {'period_type': type, 'year': from.year, 'month': from.month, 'day': from.day};

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  static String _iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}


class Teilnehmer {
  final String vorname;
  final String nachname;
  final String email;

  String kursname;
  bool istAktiv;

  DateTime? geburtsdatum;

  double? abschlussnote;

  String? linkedinProfil;

  Teilnehmer({
    required this.vorname,
    required this.nachname,
    required this.email,
    this.kursname = 'Unbekannter Kurs',
    this.istAktiv = true,
    this.geburtsdatum,
    this.abschlussnote,
    this.linkedinProfil,
  });

  String get vollstaendigerName => '$vorname $nachname';

  bool get hatAbgeschlossen => abschlussnote != null;

  @override
  String toString() {
    final geburt = geburtsdatum != null
        ? '${geburtsdatum!.day}.${geburtsdatum!.month}.${geburtsdatum!.year}'
        : 'nicht angegeben';

    final note = abschlussnote != null
        ? abschlussnote!.toStringAsFixed(1)
        : 'noch kein Abschluss';

    final linkedin = linkedinProfil ?? 'kein Profil hinterlegt';

    return '''
 Teilnehmer:in 
 Name:          $vollstaendigerName
 E-Mail:        $email
 Kurs:          $kursname
 Aktiv:         ${istAktiv ? 'Ja' : 'Nein'}
 Geburtsdatum:  $geburt
 Abschlussnote: $note
 LinkedIn:      $linkedin''';
  }
}
///erstellt eine Klasse mit Teilnehmer Daten
///[vorname], [nachname], [email] sind immutable
class Teilnehmer {
  final String vorname;
  final String nachname;
  final String email;

  String kursname;
  ///gibt an ob der Teilnehmer aktuell aktiv ist
  bool istAktiv;
  ///geburtsdatum kann null sein
  DateTime? geburtsdatum;
  ///abschlussnote kann null sein
  double? abschlussnote;
  ///linkedinProfil kann null sein
  String? linkedinProfil;

  ///erstellt einen neuen Teilnehmer [vorname], [nachname], [email] sind Pflichtfelder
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

  ///gibt den vollständigen Namen des Teilnehmers zurück
  String get vollstaendigerName => '$vorname $nachname';

  ///gibt true zurück wenn [abschlussnote] nicht null ist 
  bool get hatAbgeschlossen => abschlussnote != null;

  
  /// gibt eine formatierte Darstellung des Teilnehmers zurück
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
import 'teilnehmer.dart';

///Einstiegspunkt der Anwendung
void main() {
  /// Teilnehmer mit allen Feldern
  final lena = Teilnehmer(
    vorname: 'Lena',
    nachname: 'Müller',
    email: 'lena.mueller@example.com',
    kursname: 'Flutter & Dart Grundlagen',
    geburtsdatum: DateTime(1998, 4, 12),
    abschlussnote: 1.7,
    linkedinProfil: 'linkedin.com/in/lena-mueller',
  );

  /// Teilnehmer mit nur Pflichtfeldern
  final marco = Teilnehmer(
    vorname: 'Marco',
    nachname: 'Schmidt',
    email: 'marco.schmidt@example.com',
    kursname: 'Flutter & Dart Grundlagen',
  );

  /// Teilnehmer der nicht mehr aktiv ist
  final max = Teilnehmer(
    vorname: 'Max',
    nachname: 'Mustermann',
    email: 'max.mustermann@example.com',
    kursname: 'OOP mit Dart',
    istAktiv: false,
    geburtsdatum: DateTime(2000, 11, 3),
    abschlussnote: 2.3,
  );

  ///gibt die Teilnehmer-Übersciht in der console aus
  print('\n=== Teilnehmer-Übersicht ===\n');

  for (final t in [lena, marco, max]) {
    print(t);

    if (!t.hatAbgeschlossen) {
      print('${t.vorname} hat den Kurs noch nicht abgeschlossen.\n');
    } else {
      print('${t.vorname} hat mit Note ${t.abschlussnote!.toStringAsFixed(1)} abgeschlossen.\n');
    }
  }
}
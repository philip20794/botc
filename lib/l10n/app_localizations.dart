import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en')
  ];

  /// No description provided for @appName.
  ///
  /// In de, this message translates to:
  /// **'Bier Bande'**
  String get appName;

  /// No description provided for @impressum.
  ///
  /// In de, this message translates to:
  /// **'Impressum'**
  String get impressum;

  /// No description provided for @privacyPolicy.
  ///
  /// In de, this message translates to:
  /// **'Datenschutz'**
  String get privacyPolicy;

  /// No description provided for @settings.
  ///
  /// In de, this message translates to:
  /// **'Einstellungen'**
  String get settings;

  /// No description provided for @account.
  ///
  /// In de, this message translates to:
  /// **'Konto'**
  String get account;

  /// No description provided for @accountSignIn.
  ///
  /// In de, this message translates to:
  /// **'Anmelden'**
  String get accountSignIn;

  /// No description provided for @accountRegister.
  ///
  /// In de, this message translates to:
  /// **'Konto erstellen'**
  String get accountRegister;

  /// No description provided for @accountSignOut.
  ///
  /// In de, this message translates to:
  /// **'Abmelden'**
  String get accountSignOut;

  /// No description provided for @accountSignedIn.
  ///
  /// In de, this message translates to:
  /// **'Angemeldet'**
  String get accountSignedIn;

  /// No description provided for @accountEmail.
  ///
  /// In de, this message translates to:
  /// **'E-Mail-Adresse'**
  String get accountEmail;

  /// No description provided for @accountPassword.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get accountPassword;

  /// No description provided for @accountPasswordRequired.
  ///
  /// In de, this message translates to:
  /// **'Gib dein Passwort ein.'**
  String get accountPasswordRequired;

  /// No description provided for @accountWeakPassword.
  ///
  /// In de, this message translates to:
  /// **'Das Passwort braucht mindestens 6 Zeichen.'**
  String get accountWeakPassword;

  /// No description provided for @accountInvalidEmail.
  ///
  /// In de, this message translates to:
  /// **'Gib eine gültige E-Mail-Adresse ein.'**
  String get accountInvalidEmail;

  /// No description provided for @accountEmailInUse.
  ///
  /// In de, this message translates to:
  /// **'Für diese E-Mail-Adresse gibt es bereits ein Konto.'**
  String get accountEmailInUse;

  /// No description provided for @accountInvalidCredentials.
  ///
  /// In de, this message translates to:
  /// **'Prüfe deine E-Mail-Adresse und dein Passwort.'**
  String get accountInvalidCredentials;

  /// No description provided for @accountNetworkError.
  ///
  /// In de, this message translates to:
  /// **'Keine Verbindung möglich. Versuche es erneut.'**
  String get accountNetworkError;

  /// No description provided for @accountActionFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Kontoaktion ist fehlgeschlagen. Versuche es erneut.'**
  String get accountActionFailed;

  /// No description provided for @accountProfileFailed.
  ///
  /// In de, this message translates to:
  /// **'Das Kontoprofil konnte nicht geladen oder erstellt werden.'**
  String get accountProfileFailed;

  /// No description provided for @accountRetry.
  ///
  /// In de, this message translates to:
  /// **'Erneut versuchen'**
  String get accountRetry;

  /// No description provided for @accountAdmin.
  ///
  /// In de, this message translates to:
  /// **'Administrator'**
  String get accountAdmin;

  /// No description provided for @scriptMakePublic.
  ///
  /// In de, this message translates to:
  /// **'Für alle verfügbar machen'**
  String get scriptMakePublic;

  /// No description provided for @scriptSaveFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Änderung konnte nicht gespeichert werden. Prüfe deine Verbindung und versuche es erneut.'**
  String get scriptSaveFailed;

  /// No description provided for @scriptDeleteRequiresPublisher.
  ///
  /// In de, this message translates to:
  /// **'Melde dich zum Löschen mit dem Admin-Konto an, das dieses Skript freigegeben hat.'**
  String get scriptDeleteRequiresPublisher;

  /// No description provided for @statistics.
  ///
  /// In de, this message translates to:
  /// **'Statistik'**
  String get statistics;

  /// No description provided for @statsOverview.
  ///
  /// In de, this message translates to:
  /// **'Übersicht'**
  String get statsOverview;

  /// No description provided for @statsRoles.
  ///
  /// In de, this message translates to:
  /// **'Charaktere'**
  String get statsRoles;

  /// No description provided for @statsScripts.
  ///
  /// In de, this message translates to:
  /// **'Skripte'**
  String get statsScripts;

  /// No description provided for @statsHistory.
  ///
  /// In de, this message translates to:
  /// **'Spielverlauf'**
  String get statsHistory;

  /// No description provided for @statsGlobal.
  ///
  /// In de, this message translates to:
  /// **'Globale Statistik'**
  String get statsGlobal;

  /// No description provided for @statsGames.
  ///
  /// In de, this message translates to:
  /// **'Spiele'**
  String get statsGames;

  /// No description provided for @statsAvgDuration.
  ///
  /// In de, this message translates to:
  /// **'Ø Spieldauer'**
  String get statsAvgDuration;

  /// No description provided for @statsAvgPlayers.
  ///
  /// In de, this message translates to:
  /// **'Ø Spieler'**
  String get statsAvgPlayers;

  /// No description provided for @statsVictories.
  ///
  /// In de, this message translates to:
  /// **'Siege nach Team'**
  String get statsVictories;

  /// No description provided for @statsGoodWins.
  ///
  /// In de, this message translates to:
  /// **'Siege Gut'**
  String get statsGoodWins;

  /// No description provided for @statsEvilWins.
  ///
  /// In de, this message translates to:
  /// **'Siege Böse'**
  String get statsEvilWins;

  /// No description provided for @statsAvgDays.
  ///
  /// In de, this message translates to:
  /// **'Ø Tage pro Spiel'**
  String get statsAvgDays;

  /// No description provided for @statsAvgNights.
  ///
  /// In de, this message translates to:
  /// **'Ø Nächte pro Spiel'**
  String get statsAvgNights;

  /// No description provided for @statsDayDuration.
  ///
  /// In de, this message translates to:
  /// **'Ø Dauer eines Tages'**
  String get statsDayDuration;

  /// No description provided for @statsNightDuration.
  ///
  /// In de, this message translates to:
  /// **'Ø Dauer einer Nacht'**
  String get statsNightDuration;

  /// No description provided for @statsDeaths.
  ///
  /// In de, this message translates to:
  /// **'Erfasste Todesfälle'**
  String get statsDeaths;

  /// No description provided for @statsRevivals.
  ///
  /// In de, this message translates to:
  /// **'Erfasste Wiederbelebungen'**
  String get statsRevivals;

  /// No description provided for @statsCompareRoles.
  ///
  /// In de, this message translates to:
  /// **'Charakter-Rangliste'**
  String get statsCompareRoles;

  /// No description provided for @statsCompareScripts.
  ///
  /// In de, this message translates to:
  /// **'Skriptvergleich'**
  String get statsCompareScripts;

  /// No description provided for @statsAppearances.
  ///
  /// In de, this message translates to:
  /// **'Einsätze'**
  String get statsAppearances;

  /// No description provided for @statsWinRate.
  ///
  /// In de, this message translates to:
  /// **'Gewinnquote'**
  String get statsWinRate;

  /// No description provided for @statsWins.
  ///
  /// In de, this message translates to:
  /// **'Siege'**
  String get statsWins;

  /// No description provided for @statsLosses.
  ///
  /// In de, this message translates to:
  /// **'Niederlagen'**
  String get statsLosses;

  /// No description provided for @statsRoleChanges.
  ///
  /// In de, this message translates to:
  /// **'Rollenwechsel'**
  String get statsRoleChanges;

  /// No description provided for @statsSortWinRate.
  ///
  /// In de, this message translates to:
  /// **'Gewinnquote'**
  String get statsSortWinRate;

  /// No description provided for @statsSortAppearances.
  ///
  /// In de, this message translates to:
  /// **'Einsätze'**
  String get statsSortAppearances;

  /// No description provided for @statsSortWins.
  ///
  /// In de, this message translates to:
  /// **'Siege'**
  String get statsSortWins;

  /// No description provided for @statsSortName.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get statsSortName;

  /// No description provided for @statsSortBy.
  ///
  /// In de, this message translates to:
  /// **'Sortieren nach'**
  String get statsSortBy;

  /// No description provided for @statsFindRole.
  ///
  /// In de, this message translates to:
  /// **'Charakter suchen'**
  String get statsFindRole;

  /// No description provided for @statsNoResults.
  ///
  /// In de, this message translates to:
  /// **'Keine passenden Charaktere gefunden.'**
  String get statsNoResults;

  /// No description provided for @statsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Statistikdaten vorhanden. Die Auswertung läuft nach dem ersten Upload automatisch.'**
  String get statsEmpty;

  /// No description provided for @statsEmptyRoles.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Charakterstatistiken vorhanden.'**
  String get statsEmptyRoles;

  /// No description provided for @statsEmptyScripts.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Skriptstatistiken vorhanden.'**
  String get statsEmptyScripts;

  /// No description provided for @statsError.
  ///
  /// In de, this message translates to:
  /// **'Statistiken konnten nicht geladen werden. Bitte Verbindung prüfen.'**
  String get statsError;

  /// No description provided for @statsRetry.
  ///
  /// In de, this message translates to:
  /// **'Erneut versuchen'**
  String get statsRetry;

  /// No description provided for @statsRefresh.
  ///
  /// In de, this message translates to:
  /// **'Aktualisieren'**
  String get statsRefresh;

  /// No description provided for @statsDemoNotice.
  ///
  /// In de, this message translates to:
  /// **'Enthält simulierte Testspiele. Die Ergebnisse sind noch nicht repräsentativ.'**
  String get statsDemoNotice;

  /// No description provided for @statsDemoGames.
  ///
  /// In de, this message translates to:
  /// **'Testspiele'**
  String get statsDemoGames;

  /// No description provided for @statsAbout.
  ///
  /// In de, this message translates to:
  /// **'Alle Werte stammen aus anonymisierten, abgeschlossenen Partien. Sie werden ungefähr alle 15 Minuten aktualisiert.'**
  String get statsAbout;

  /// No description provided for @statsMinutes.
  ///
  /// In de, this message translates to:
  /// **'Min.'**
  String get statsMinutes;

  /// No description provided for @statsAverage.
  ///
  /// In de, this message translates to:
  /// **'Durchschnitt'**
  String get statsAverage;

  /// No description provided for @statsDetails.
  ///
  /// In de, this message translates to:
  /// **'Details'**
  String get statsDetails;

  /// No description provided for @statsCustom.
  ///
  /// In de, this message translates to:
  /// **'Eigenes Skript'**
  String get statsCustom;

  /// No description provided for @statsStandard.
  ///
  /// In de, this message translates to:
  /// **'Standardskript'**
  String get statsStandard;

  /// No description provided for @statsTop50.
  ///
  /// In de, this message translates to:
  /// **'Es werden höchstens 50 Skripte nach Spielanzahl geladen.'**
  String get statsTop50;

  /// No description provided for @statsRoleNote.
  ///
  /// In de, this message translates to:
  /// **'Rollen werden nach tatsächlicher Startrolle gezählt; für Siege zählt das Team am Spielende.'**
  String get statsRoleNote;

  /// No description provided for @statsSmallSample.
  ///
  /// In de, this message translates to:
  /// **'Wenig Daten – Gewinnquoten sind noch nicht aussagekräftig.'**
  String get statsSmallSample;

  /// No description provided for @statsChronicleNote.
  ///
  /// In de, this message translates to:
  /// **'Todesfälle und Wiederbelebungen zählen nur Ereignisse, die in der Spielchronik erfasst wurden.'**
  String get statsChronicleNote;

  /// No description provided for @statsNoDateFilter.
  ///
  /// In de, this message translates to:
  /// **'Gesamter Zeitraum'**
  String get statsNoDateFilter;

  /// No description provided for @statsAppearanceDemo.
  ///
  /// In de, this message translates to:
  /// **'Davon Testeinsätze'**
  String get statsAppearanceDemo;

  /// No description provided for @statsScriptRoleCount.
  ///
  /// In de, this message translates to:
  /// **'Rollen im Skript'**
  String get statsScriptRoleCount;

  /// No description provided for @statsPlayedIn.
  ///
  /// In de, this message translates to:
  /// **'Gespielt in'**
  String get statsPlayedIn;

  /// No description provided for @statsDetailsTitle.
  ///
  /// In de, this message translates to:
  /// **'Statistikdetails'**
  String get statsDetailsTitle;

  /// No description provided for @statisticsPlaceholder.
  ///
  /// In de, this message translates to:
  /// **'Hier werden künftig die Spielstatistiken angezeigt.'**
  String get statisticsPlaceholder;

  /// No description provided for @email.
  ///
  /// In de, this message translates to:
  /// **'E-Mail'**
  String get email;

  /// No description provided for @de.
  ///
  /// In de, this message translates to:
  /// **'Deutsch'**
  String get de;

  /// No description provided for @en.
  ///
  /// In de, this message translates to:
  /// **'English'**
  String get en;

  /// No description provided for @language.
  ///
  /// In de, this message translates to:
  /// **'Sprache'**
  String get language;

  /// No description provided for @selectLanguage.
  ///
  /// In de, this message translates to:
  /// **'Sprache auswählen'**
  String get selectLanguage;

  /// No description provided for @kontakt.
  ///
  /// In de, this message translates to:
  /// **'Kontakt'**
  String get kontakt;

  /// No description provided for @deutschland.
  ///
  /// In de, this message translates to:
  /// **'Deutschland'**
  String get deutschland;

  /// No description provided for @this_chracter_selected_you.
  ///
  /// In de, this message translates to:
  /// **'This character \nselected you'**
  String get this_chracter_selected_you;

  /// No description provided for @you_are.
  ///
  /// In de, this message translates to:
  /// **'You \nare'**
  String get you_are;

  /// No description provided for @this_player_is.
  ///
  /// In de, this message translates to:
  /// **'This player is'**
  String get this_player_is;

  /// No description provided for @this_is_the_demon.
  ///
  /// In de, this message translates to:
  /// **'This is the demon'**
  String get this_is_the_demon;

  /// No description provided for @these_are_your_minions.
  ///
  /// In de, this message translates to:
  /// **'These are \nyour minions'**
  String get these_are_your_minions;

  /// No description provided for @these_chracters_are_not_in_play.
  ///
  /// In de, this message translates to:
  /// **'These Characters \nare not in play'**
  String get these_chracters_are_not_in_play;

  /// No description provided for @these_are_all_outsiders.
  ///
  /// In de, this message translates to:
  /// **'These are all \noutsiders in play'**
  String get these_are_all_outsiders;

  /// No description provided for @did_you_vote_today.
  ///
  /// In de, this message translates to:
  /// **'Did you \nvote today?'**
  String get did_you_vote_today;

  /// No description provided for @did_you_nominate_today.
  ///
  /// In de, this message translates to:
  /// **'Did you \nnominate today?'**
  String get did_you_nominate_today;

  /// No description provided for @choose_a_character.
  ///
  /// In de, this message translates to:
  /// **'Choose a \ncharacter'**
  String get choose_a_character;

  /// No description provided for @empty_string.
  ///
  /// In de, this message translates to:
  /// **'-'**
  String get empty_string;

  /// No description provided for @cancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get cancel;

  /// No description provided for @chooseTokenFor.
  ///
  /// In de, this message translates to:
  /// **'Wähle einen Token für'**
  String get chooseTokenFor;

  /// No description provided for @chooseNewCharacterFor.
  ///
  /// In de, this message translates to:
  /// **'Wähle einen neuen Charakter für'**
  String get chooseNewCharacterFor;

  /// No description provided for @chooseACharacter.
  ///
  /// In de, this message translates to:
  /// **'Wähle einen Charakter'**
  String get chooseACharacter;

  /// No description provided for @assign.
  ///
  /// In de, this message translates to:
  /// **'Zuweisen'**
  String get assign;

  /// No description provided for @wantToContinue.
  ///
  /// In de, this message translates to:
  /// **'Fortfahren?'**
  String get wantToContinue;

  /// No description provided for @reallyContinue.
  ///
  /// In de, this message translates to:
  /// **'Möchtest du wirklich fortfahren?'**
  String get reallyContinue;

  /// No description provided for @demonBluffsMissing.
  ///
  /// In de, this message translates to:
  /// **'Nur {selected} von {required} erforderlichen Dämonen-Bluffs wurden ausgewählt.'**
  String demonBluffsMissing(int selected, int required);

  /// No description provided for @notEnoughBluffs.
  ///
  /// In de, this message translates to:
  /// **'Dieses Skript enthält nicht genug nicht ausgewählte gute Charaktere für drei Dämonen-Bluffs.'**
  String get notEnoughBluffs;

  /// No description provided for @demonBluffs.
  ///
  /// In de, this message translates to:
  /// **'Bluffs'**
  String get demonBluffs;

  /// No description provided for @noDemonBluffs.
  ///
  /// In de, this message translates to:
  /// **'Vor dem Start dieser Partie wurden keine Dämonen-Bluffs ausgewählt.'**
  String get noDemonBluffs;

  /// No description provided for @demonBluffsNotUsed.
  ///
  /// In de, this message translates to:
  /// **'Dämonen-Bluffs werden nur bei sieben oder mehr regulären Spielern verwendet.'**
  String get demonBluffsNotUsed;

  /// No description provided for @yesContinue.
  ///
  /// In de, this message translates to:
  /// **'Ja, fortfahren'**
  String get yesContinue;

  /// No description provided for @description.
  ///
  /// In de, this message translates to:
  /// **'Beschreibung'**
  String get description;

  /// No description provided for @howToRun.
  ///
  /// In de, this message translates to:
  /// **'Anleitung (für den Erzähler)'**
  String get howToRun;

  /// No description provided for @tipsAndTricks.
  ///
  /// In de, this message translates to:
  /// **'Tipps und Tricks'**
  String get tipsAndTricks;

  /// No description provided for @bluffs.
  ///
  /// In de, this message translates to:
  /// **'So tun als ob du {character} wärst'**
  String bluffs(Object character);

  /// No description provided for @fightingAgainst.
  ///
  /// In de, this message translates to:
  /// **'Strategie gegen {character}'**
  String fightingAgainst(Object character);

  /// No description provided for @toBeMadAbout.
  ///
  /// In de, this message translates to:
  /// **'tu so als ob du der untere Charakter wärst'**
  String get toBeMadAbout;

  /// No description provided for @clickHere.
  ///
  /// In de, this message translates to:
  /// **'Hier klicken'**
  String get clickHere;

  /// No description provided for @addCharacter.
  ///
  /// In de, this message translates to:
  /// **'Charakter hinzufügen'**
  String get addCharacter;

  /// No description provided for @playerName.
  ///
  /// In de, this message translates to:
  /// **'Spielername'**
  String get playerName;

  /// No description provided for @playerAlreadyExists.
  ///
  /// In de, this message translates to:
  /// **'Spieler existiert bereits'**
  String get playerAlreadyExists;

  /// No description provided for @playerWithNameAlreadyExists.
  ///
  /// In de, this message translates to:
  /// **'Der Spieler mit dem Namen {playerName} existiert bereits'**
  String playerWithNameAlreadyExists(Object playerName);

  /// No description provided for @addPlayerAsCharacter.
  ///
  /// In de, this message translates to:
  /// **'Füge {playerName} als {character} hinzu'**
  String addPlayerAsCharacter(Object character, Object playerName);

  /// No description provided for @addPlayerName.
  ///
  /// In de, this message translates to:
  /// **'{playerName} hinzufügen'**
  String addPlayerName(Object playerName);

  /// No description provided for @notInTheFirstNight.
  ///
  /// In de, this message translates to:
  /// **'*Nicht in der ersten Nacht'**
  String get notInTheFirstNight;

  /// No description provided for @allCharactersOf.
  ///
  /// In de, this message translates to:
  /// **'Alle Charaktere von'**
  String get allCharactersOf;

  /// No description provided for @layoutSettings.
  ///
  /// In de, this message translates to:
  /// **'Layout-Einstellungen'**
  String get layoutSettings;

  /// No description provided for @resetLayoutDefaults.
  ///
  /// In de, this message translates to:
  /// **'Auf Standardwerte zurücksetzen'**
  String get resetLayoutDefaults;

  /// No description provided for @rules.
  ///
  /// In de, this message translates to:
  /// **'Regeln'**
  String get rules;

  /// No description provided for @characterSelection.
  ///
  /// In de, this message translates to:
  /// **'Charakterauswahl'**
  String get characterSelection;

  /// No description provided for @showCharactersToPlayers.
  ///
  /// In de, this message translates to:
  /// **'Zeige die Charaktere'**
  String get showCharactersToPlayers;

  /// No description provided for @allCharacters.
  ///
  /// In de, this message translates to:
  /// **'Alle Charaktere'**
  String get allCharacters;

  /// No description provided for @players.
  ///
  /// In de, this message translates to:
  /// **'Spieler'**
  String get players;

  /// No description provided for @playground.
  ///
  /// In de, this message translates to:
  /// **'Spielbereich'**
  String get playground;

  /// No description provided for @noPlayerYet.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Spieler'**
  String get noPlayerYet;

  /// No description provided for @characterSettings.
  ///
  /// In de, this message translates to:
  /// **'Charakter-Einstellungen'**
  String get characterSettings;

  /// No description provided for @characterSize.
  ///
  /// In de, this message translates to:
  /// **'Charaktergröße'**
  String get characterSize;

  /// No description provided for @numberPerRow.
  ///
  /// In de, this message translates to:
  /// **'Anzahl pro Reihe'**
  String get numberPerRow;

  /// No description provided for @distanceX.
  ///
  /// In de, this message translates to:
  /// **'Abstand X'**
  String get distanceX;

  /// No description provided for @distanceY.
  ///
  /// In de, this message translates to:
  /// **'Abstand Y'**
  String get distanceY;

  /// No description provided for @numberOfCharacters.
  ///
  /// In de, this message translates to:
  /// **'Anzahl der Charaktere'**
  String get numberOfCharacters;

  /// No description provided for @tokenSettings.
  ///
  /// In de, this message translates to:
  /// **'Token-Einstellungen'**
  String get tokenSettings;

  /// No description provided for @tokenSize.
  ///
  /// In de, this message translates to:
  /// **'Token-Größe'**
  String get tokenSize;

  /// No description provided for @reminderTokenSettings.
  ///
  /// In de, this message translates to:
  /// **'Reminder-Token-Einstellungen'**
  String get reminderTokenSettings;

  /// No description provided for @selectedReminderSize.
  ///
  /// In de, this message translates to:
  /// **'Größe ausgewählter Reminder'**
  String get selectedReminderSize;

  /// No description provided for @unselectedReminderSize.
  ///
  /// In de, this message translates to:
  /// **'Größe nicht ausgewählter Reminder'**
  String get unselectedReminderSize;

  /// No description provided for @tokenOffsetX.
  ///
  /// In de, this message translates to:
  /// **'Token-Versatz X'**
  String get tokenOffsetX;

  /// No description provided for @tokenOffsetY.
  ///
  /// In de, this message translates to:
  /// **'Token-Versatz Y'**
  String get tokenOffsetY;

  /// No description provided for @containerSettings.
  ///
  /// In de, this message translates to:
  /// **'Container-Einstellungen'**
  String get containerSettings;

  /// No description provided for @containerOffsetX.
  ///
  /// In de, this message translates to:
  /// **'Container-Versatz X'**
  String get containerOffsetX;

  /// No description provided for @containerOffsetY.
  ///
  /// In de, this message translates to:
  /// **'Container-Versatz Y'**
  String get containerOffsetY;

  /// No description provided for @reallyWantToGoBack.
  ///
  /// In de, this message translates to:
  /// **'Möchtest du wirklich zurückgehen?'**
  String get reallyWantToGoBack;

  /// No description provided for @onlyTheStorytellerMayGoBack.
  ///
  /// In de, this message translates to:
  /// **'Nur der Erzähler darf zurückgehen'**
  String get onlyTheStorytellerMayGoBack;

  /// No description provided for @yesImTheStoryteller.
  ///
  /// In de, this message translates to:
  /// **'Ja, ich bin der Erzähler'**
  String get yesImTheStoryteller;

  /// No description provided for @giveTheDeviceToTheStoryteller.
  ///
  /// In de, this message translates to:
  /// **'Gib das Gerät dem Erzähler'**
  String get giveTheDeviceToTheStoryteller;

  /// No description provided for @giveTheDeviceTo.
  ///
  /// In de, this message translates to:
  /// **'Gib das Gerät an'**
  String get giveTheDeviceTo;

  /// No description provided for @iAmTheStoryteller.
  ///
  /// In de, this message translates to:
  /// **'Ich bin der Erzähler'**
  String get iAmTheStoryteller;

  /// No description provided for @iAm.
  ///
  /// In de, this message translates to:
  /// **'Ich bin'**
  String get iAm;

  /// No description provided for @onlyForTheStoryteller.
  ///
  /// In de, this message translates to:
  /// **'Nur für den Erzähler'**
  String get onlyForTheStoryteller;

  /// No description provided for @startGame.
  ///
  /// In de, this message translates to:
  /// **'Spiel starten'**
  String get startGame;

  /// No description provided for @characterOf.
  ///
  /// In de, this message translates to:
  /// **'Charakter von'**
  String get characterOf;

  /// No description provided for @pressAndHoldToSeeCharacter.
  ///
  /// In de, this message translates to:
  /// **'Drücke und halte, um den Charakter zu sehen'**
  String get pressAndHoldToSeeCharacter;

  /// No description provided for @iHaveSeenMyCharacter.
  ///
  /// In de, this message translates to:
  /// **'Ich habe meinen Charakter gesehen'**
  String get iHaveSeenMyCharacter;

  /// No description provided for @endGame.
  ///
  /// In de, this message translates to:
  /// **'Spiel beenden?'**
  String get endGame;

  /// No description provided for @reallyEndGame.
  ///
  /// In de, this message translates to:
  /// **'Möchtest du das Spiel wirklich beenden?'**
  String get reallyEndGame;

  /// No description provided for @yesEndGame.
  ///
  /// In de, this message translates to:
  /// **'Ja, Spiel beenden'**
  String get yesEndGame;

  /// No description provided for @winningTeamOptional.
  ///
  /// In de, this message translates to:
  /// **'Gewinnerteam (optional)'**
  String get winningTeamOptional;

  /// No description provided for @goodTeam.
  ///
  /// In de, this message translates to:
  /// **'Gut'**
  String get goodTeam;

  /// No description provided for @evilTeam.
  ///
  /// In de, this message translates to:
  /// **'Böse'**
  String get evilTeam;

  /// No description provided for @gameInProgress.
  ///
  /// In de, this message translates to:
  /// **'Spiel läuft noch'**
  String get gameInProgress;

  /// No description provided for @endRunningGameToContinue.
  ///
  /// In de, this message translates to:
  /// **'Um Spieler oder Charaktere neu auszuwählen, musst du zuerst das laufende Spiel beenden.'**
  String get endRunningGameToContinue;

  /// No description provided for @layoutReset.
  ///
  /// In de, this message translates to:
  /// **'Layout zurücksetzen?'**
  String get layoutReset;

  /// No description provided for @reallyResetLayout.
  ///
  /// In de, this message translates to:
  /// **'Möchtest du das Layout wirklich zurücksetzen?'**
  String get reallyResetLayout;

  /// No description provided for @yesResetLayout.
  ///
  /// In de, this message translates to:
  /// **'Ja, Layout zurücksetzen'**
  String get yesResetLayout;

  /// No description provided for @backToHomeScreen.
  ///
  /// In de, this message translates to:
  /// **'Ja, zurück zum Startbildschirm'**
  String get backToHomeScreen;

  /// No description provided for @backToHomeScreenText.
  ///
  /// In de, this message translates to:
  /// **'Möchtest du wirklich zurück zum Startbildschirm'**
  String get backToHomeScreenText;

  /// No description provided for @toHomeScreen.
  ///
  /// In de, this message translates to:
  /// **'Zum Startbildschirm?'**
  String get toHomeScreen;

  /// No description provided for @downloadAndroidApp.
  ///
  /// In de, this message translates to:
  /// **'Download App (Android)'**
  String get downloadAndroidApp;

  /// No description provided for @loginWithGoogle.
  ///
  /// In de, this message translates to:
  /// **'Mit google einloggen'**
  String get loginWithGoogle;

  /// No description provided for @logout.
  ///
  /// In de, this message translates to:
  /// **'Ausloggen'**
  String get logout;

  /// No description provided for @password.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get password;

  /// No description provided for @login.
  ///
  /// In de, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In de, this message translates to:
  /// **'Registrieren'**
  String get register;

  /// No description provided for @switchToRegister.
  ///
  /// In de, this message translates to:
  /// **'Zum Benutzer erstellen'**
  String get switchToRegister;

  /// No description provided for @switchToLogin.
  ///
  /// In de, this message translates to:
  /// **'Zurück zum login'**
  String get switchToLogin;

  /// No description provided for @roleNotes.
  ///
  /// In de, this message translates to:
  /// **'Verdachtsübersicht'**
  String get roleNotes;

  /// No description provided for @chooseRolesFor.
  ///
  /// In de, this message translates to:
  /// **'Rollen wählen für'**
  String get chooseRolesFor;

  /// No description provided for @searchRoles.
  ///
  /// In de, this message translates to:
  /// **'Rollen suchen'**
  String get searchRoles;

  /// No description provided for @clearRoles.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get clearRoles;

  /// No description provided for @clearAllRoleNotes.
  ///
  /// In de, this message translates to:
  /// **'Alle Verdachtsrollen löschen?'**
  String get clearAllRoleNotes;

  /// No description provided for @roleNotesMarkDead.
  ///
  /// In de, this message translates to:
  /// **'{playerName} als tot markieren'**
  String roleNotesMarkDead(String playerName);

  /// No description provided for @roleNotesMarkAlive.
  ///
  /// In de, this message translates to:
  /// **'{playerName} als lebend markieren'**
  String roleNotesMarkAlive(String playerName);

  /// No description provided for @maxFourRoles.
  ///
  /// In de, this message translates to:
  /// **'Maximal vier Rollen pro Spieler'**
  String get maxFourRoles;

  /// No description provided for @noRoleNotesYet.
  ///
  /// In de, this message translates to:
  /// **'Keine Rollen ausgewählt'**
  String get noRoleNotesYet;

  /// No description provided for @noRolesFound.
  ///
  /// In de, this message translates to:
  /// **'Keine Rollen gefunden'**
  String get noRolesFound;

  /// No description provided for @importScript.
  ///
  /// In de, this message translates to:
  /// **'Skript importieren'**
  String get importScript;

  /// No description provided for @manageScripts.
  ///
  /// In de, this message translates to:
  /// **'Skripte verwalten'**
  String get manageScripts;

  /// No description provided for @customScripts.
  ///
  /// In de, this message translates to:
  /// **'Eigene Skripte'**
  String get customScripts;

  /// No description provided for @selectScriptFile.
  ///
  /// In de, this message translates to:
  /// **'JSON-Datei auswählen'**
  String get selectScriptFile;

  /// No description provided for @or.
  ///
  /// In de, this message translates to:
  /// **'ODER'**
  String get or;

  /// No description provided for @pasteJson.
  ///
  /// In de, this message translates to:
  /// **'JSON einfügen'**
  String get pasteJson;

  /// No description provided for @pasteJsonHint.
  ///
  /// In de, this message translates to:
  /// **'Füge hier ein exportiertes Blood-on-the-Clocktower-Skript ein.'**
  String get pasteJsonHint;

  /// No description provided for @analyzeScript.
  ///
  /// In de, this message translates to:
  /// **'Analysieren'**
  String get analyzeScript;

  /// No description provided for @scriptsCreateDiscover.
  ///
  /// In de, this message translates to:
  /// **'Skripte erstellen & entdecken'**
  String get scriptsCreateDiscover;

  /// No description provided for @scriptsCreateDiscoverDescription.
  ///
  /// In de, this message translates to:
  /// **'Erstelle eigene Blood-on-the-Clocktower-Skripte oder entdecke Skripte anderer Spieler. Exportiere sie als JSON und importiere sie hier per Datei oder Copy & Paste.'**
  String get scriptsCreateDiscoverDescription;

  /// No description provided for @openScriptTool.
  ///
  /// In de, this message translates to:
  /// **'Script Tool öffnen'**
  String get openScriptTool;

  /// No description provided for @scriptToolError.
  ///
  /// In de, this message translates to:
  /// **'Das Script Tool konnte nicht geöffnet werden.'**
  String get scriptToolError;

  /// No description provided for @scriptPreview.
  ///
  /// In de, this message translates to:
  /// **'Skriptvorschau'**
  String get scriptPreview;

  /// No description provided for @scriptName.
  ///
  /// In de, this message translates to:
  /// **'Skriptname'**
  String get scriptName;

  /// No description provided for @enterScriptNameBeforeSaving.
  ///
  /// In de, this message translates to:
  /// **'Gib vor dem Speichern einen Skriptnamen ein.'**
  String get enterScriptNameBeforeSaving;

  /// No description provided for @scriptAuthor.
  ///
  /// In de, this message translates to:
  /// **'Autor: {author}'**
  String scriptAuthor(Object author);

  /// No description provided for @scriptRoleCount.
  ///
  /// In de, this message translates to:
  /// **'Rollen: {count}'**
  String scriptRoleCount(Object count);

  /// No description provided for @storytellerComplexity.
  ///
  /// In de, this message translates to:
  /// **'Komplexität für die Spielleitung'**
  String get storytellerComplexity;

  /// No description provided for @playerComplexity.
  ///
  /// In de, this message translates to:
  /// **'Spielerkomplexität'**
  String get playerComplexity;

  /// No description provided for @editComplexities.
  ///
  /// In de, this message translates to:
  /// **'Schwierigkeitsbewertungen bearbeiten'**
  String get editComplexities;

  /// No description provided for @notRated.
  ///
  /// In de, this message translates to:
  /// **'Nicht bewertet'**
  String get notRated;

  /// No description provided for @save.
  ///
  /// In de, this message translates to:
  /// **'Speichern'**
  String get save;

  /// No description provided for @resetComplexities.
  ///
  /// In de, this message translates to:
  /// **'Auf Standardwerte zurücksetzen'**
  String get resetComplexities;

  /// No description provided for @unknownImportedRoles.
  ///
  /// In de, this message translates to:
  /// **'Unbekannte Charaktere'**
  String get unknownImportedRoles;

  /// No description provided for @mapRole.
  ///
  /// In de, this message translates to:
  /// **'Rolle zuordnen'**
  String get mapRole;

  /// No description provided for @confirmImport.
  ///
  /// In de, this message translates to:
  /// **'Skript speichern'**
  String get confirmImport;

  /// No description provided for @resolveRolesBeforeSaving.
  ///
  /// In de, this message translates to:
  /// **'Ordne vor dem Speichern alle Charaktere zu.'**
  String get resolveRolesBeforeSaving;

  /// No description provided for @scriptFileError.
  ///
  /// In de, this message translates to:
  /// **'Die ausgewählte Datei konnte nicht gelesen werden.'**
  String get scriptFileError;

  /// No description provided for @scriptImportError.
  ///
  /// In de, this message translates to:
  /// **'Das Skript konnte nicht importiert werden.'**
  String get scriptImportError;

  /// No description provided for @scriptImportedPublicationFailed.
  ///
  /// In de, this message translates to:
  /// **'Das Skript wurde lokal gespeichert. Die Freigabe konnte nicht geändert werden.'**
  String get scriptImportedPublicationFailed;

  /// No description provided for @scriptInvalidJson.
  ///
  /// In de, this message translates to:
  /// **'Die ausgewählte Datei ist kein gültiges JSON.'**
  String get scriptInvalidJson;

  /// No description provided for @scriptInvalidStructure.
  ///
  /// In de, this message translates to:
  /// **'Dies ist keine gültige BOTC-Skriptdatei.'**
  String get scriptInvalidStructure;

  /// No description provided for @scriptInvalidMetadata.
  ///
  /// In de, this message translates to:
  /// **'Die Metadaten des Skripts sind unvollständig oder ungültig.'**
  String get scriptInvalidMetadata;

  /// No description provided for @scriptInvalidRole.
  ///
  /// In de, this message translates to:
  /// **'Das Skript enthält einen ungültigen Rolleneintrag.'**
  String get scriptInvalidRole;

  /// No description provided for @scriptUnknownRole.
  ///
  /// In de, this message translates to:
  /// **'Keine bekannte Rolle entspricht \"{roleId}\".'**
  String scriptUnknownRole(Object roleId);

  /// No description provided for @scriptAmbiguousRole.
  ///
  /// In de, this message translates to:
  /// **'Mehrere Rollen entsprechen \"{roleId}\".'**
  String scriptAmbiguousRole(Object roleId);

  /// No description provided for @scriptDuplicateRole.
  ///
  /// In de, this message translates to:
  /// **'Die Rolle \"{roleId}\" kommt mehrfach vor.'**
  String scriptDuplicateRole(Object roleId);

  /// No description provided for @scriptUnsupportedRole.
  ///
  /// In de, this message translates to:
  /// **'\"{roleId}\" ist eine Charakterdefinition und muss manuell zugeordnet werden.'**
  String scriptUnsupportedRole(Object roleId);

  /// No description provided for @deleteScript.
  ///
  /// In de, this message translates to:
  /// **'Skript löschen'**
  String get deleteScript;

  /// No description provided for @deleteScriptConfirmation.
  ///
  /// In de, this message translates to:
  /// **'\"{scriptName}\" löschen? Dies kann nicht rückgängig gemacht werden.'**
  String deleteScriptConfirmation(Object scriptName);

  /// No description provided for @scriptDeleted.
  ///
  /// In de, this message translates to:
  /// **'Skript gelöscht'**
  String get scriptDeleted;

  /// No description provided for @scriptSaved.
  ///
  /// In de, this message translates to:
  /// **'Skript gespeichert'**
  String get scriptSaved;

  /// No description provided for @scriptChangeWhileRunning.
  ///
  /// In de, this message translates to:
  /// **'Skripte können während einer laufenden Partie nicht geändert werden.'**
  String get scriptChangeWhileRunning;

  /// No description provided for @noCustomScripts.
  ///
  /// In de, this message translates to:
  /// **'Noch keine eigenen Skripte gespeichert.'**
  String get noCustomScripts;

  /// No description provided for @pdfLoadError.
  ///
  /// In de, this message translates to:
  /// **'Dieses PDF konnte nicht geladen werden. Prüfe deine Internetverbindung und versuche es erneut.'**
  String get pdfLoadError;

  /// No description provided for @quickFlowInvalidTarget.
  ///
  /// In de, this message translates to:
  /// **'Dieser Spieler ist kein gültiges Ziel für den ausgewählten Reminder.'**
  String get quickFlowInvalidTarget;

  /// No description provided for @quickFlowPreviousNightTarget.
  ///
  /// In de, this message translates to:
  /// **'Wähle einen anderen Spieler als in der vorherigen Nacht.'**
  String get quickFlowPreviousNightTarget;

  /// No description provided for @quickFlowUnsupported.
  ///
  /// In de, this message translates to:
  /// **'Dieser QuickFlow-Schritt muss über das Spieler-Menü ausgeführt werden.'**
  String get quickFlowUnsupported;

  /// No description provided for @onlyTheStorytellerMayContinue.
  ///
  /// In de, this message translates to:
  /// **'Nur der Erzähler darf fortfahren.'**
  String get onlyTheStorytellerMayContinue;

  /// No description provided for @skipQuickFlowAction.
  ///
  /// In de, this message translates to:
  /// **'Überspringen'**
  String get skipQuickFlowAction;

  /// No description provided for @chronicleEntryRemoved.
  ///
  /// In de, this message translates to:
  /// **'Eintrag entfernt'**
  String get chronicleEntryRemoved;

  /// No description provided for @undo.
  ///
  /// In de, this message translates to:
  /// **'Rückgängig'**
  String get undo;

  /// No description provided for @chronicleDeadTitle.
  ///
  /// In de, this message translates to:
  /// **'Tot'**
  String get chronicleDeadTitle;

  /// No description provided for @chronicleRevivedTitle.
  ///
  /// In de, this message translates to:
  /// **'Wiederbelebt'**
  String get chronicleRevivedTitle;

  /// No description provided for @continueText.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get continueText;

  /// No description provided for @chronicle.
  ///
  /// In de, this message translates to:
  /// **'Chronik'**
  String get chronicle;

  /// No description provided for @lastChronicle.
  ///
  /// In de, this message translates to:
  /// **'Letzte Chronik'**
  String get lastChronicle;

  /// No description provided for @chronicleEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Chronik-Einträge vorhanden.'**
  String get chronicleEmpty;

  /// No description provided for @chronicleSetup.
  ///
  /// In de, this message translates to:
  /// **'Aufbau'**
  String get chronicleSetup;

  /// No description provided for @chronicleNight.
  ///
  /// In de, this message translates to:
  /// **'Nacht {round}'**
  String chronicleNight(int round);

  /// No description provided for @chronicleDay.
  ///
  /// In de, this message translates to:
  /// **'Tag {round}'**
  String chronicleDay(int round);

  /// No description provided for @chronicleGameStarted.
  ///
  /// In de, this message translates to:
  /// **'Spiel gestartet'**
  String get chronicleGameStarted;

  /// No description provided for @chroniclePhaseStarted.
  ///
  /// In de, this message translates to:
  /// **'Phase begonnen'**
  String get chroniclePhaseStarted;

  /// No description provided for @chronicleDied.
  ///
  /// In de, this message translates to:
  /// **'{player} ist gestorben.'**
  String chronicleDied(String player);

  /// No description provided for @chronicleRevived.
  ///
  /// In de, this message translates to:
  /// **'{player} lebt wieder.'**
  String chronicleRevived(String player);

  /// No description provided for @chronicleReminderAssigned.
  ///
  /// In de, this message translates to:
  /// **'{token} wurde {player} zugewiesen.'**
  String chronicleReminderAssigned(String token, String player);

  /// No description provided for @chronicleReminderMoved.
  ///
  /// In de, this message translates to:
  /// **'{token} wurde von {from} zu {to} verschoben.'**
  String chronicleReminderMoved(String token, String from, String to);

  /// No description provided for @chronicleReminderRemoved.
  ///
  /// In de, this message translates to:
  /// **'{token} wurde von {player} entfernt.'**
  String chronicleReminderRemoved(String token, String player);

  /// No description provided for @chronicleCharacterChanged.
  ///
  /// In de, this message translates to:
  /// **'{player}: {from} wurde zu {to}.'**
  String chronicleCharacterChanged(String player, String from, String to);

  /// No description provided for @chronicleQuickCharacter.
  ///
  /// In de, this message translates to:
  /// **'{role} wurde für den QuickFlow ausgewählt.'**
  String chronicleQuickCharacter(String role);

  /// No description provided for @chronicleQuickInfo.
  ///
  /// In de, this message translates to:
  /// **'Die vorbereitete Information für {role} wurde gezeigt.'**
  String chronicleQuickInfo(String role);

  /// No description provided for @chronicleMissingInformation.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Information erfasst'**
  String get chronicleMissingInformation;

  /// No description provided for @chronicleRecordInformation.
  ///
  /// In de, this message translates to:
  /// **'Information erfassen'**
  String get chronicleRecordInformation;

  /// No description provided for @chronicleSelectPlayers.
  ///
  /// In de, this message translates to:
  /// **'{count} Spieler auswählen'**
  String chronicleSelectPlayers(int count);

  /// No description provided for @chronicleAnswerYes.
  ///
  /// In de, this message translates to:
  /// **'Ja'**
  String get chronicleAnswerYes;

  /// No description provided for @chronicleAnswerNo.
  ///
  /// In de, this message translates to:
  /// **'Nein'**
  String get chronicleAnswerNo;

  /// No description provided for @chronicleNumberResult.
  ///
  /// In de, this message translates to:
  /// **'Information: {value}'**
  String chronicleNumberResult(int value);

  /// No description provided for @chronicleYesNoResult.
  ///
  /// In de, this message translates to:
  /// **'Information: {answer}'**
  String chronicleYesNoResult(String answer);

  /// No description provided for @chroniclePlayersResult.
  ///
  /// In de, this message translates to:
  /// **'Ausgewählt: {players}'**
  String chroniclePlayersResult(String players);

  /// No description provided for @chronicleAddDetails.
  ///
  /// In de, this message translates to:
  /// **'Details ergänzen'**
  String get chronicleAddDetails;

  /// No description provided for @chronicleAddAnother.
  ///
  /// In de, this message translates to:
  /// **'Weiteren Eintrag hinzufügen'**
  String get chronicleAddAnother;

  /// No description provided for @chronicleAddOptionalEvent.
  ///
  /// In de, this message translates to:
  /// **'Optionales Ereignis hinzufügen'**
  String get chronicleAddOptionalEvent;

  /// No description provided for @chronicleRemoveEntry.
  ///
  /// In de, this message translates to:
  /// **'Eintrag entfernen'**
  String get chronicleRemoveEntry;

  /// No description provided for @chronicleClearValue.
  ///
  /// In de, this message translates to:
  /// **'Wert löschen'**
  String get chronicleClearValue;

  /// No description provided for @chronicleInvalidNumber.
  ///
  /// In de, this message translates to:
  /// **'Gib eine Zahl im konfigurierten Bereich ein.'**
  String get chronicleInvalidNumber;

  /// No description provided for @chronicleSelect.
  ///
  /// In de, this message translates to:
  /// **'Auswählen'**
  String get chronicleSelect;

  /// No description provided for @chronicleSearch.
  ///
  /// In de, this message translates to:
  /// **'Suchen'**
  String get chronicleSearch;

  /// No description provided for @chronicleIncomplete.
  ///
  /// In de, this message translates to:
  /// **'Unvollständiger Eintrag'**
  String get chronicleIncomplete;

  /// No description provided for @chronicleExactCount.
  ///
  /// In de, this message translates to:
  /// **'Konfigurierte Auswahl: {count}'**
  String chronicleExactCount(int count);

  /// No description provided for @chronicleCountRange.
  ///
  /// In de, this message translates to:
  /// **'Konfigurierte Auswahl: {min}–{max}'**
  String chronicleCountRange(int min, String max);

  /// No description provided for @chronicleNightActionVisited.
  ///
  /// In de, this message translates to:
  /// **'Nachtaktion von {role} besucht.'**
  String chronicleNightActionVisited(String role);

  /// No description provided for @homeGrimoireTitle.
  ///
  /// In de, this message translates to:
  /// **'BotC'**
  String get homeGrimoireTitle;

  /// No description provided for @homeGrimoireSubtitle.
  ///
  /// In de, this message translates to:
  /// **'by Günter'**
  String get homeGrimoireSubtitle;

  /// No description provided for @selectedScript.
  ///
  /// In de, this message translates to:
  /// **'Ausgewähltes Skript'**
  String get selectedScript;

  /// No description provided for @gamePreparation.
  ///
  /// In de, this message translates to:
  /// **'Spielvorbereitung'**
  String get gamePreparation;

  /// No description provided for @setupCompleted.
  ///
  /// In de, this message translates to:
  /// **'Abgeschlossen'**
  String get setupCompleted;

  /// No description provided for @setupAvailable.
  ///
  /// In de, this message translates to:
  /// **'Verfügbar'**
  String get setupAvailable;

  /// No description provided for @setupLocked.
  ///
  /// In de, this message translates to:
  /// **'Gesperrt'**
  String get setupLocked;

  /// No description provided for @setupPlayersHint.
  ///
  /// In de, this message translates to:
  /// **'Namen und Sitzreihenfolge festlegen'**
  String get setupPlayersHint;

  /// No description provided for @setupCharactersHint.
  ///
  /// In de, this message translates to:
  /// **'Rollen auswählen'**
  String get setupCharactersHint;

  /// No description provided for @setupRevealHint.
  ///
  /// In de, this message translates to:
  /// **'Mischen & Rollen zeigen'**
  String get setupRevealHint;

  /// No description provided for @setupPlaygroundHint.
  ///
  /// In de, this message translates to:
  /// **'Partie öffnen'**
  String get setupPlaygroundHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}

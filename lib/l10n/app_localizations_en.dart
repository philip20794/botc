// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Beer Gang';

  @override
  String get impressum => 'Impressum';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get settings => 'Settings';

  @override
  String get account => 'Account';

  @override
  String get accountSignIn => 'Sign in';

  @override
  String get accountRegister => 'Create account';

  @override
  String get accountSignOut => 'Sign out';

  @override
  String get accountSignedIn => 'Signed in';

  @override
  String get accountEmail => 'Email address';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountPasswordRequired => 'Enter your password.';

  @override
  String get accountWeakPassword =>
      'Use a password with at least 6 characters.';

  @override
  String get accountInvalidEmail => 'Enter a valid email address.';

  @override
  String get accountEmailInUse =>
      'An account already exists for this email address.';

  @override
  String get accountInvalidCredentials =>
      'Check your email address and password.';

  @override
  String get accountNetworkError => 'Couldn\'t connect. Try again.';

  @override
  String get accountActionFailed => 'The account action failed. Try again.';

  @override
  String get accountProfileFailed =>
      'The account profile couldn\'t be loaded or created.';

  @override
  String get accountRetry => 'Try again';

  @override
  String get accountAdmin => 'Administrator';

  @override
  String get scriptMakePublic => 'Make available to everyone';

  @override
  String get scriptSaveFailed =>
      'The change couldn\'t be saved. Check your connection and try again.';

  @override
  String get scriptDeleteRequiresPublisher =>
      'To delete this script, sign in with the admin account that published it.';

  @override
  String get statistics => 'Statistics';

  @override
  String get statsOverview => 'Overview';

  @override
  String get statsRoles => 'Characters';

  @override
  String get statsScripts => 'Scripts';

  @override
  String get statsHistory => 'Game flow';

  @override
  String get statsGlobal => 'Global statistics';

  @override
  String get statsGames => 'Games';

  @override
  String get statsAvgDuration => 'Avg. duration';

  @override
  String get statsAvgPlayers => 'Avg. players';

  @override
  String get statsVictories => 'Wins by team';

  @override
  String get statsGoodWins => 'Good wins';

  @override
  String get statsEvilWins => 'Evil wins';

  @override
  String get statsAvgDays => 'Avg. days per game';

  @override
  String get statsAvgNights => 'Avg. nights per game';

  @override
  String get statsDayDuration => 'Avg. day duration';

  @override
  String get statsNightDuration => 'Avg. night duration';

  @override
  String get statsDeaths => 'Recorded deaths';

  @override
  String get statsRevivals => 'Recorded revivals';

  @override
  String get statsCompareRoles => 'Character rankings';

  @override
  String get statsCompareScripts => 'Script comparison';

  @override
  String get statsAppearances => 'Appearances';

  @override
  String get statsWinRate => 'Win rate';

  @override
  String get statsWins => 'Wins';

  @override
  String get statsLosses => 'Losses';

  @override
  String get statsRoleChanges => 'Role changes';

  @override
  String get statsSortWinRate => 'Win rate';

  @override
  String get statsSortAppearances => 'Appearances';

  @override
  String get statsSortWins => 'Wins';

  @override
  String get statsSortName => 'Name';

  @override
  String get statsSortBy => 'Sort by';

  @override
  String get statsFindRole => 'Find character';

  @override
  String get statsNoResults => 'No matching characters found.';

  @override
  String get statsEmpty =>
      'No statistics available yet. Aggregation runs automatically after the first upload.';

  @override
  String get statsEmptyRoles => 'No character statistics yet.';

  @override
  String get statsEmptyScripts => 'No script statistics yet.';

  @override
  String get statsError => 'Could not load statistics. Check your connection.';

  @override
  String get statsRetry => 'Retry';

  @override
  String get statsRefresh => 'Refresh';

  @override
  String get statsDemoNotice =>
      'Contains simulated demo games. Results are not representative yet.';

  @override
  String get statsDemoGames => 'Demo games';

  @override
  String get statsAbout =>
      'Statistics are based on anonymous completed games and are updated about every 15 minutes.';

  @override
  String get statsMinutes => 'min';

  @override
  String get statsAverage => 'Average';

  @override
  String get statsDetails => 'Details';

  @override
  String get statsCustom => 'Custom script';

  @override
  String get statsStandard => 'Standard script';

  @override
  String get statsTop50 =>
      'Up to 50 scripts are loaded, ordered by game count.';

  @override
  String get statsRoleNote =>
      'Characters are counted by their actual starting role; wins use the final team.';

  @override
  String get statsSmallSample =>
      'Small sample – win rates are not yet reliable.';

  @override
  String get statsChronicleNote =>
      'Deaths and revivals count only events recorded in the game chronicle.';

  @override
  String get statsNoDateFilter => 'All-time';

  @override
  String get statsAppearanceDemo => 'Of which demo appearances';

  @override
  String get statsScriptRoleCount => 'Roles in script';

  @override
  String get statsPlayedIn => 'Played in';

  @override
  String get statsDetailsTitle => 'Statistics details';

  @override
  String get statisticsPlaceholder => 'Game statistics will appear here.';

  @override
  String get email => 'E-Mail';

  @override
  String get de => 'Deutsch';

  @override
  String get en => 'English';

  @override
  String get language => 'Language';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get kontakt => 'Contact';

  @override
  String get deutschland => 'Germany';

  @override
  String get this_chracter_selected_you => 'This character \nselected you';

  @override
  String get you_are => 'You \nare';

  @override
  String get this_player_is => 'This player is';

  @override
  String get this_is_the_demon => 'This is the demon';

  @override
  String get these_are_your_minions => 'These are \nyour minions';

  @override
  String get these_chracters_are_not_in_play =>
      'These Characters \nare not in play';

  @override
  String get these_are_all_outsiders => 'These are all \noutsiders in play';

  @override
  String get did_you_vote_today => 'Did you \nvote today?';

  @override
  String get did_you_nominate_today => 'Did you \nnominate today?';

  @override
  String get choose_a_character => 'Choose a \ncharacter';

  @override
  String get empty_string => '-';

  @override
  String get cancel => 'Cancel';

  @override
  String get chooseTokenFor => 'Choose a token for';

  @override
  String get chooseNewCharacterFor => 'Choose a new character for';

  @override
  String get chooseACharacter => 'Choose a character';

  @override
  String get assign => 'Assign';

  @override
  String get wantToContinue => 'Continue?';

  @override
  String get reallyContinue => 'Do you really want to continue?';

  @override
  String demonBluffsMissing(int selected, int required) {
    return 'Only $selected of $required required Demon Bluffs has been selected.';
  }

  @override
  String get notEnoughBluffs =>
      'This script does not contain enough unselected good characters for three Demon Bluffs.';

  @override
  String get demonBluffs => 'Bluffs';

  @override
  String get noDemonBluffs =>
      'No Demon Bluffs were selected before this game started.';

  @override
  String get demonBluffsNotUsed =>
      'Demon Bluffs are only used with seven or more regular players.';

  @override
  String get yesContinue => 'Yes, continue';

  @override
  String get description => 'Description';

  @override
  String get howToRun => 'How to run';

  @override
  String get tipsAndTricks => 'Tips and Tricks';

  @override
  String bluffs(Object character) {
    return 'Bluffing to be the $character';
  }

  @override
  String fightingAgainst(Object character) {
    return 'Fighting against the $character';
  }

  @override
  String get toBeMadAbout => 'to be mad about';

  @override
  String get clickHere => 'Click here';

  @override
  String get addCharacter => 'Add character';

  @override
  String get playerName => 'Player name';

  @override
  String get playerAlreadyExists => 'Player already exists';

  @override
  String playerWithNameAlreadyExists(Object playerName) {
    return 'Player with name $playerName already exists';
  }

  @override
  String addPlayerAsCharacter(Object character, Object playerName) {
    return 'Add $playerName as $character';
  }

  @override
  String addPlayerName(Object playerName) {
    return 'Add $playerName';
  }

  @override
  String get notInTheFirstNight => '*Not in the first night';

  @override
  String get allCharactersOf => 'All characters of';

  @override
  String get layoutSettings => 'Layout settings';

  @override
  String get resetLayoutDefaults => 'Reset to defaults';

  @override
  String get rules => 'Rules';

  @override
  String get characterSelection => 'Character selection';

  @override
  String get showCharactersToPlayers => 'Show characters to players';

  @override
  String get allCharacters => 'All characters';

  @override
  String get players => 'Players';

  @override
  String get playground => 'Playground';

  @override
  String get noPlayerYet => 'No players yet';

  @override
  String get characterSettings => 'Character settings';

  @override
  String get characterSize => 'Character size';

  @override
  String get numberPerRow => 'Number per row';

  @override
  String get distanceX => 'Distance X';

  @override
  String get distanceY => 'Distance Y';

  @override
  String get numberOfCharacters => 'Number of characters';

  @override
  String get tokenSettings => 'Token settings';

  @override
  String get tokenSize => 'Token size';

  @override
  String get reminderTokenSettings => 'Reminder token settings';

  @override
  String get selectedReminderSize => 'Selected reminder size';

  @override
  String get unselectedReminderSize => 'Unselected reminder size';

  @override
  String get tokenOffsetX => 'Token offset X';

  @override
  String get tokenOffsetY => 'Token offset Y';

  @override
  String get containerSettings => 'Container settings';

  @override
  String get containerOffsetX => 'Container offset X';

  @override
  String get containerOffsetY => 'Container offset Y';

  @override
  String get reallyWantToGoBack => 'Do you really want to go back?';

  @override
  String get onlyTheStorytellerMayGoBack => 'Only the storyteller may go back';

  @override
  String get yesImTheStoryteller => 'Yes, I\'m the storyteller';

  @override
  String get giveTheDeviceToTheStoryteller =>
      'Give the device to the storyteller';

  @override
  String get giveTheDeviceTo => 'Give the device to';

  @override
  String get iAmTheStoryteller => 'I am the storyteller';

  @override
  String get iAm => 'I am';

  @override
  String get onlyForTheStoryteller => 'Only for the storyteller';

  @override
  String get startGame => 'Start game';

  @override
  String get characterOf => 'Character of';

  @override
  String get pressAndHoldToSeeCharacter => 'Press and hold to see character';

  @override
  String get iHaveSeenMyCharacter => 'I have seen my character';

  @override
  String get endGame => 'End game?';

  @override
  String get reallyEndGame => 'Do you really want to end the game?';

  @override
  String get yesEndGame => 'Yes, end game';

  @override
  String get winningTeamOptional => 'Winning team (optional)';

  @override
  String get goodTeam => 'Good';

  @override
  String get evilTeam => 'Evil';

  @override
  String get gameInProgress => 'Game still in progress';

  @override
  String get endRunningGameToContinue =>
      'To select players or characters again, you must end the running game first.';

  @override
  String get layoutReset => 'Layout reset?';

  @override
  String get reallyResetLayout => 'Do you really want to reset the layout?';

  @override
  String get yesResetLayout => 'Yes, reset layout';

  @override
  String get backToHomeScreen => 'Yes, back to Home';

  @override
  String get backToHomeScreenText =>
      'Do you really want to go back to the home screen';

  @override
  String get toHomeScreen => 'Go to Homescreen?';

  @override
  String get downloadAndroidApp => 'Download App (Android)';

  @override
  String get loginWithGoogle => 'Login with google';

  @override
  String get logout => 'Logout';

  @override
  String get password => 'Password';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get switchToRegister => 'Go to create account';

  @override
  String get switchToLogin => 'Back to login';

  @override
  String get roleNotes => 'Role notes';

  @override
  String get chooseRolesFor => 'Choose roles for';

  @override
  String get searchRoles => 'Search roles';

  @override
  String get clearRoles => 'Clear';

  @override
  String get clearAllRoleNotes => 'Clear all role notes?';

  @override
  String roleNotesMarkDead(String playerName) {
    return 'Mark $playerName as dead';
  }

  @override
  String roleNotesMarkAlive(String playerName) {
    return 'Mark $playerName as alive';
  }

  @override
  String get maxFourRoles => 'Maximum four roles per player';

  @override
  String get noRoleNotesYet => 'No roles selected';

  @override
  String get noRolesFound => 'No roles found';

  @override
  String get importScript => 'Import script';

  @override
  String get manageScripts => 'Manage scripts';

  @override
  String get customScripts => 'Custom scripts';

  @override
  String get selectScriptFile => 'Select JSON file';

  @override
  String get or => 'OR';

  @override
  String get pasteJson => 'Paste JSON';

  @override
  String get pasteJsonHint =>
      'Paste an exported Blood on the Clocktower script here.';

  @override
  String get analyzeScript => 'Analyze';

  @override
  String get scriptsCreateDiscover => 'Create & discover scripts';

  @override
  String get scriptsCreateDiscoverDescription =>
      'Create your own Blood on the Clocktower scripts or discover scripts from other players. Export them as JSON and import them here by file or copy and paste.';

  @override
  String get openScriptTool => 'Open Script Tool';

  @override
  String get scriptToolError => 'The Script Tool could not be opened.';

  @override
  String get scriptPreview => 'Script preview';

  @override
  String get scriptName => 'Script name';

  @override
  String get enterScriptNameBeforeSaving =>
      'Enter a script name before saving.';

  @override
  String scriptAuthor(Object author) {
    return 'Author: $author';
  }

  @override
  String scriptRoleCount(Object count) {
    return 'Roles: $count';
  }

  @override
  String get storytellerComplexity => 'Storyteller complexity';

  @override
  String get playerComplexity => 'Player complexity';

  @override
  String get editComplexities => 'Edit complexity ratings';

  @override
  String get notRated => 'Not rated';

  @override
  String get save => 'Save';

  @override
  String get resetComplexities => 'Reset to defaults';

  @override
  String get unknownImportedRoles => 'Unrecognized characters';

  @override
  String get mapRole => 'Map role';

  @override
  String get confirmImport => 'Save script';

  @override
  String get resolveRolesBeforeSaving =>
      'Resolve all characters before saving.';

  @override
  String get scriptFileError => 'The selected file could not be read.';

  @override
  String get scriptImportError => 'The script could not be imported.';

  @override
  String get scriptImportedPublicationFailed =>
      'The script was saved locally. Its availability couldn\'t be changed.';

  @override
  String get scriptInvalidJson => 'The selected file is not valid JSON.';

  @override
  String get scriptInvalidStructure => 'This is not a valid BOTC script file.';

  @override
  String get scriptInvalidMetadata =>
      'The script metadata is incomplete or invalid.';

  @override
  String get scriptInvalidRole => 'The script contains an invalid role entry.';

  @override
  String scriptUnknownRole(Object roleId) {
    return 'No known role matches \"$roleId\".';
  }

  @override
  String scriptAmbiguousRole(Object roleId) {
    return 'More than one role matches \"$roleId\".';
  }

  @override
  String scriptDuplicateRole(Object roleId) {
    return 'The role \"$roleId\" occurs more than once.';
  }

  @override
  String scriptUnsupportedRole(Object roleId) {
    return '\"$roleId\" is a character definition and must be mapped manually.';
  }

  @override
  String get deleteScript => 'Delete script';

  @override
  String deleteScriptConfirmation(Object scriptName) {
    return 'Delete \"$scriptName\"? This cannot be undone.';
  }

  @override
  String get scriptDeleted => 'Script deleted';

  @override
  String get scriptSaved => 'Script saved';

  @override
  String get scriptChangeWhileRunning =>
      'Scripts cannot be changed while a game is running.';

  @override
  String get noCustomScripts => 'No custom scripts saved yet.';

  @override
  String get pdfLoadError =>
      'This PDF could not be loaded. Check your internet connection and try again.';

  @override
  String get quickFlowInvalidTarget =>
      'This player is not a valid target for the selected reminder.';

  @override
  String get quickFlowPreviousNightTarget =>
      'Choose a different player than on the previous night.';

  @override
  String get quickFlowUnsupported =>
      'This QuickFlow step must be handled through the player menu.';

  @override
  String get onlyTheStorytellerMayContinue =>
      'Only the storyteller may continue.';

  @override
  String get skipQuickFlowAction => 'Skip';

  @override
  String get chronicleEntryRemoved => 'Entry removed';

  @override
  String get undo => 'Undo';

  @override
  String get chronicleDeadTitle => 'Dead';

  @override
  String get chronicleRevivedTitle => 'Revived';

  @override
  String get continueText => 'Continue';

  @override
  String get chronicle => 'Chronicle';

  @override
  String get lastChronicle => 'Last chronicle';

  @override
  String get chronicleEmpty => 'No chronicle entries yet.';

  @override
  String get chronicleSetup => 'Setup';

  @override
  String chronicleNight(int round) {
    return 'Night $round';
  }

  @override
  String chronicleDay(int round) {
    return 'Day $round';
  }

  @override
  String get chronicleGameStarted => 'Game started';

  @override
  String get chroniclePhaseStarted => 'Phase started';

  @override
  String chronicleDied(String player) {
    return '$player died.';
  }

  @override
  String chronicleRevived(String player) {
    return '$player is alive again.';
  }

  @override
  String chronicleReminderAssigned(String token, String player) {
    return '$token assigned to $player.';
  }

  @override
  String chronicleReminderMoved(String token, String from, String to) {
    return '$token moved from $from to $to.';
  }

  @override
  String chronicleReminderRemoved(String token, String player) {
    return '$token removed from $player.';
  }

  @override
  String chronicleCharacterChanged(String player, String from, String to) {
    return '$player: $from changed to $to.';
  }

  @override
  String chronicleQuickCharacter(String role) {
    return '$role selected for the QuickFlow.';
  }

  @override
  String chronicleQuickInfo(String role) {
    return 'Prepared information for $role was shown.';
  }

  @override
  String get chronicleMissingInformation => 'No information recorded yet';

  @override
  String get chronicleRecordInformation => 'Record information';

  @override
  String chronicleSelectPlayers(int count) {
    return 'Select $count players';
  }

  @override
  String get chronicleAnswerYes => 'Yes';

  @override
  String get chronicleAnswerNo => 'No';

  @override
  String chronicleNumberResult(int value) {
    return 'Information: $value';
  }

  @override
  String chronicleYesNoResult(String answer) {
    return 'Information: $answer';
  }

  @override
  String chroniclePlayersResult(String players) {
    return 'Selected: $players';
  }

  @override
  String get chronicleAddDetails => 'Add details';

  @override
  String get chronicleAddAnother => 'Add another entry';

  @override
  String get chronicleAddOptionalEvent => 'Add optional event';

  @override
  String get chronicleRemoveEntry => 'Remove entry';

  @override
  String get chronicleClearValue => 'Clear value';

  @override
  String get chronicleInvalidNumber =>
      'Enter a number within the configured range.';

  @override
  String get chronicleSelect => 'Select';

  @override
  String get chronicleSearch => 'Search';

  @override
  String get chronicleIncomplete => 'Incomplete entry';

  @override
  String chronicleExactCount(int count) {
    return 'Configured selection: $count';
  }

  @override
  String chronicleCountRange(int min, String max) {
    return 'Configured selection: $min–$max';
  }

  @override
  String chronicleNightActionVisited(String role) {
    return '$role night action visited.';
  }

  @override
  String get homeGrimoireTitle => 'BotC';

  @override
  String get homeGrimoireSubtitle => 'by Günter';

  @override
  String get selectedScript => 'Selected script';

  @override
  String get gamePreparation => 'Game preparation';

  @override
  String get setupCompleted => 'Completed';

  @override
  String get setupAvailable => 'Available';

  @override
  String get setupLocked => 'Locked';

  @override
  String get setupPlayersHint => 'Set names and seating order';

  @override
  String get setupCharactersHint => 'Choose roles';

  @override
  String get setupRevealHint => 'Shuffle & Reveal roles';

  @override
  String get setupPlaygroundHint => 'Open the game';
}

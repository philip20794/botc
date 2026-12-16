import 'dart:async';
import 'dart:convert';

import 'package:blood_on_the_clocktower/components/select_gameset.dart';
import 'package:blood_on_the_clocktower/l10n/app_localizations.dart';
import 'package:blood_on_the_clocktower/models/botc_script.dart';
import 'package:blood_on_the_clocktower/services/account_service.dart';
import 'package:blood_on_the_clocktower/services/character_service.dart';
import 'package:blood_on_the_clocktower/services/game_state_service.dart';
import 'package:blood_on_the_clocktower/services/public_script_repository.dart';
import 'package:blood_on_the_clocktower/services/script_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final local = BotcScript(
    id: 'custom:community',
    name: 'Community Script',
    roleIds: const ['monk', 'imp'],
  );
  final remote = BotcScript.fromJson({
    ...local.toJson(),
    'id': PublicScriptRepository.publicIdFor(local.id),
  });
  late _PublicScripts cloud;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    cloud = _PublicScripts();
    addTearDown(cloud.catalog.close);
  });

  testWidgets('only admins see the publication toggle for local scripts',
      (tester) async {
    final scripts = ScriptService(publicRepository: cloud);
    final characters = CharacterService();
    final game = GameStateService(scriptService: scripts);
    final account = _Account();
    await game.ready;
    await scripts.upsertScript(local);

    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<AccountService>.value(value: account),
        ChangeNotifierProvider.value(value: scripts),
        ChangeNotifierProvider.value(value: game),
        ChangeNotifierProvider.value(value: characters),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: Center(child: SelectGameset(disabled: false))),
      ),
    ));

    await tester.tap(find.byTooltip('Manage scripts'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithIcon(IconButton, Icons.tune));
    await tester.pumpAndSettle();

    final toggle =
        find.widgetWithText(SwitchListTile, 'Make available to everyone');
    expect(toggle, findsNothing);
    account.grantAdmin();
    await tester.pumpAndSettle();
    expect(toggle, findsOneWidget);
    await tester.tap(toggle);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(cloud.published.single.id, remote.id);
    expect(
        scripts.scripts.where((script) => script.name == local.name).single.id,
        local.id);

    await tester.tap(find.widgetWithIcon(IconButton, Icons.tune));
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    await tester.tap(toggle);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(cloud.published, isEmpty);
    expect(scripts.customScripts.single.id, local.id);

    await tester.pumpWidget(const SizedBox());
    game.dispose();
    scripts.dispose();
    characters.dispose();
    account.dispose();
  });

  test('withdraws a publication before deleting its local script', () async {
    final scripts = ScriptService(publicRepository: cloud);
    addTearDown(scripts.dispose);
    await scripts.upsertScript(local);
    await scripts.setComplexities(
      local.id,
      storytellerComplexity: 2,
      playerComplexity: 3.5,
      makePublic: true,
      publisherId: 'publisher',
    );
    expect(cloud.published.single.playerComplexity, 3.5);
    await scripts.selectScript(local.id, gameIsRunning: false);

    cloud.failWithdrawal = true;
    await expectLater(
      scripts.removeScript(local.id, gameIsRunning: false),
      throwsA(isA<FirebaseException>()),
    );
    expect(scripts.selectedScriptId, local.id);
    expect(scripts.customScripts.single.id, local.id);

    cloud.failWithdrawal = false;
    expect(await scripts.removeScript(local.id, gameIsRunning: false), isTrue);
    expect(scripts.customScripts, isEmpty);
    expect(cloud.published, isEmpty);
    expect(scripts.selectedScriptId, ScriptService.troubleBrewingId);
  });

  test('a guest can select a public script and loses it after withdrawal',
      () async {
    final scripts = ScriptService(publicRepository: cloud);
    final game = GameStateService(scriptService: scripts);
    addTearDown(scripts.dispose);
    addTearDown(game.dispose);
    await game.ready;
    cloud.update([remote]);
    expect(scripts.customScripts, isEmpty);
    expect(scripts.scripts.map((script) => script.id), contains(remote.id));
    expect(await game.selectScript(remote.id, []), isTrue);
    expect(scripts.gameRecordSnapshot([]).isCustom, isTrue);
    await game.setChracterSelectionDone(true);

    cloud.update([]);
    await pumpEventQueue();
    expect(scripts.selectedScriptId, ScriptService.troubleBrewingId);
    expect(
        scripts.scripts.map((script) => script.id), isNot(contains(remote.id)));
    expect(game.characterSelectionDone, isFalse);
  });

  test('retains the selected public script for a resumed active game only',
      () async {
    SharedPreferences.setMockInitialValues({
      'selected_script_id': jsonEncode(remote.toJson()),
      'night_count': 2,
    });
    final scripts = ScriptService(publicRepository: cloud);
    final game = GameStateService(scriptService: scripts);
    addTearDown(scripts.dispose);
    addTearDown(game.dispose);
    await game.ready;
    cloud.update([]);

    expect(game.gameIsRunning(), isTrue);
    expect(scripts.selectedScript.roleIds, remote.roleIds);
    expect(scripts.canSelectScript(remote.id), isFalse);
    await game.endGame();
    expect(scripts.selectedScriptId, ScriptService.troubleBrewingId);
    expect(
        scripts.scripts.map((script) => script.id), isNot(contains(remote.id)));
  });
}

class _PublicScripts implements PublicScriptRepository {
  final catalog = StreamController<PublicScriptCatalog>.broadcast(sync: true);
  List<BotcScript> published = [];
  bool failWithdrawal = false;

  @override
  Stream<PublicScriptCatalog> watch() => catalog.stream;

  void update(List<BotcScript> scripts) {
    published = scripts;
    catalog.add(PublicScriptCatalog(scripts, isFromCache: false));
  }

  @override
  Future<void> publish(BotcScript script, String ownerId) async {
    final id = PublicScriptRepository.publicIdFor(script.id);
    update([
      BotcScript.fromJson({...script.toJson(), 'id': id})
    ]);
  }

  @override
  Future<void> unpublish(String localId) async {
    if (failWithdrawal) {
      throw FirebaseException(plugin: 'cloud_firestore', code: 'unavailable');
    }
    update([]);
  }
}

class _Account extends ChangeNotifier implements AccountService {
  @override
  bool isAdmin = false;

  @override
  String get userId => 'publisher';

  void grantAdmin() {
    isAdmin = true;
    notifyListeners();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

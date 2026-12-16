import 'package:blood_on_the_clocktower/l10n/app_localizations.dart';
import 'package:blood_on_the_clocktower/components/script_complexity_summary.dart';
import 'package:blood_on_the_clocktower/models/botc_script.dart';
import 'package:blood_on_the_clocktower/screens/custom_script_import_screen.dart';
import 'package:blood_on_the_clocktower/services/account_service.dart';
import 'package:blood_on_the_clocktower/services/character_service.dart';
import 'package:blood_on_the_clocktower/services/game_state_service.dart';
import 'package:blood_on_the_clocktower/services/script_service.dart';
import 'package:blood_on_the_clocktower/theme/grimoire_theme.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SelectGameset extends StatelessWidget {
  const SelectGameset({
    super.key,
    required this.disabled,
    this.scriptWidth = 180,
    this.showManagementAction = true,
    this.showSelector = true,
  });

  static const _importAction = '__import_custom_script__';
  final bool disabled;
  final double scriptWidth;
  final bool showManagementAction;
  final bool showSelector;

  Future<void> _selectScript(BuildContext context, String id) async {
    if (disabled) return;
    if (!context.read<ScriptService>().canSelectScript(id)) return;
    final gameState = context.read<GameStateService>();
    if (gameState.gameIsRunning()) {
      _showMessage(
          context, AppLocalizations.of(context)!.scriptChangeWhileRunning);
      return;
    }
    final characters = context.read<CharacterService>();
    characters.reset();
    await gameState.selectScript(id, characters.gameCharacters);
  }

  Future<void> _openImporter(BuildContext context) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const CustomScriptImportScreen()),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _showManager(BuildContext context) async {
    final strings = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: GrimoireColors.surface,
      builder: (sheetContext) => Theme(
        data: _customScriptTheme(Theme.of(context)),
        child: SafeArea(
          child: Consumer<ScriptService>(
            builder: (managerContext, scripts, _) => ListView(
              shrinkWrap: true,
              children: [
                if (scripts.canEditScript(scripts.selectedScriptId))
                  ListTile(
                    leading: const Icon(Icons.tune),
                    title: Text(strings.editComplexities),
                    subtitle: ScriptComplexitySummary(
                      scriptId: scripts.selectedScriptId,
                    ),
                    onTap: () async {
                      Navigator.of(sheetContext).pop();
                      await _showComplexityEditor(
                          context, scripts.selectedScript);
                    },
                  ),
                ListTile(
                  leading: const Icon(Icons.upload_file),
                  title: Text(strings.importScript),
                  onTap: () async {
                    Navigator.of(sheetContext).pop();
                    await _openImporter(context);
                  },
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(strings.customScripts,
                      style: Theme.of(managerContext).textTheme.titleMedium),
                ),
                if (scripts.customScripts.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(strings.noCustomScripts),
                  ),
                ...scripts.customScripts.map(
                  (script) => _CustomScriptTile(
                    script: script,
                    onEdit: () => _showComplexityEditor(managerContext, script),
                    onDelete: () => _deleteScript(managerContext, script),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _deleteScript(BuildContext context, BotcScript script) async {
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => Theme(
        data: _customScriptTheme(Theme.of(context)),
        child: AlertDialog(
          title: Text(strings.deleteScript),
          content: Text(strings.deleteScriptConfirmation(script.name)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(strings.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(strings.deleteScript),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final gameState = context.read<GameStateService>();
    if (gameState.gameIsRunning()) {
      _showMessage(context, strings.scriptChangeWhileRunning);
      return;
    }
    final characters = context.read<CharacterService>();
    final bool deleted;
    try {
      deleted = await gameState.removeCustomScript(
        script.id,
        characters.gameCharacters,
        characterService: characters,
      );
    } on FirebaseException catch (error) {
      if (context.mounted) {
        _showMessage(
            context,
            error.code == 'permission-denied'
                ? strings.scriptDeleteRequiresPublisher
                : strings.scriptSaveFailed);
      }
      return;
    } on StateError {
      if (context.mounted) _showMessage(context, strings.scriptSaveFailed);
      return;
    }
    if (!context.mounted) return;
    _showMessage(
      context,
      deleted ? strings.scriptDeleted : strings.scriptChangeWhileRunning,
    );
  }

  Future<void> _showComplexityEditor(
    BuildContext context,
    BotcScript script,
  ) async {
    final strings = AppLocalizations.of(context)!;
    final service = context.read<ScriptService>();
    var storyteller = service.storytellerComplexityFor(script.id);
    var player = service.playerComplexityFor(script.id);
    var makePublic = service.isPublished(script.id);
    var saving = false;
    String? error;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => Theme(
        data: _customScriptTheme(Theme.of(context)),
        child: StatefulBuilder(
          builder: (context, setState) {
            final hasPublicationControl =
                service.isLocalCustomScript(script.id) &&
                    context.select<AccountService?, bool>(
                        (account) => account?.isAdmin ?? false);
            return PopScope(
              canPop: !saving,
              child: AlertDialog(
                scrollable: true,
                title: Text(strings.editComplexities),
                content: SizedBox(
                  width: 360,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ScriptComplexityEditorField(
                        asset:
                            'assets/ui/script_meta/storyteller_complexity.png',
                        label: strings.storytellerComplexity,
                        value: storyteller,
                        onChanged: (value) {
                          if (!saving) setState(() => storyteller = value);
                        },
                      ),
                      ScriptComplexityEditorField(
                        asset: 'assets/ui/script_meta/player_complexity.png',
                        label: strings.playerComplexity,
                        value: player,
                        onChanged: (value) {
                          if (!saving) setState(() => player = value);
                        },
                      ),
                      if (hasPublicationControl)
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(strings.scriptMakePublic),
                          value: makePublic,
                          onChanged: saving
                              ? null
                              : (value) => setState(() => makePublic = value),
                        ),
                      if (saving) const LinearProgressIndicator(),
                      if (error != null) Text(error!),
                    ],
                  ),
                ),
                actions: [
                  if (service.hasComplexityOverride(script.id))
                    TextButton(
                      onPressed: saving
                          ? null
                          : () async {
                              await service.resetComplexities(script.id);
                              if (dialogContext.mounted) {
                                Navigator.of(dialogContext).pop();
                              }
                            },
                      child: Text(strings.resetComplexities),
                    ),
                  TextButton(
                    onPressed:
                        saving ? null : () => Navigator.of(dialogContext).pop(),
                    child: Text(strings.cancel),
                  ),
                  TextButton(
                    onPressed: saving
                        ? null
                        : () async {
                            final publisherId =
                                context.read<AccountService?>()?.userId;
                            setState(() {
                              saving = true;
                              error = null;
                            });
                            try {
                              await service.setComplexities(
                                script.id,
                                storytellerComplexity: storyteller,
                                playerComplexity: player,
                                makePublic:
                                    hasPublicationControl ? makePublic : null,
                                publisherId: publisherId,
                              );
                            } catch (_) {
                              if (context.mounted) {
                                setState(() {
                                  saving = false;
                                  error = strings.scriptSaveFailed;
                                });
                              }
                              return;
                            }
                            if (dialogContext.mounted) {
                              Navigator.of(dialogContext).pop();
                            }
                          },
                    child: Text(strings.save),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scripts = context.watch<ScriptService>();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showSelector)
          SizedBox(
            width: scriptWidth,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                dropdownColor: GrimoireColors.surface,
                iconEnabledColor: GrimoireColors.antiqueGold,
                value: scripts.selectedScriptId,
                onChanged: disabled
                    ? null
                    : (id) async {
                        if (id == null) return;
                        if (id == _importAction) {
                          await _openImporter(context);
                          return;
                        }
                        await _selectScript(context, id);
                      },
                items: [
                  ...scripts.scripts.map(
                    (script) => _scriptItem(
                      script,
                      disabled,
                      scriptWidth,
                      selectable: script.id != scripts.selectedScriptId ||
                          !scripts.selectedPublicScriptWasRemoved,
                    ),
                  ),
                  DropdownMenuItem<String>(
                    value: _importAction,
                    child: SizedBox(
                      width: scriptWidth,
                      child: Row(
                        children: [
                          Icon(Icons.upload_file,
                              color: disabled
                                  ? GrimoireColors.disabled
                                  : GrimoireColors.ivory),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              AppLocalizations.of(context)!.importScript,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: disabled
                                    ? GrimoireColors.disabled
                                    : GrimoireColors.ivory,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (showManagementAction)
          IconButton(
            tooltip: AppLocalizations.of(context)!.manageScripts,
            color:
                disabled ? GrimoireColors.disabled : GrimoireColors.antiqueGold,
            onPressed: disabled ? null : () => _showManager(context),
            icon: const Icon(Icons.more_vert),
          ),
      ],
    );
  }

  DropdownMenuItem<String> _scriptItem(
    BotcScript script,
    bool disabled,
    double width, {
    required bool selectable,
  }) {
    return DropdownMenuItem<String>(
      value: script.id,
      enabled: selectable,
      child: SizedBox(
        width: width,
        child: Text(
          script.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: disabled ? GrimoireColors.disabled : GrimoireColors.ivory,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

ThemeData _customScriptTheme(ThemeData base) {
  final colorScheme = base.colorScheme.copyWith(
    brightness: Brightness.dark,
    primary: GrimoireColors.antiqueGold,
    onPrimary: GrimoireColors.background,
    surface: GrimoireColors.surface,
    onSurface: GrimoireColors.ivory,
  );
  return withScriptComplexityEditorTheme(base.copyWith(
    colorScheme: colorScheme,
    textTheme: base.textTheme.apply(
      bodyColor: GrimoireColors.ivory,
      displayColor: GrimoireColors.ivory,
    ),
    bottomSheetTheme: base.bottomSheetTheme.copyWith(
      backgroundColor: GrimoireColors.surface,
      surfaceTintColor: Colors.transparent,
    ),
    dialogTheme: base.dialogTheme.copyWith(
      backgroundColor: GrimoireColors.surface,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: const TextStyle(
        color: GrimoireColors.ivory,
        fontFamily: GrimoireTheme.headingFont,
        fontSize: 26,
        fontWeight: FontWeight.w600,
      ),
      contentTextStyle: const TextStyle(color: GrimoireColors.ivory),
    ),
    dividerColor: GrimoireColors.antiqueGold.withValues(alpha: 0.24),
    listTileTheme: const ListTileThemeData(
      textColor: GrimoireColors.ivory,
      iconColor: GrimoireColors.ivory,
      titleTextStyle: TextStyle(color: GrimoireColors.ivory),
      subtitleTextStyle: TextStyle(color: GrimoireColors.secondaryText),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: GrimoireColors.antiqueGold),
    ),
  ));
}

class _CustomScriptTile extends StatelessWidget {
  const _CustomScriptTile({
    required this.script,
    required this.onEdit,
    required this.onDelete,
  });

  final BotcScript script;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return ListTile(
      title: Text(script.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text([
            if (script.author != null) strings.scriptAuthor(script.author!),
            strings.scriptRoleCount(script.roleIds.length),
          ].join(' · ')),
          ScriptComplexitySummary(scriptId: script.id, iconSize: 22),
        ],
      ),
      trailing: Wrap(
        children: [
          IconButton(
            tooltip: strings.editComplexities,
            icon: const Icon(Icons.tune),
            onPressed: onEdit,
          ),
          IconButton(
            tooltip: strings.deleteScript,
            icon: const Icon(Icons.delete_outline),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

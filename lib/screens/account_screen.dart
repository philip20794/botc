import 'package:blood_on_the_clocktower/components/app_background.dart';
import 'package:blood_on_the_clocktower/components/grimoire_ui.dart';
import 'package:blood_on_the_clocktower/l10n/app_localizations.dart';
import 'package:blood_on_the_clocktower/services/account_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _register = false;
  bool _busy = false;
  String? _errorCode;

  Future<void> _submit(AccountService account) async {
    if (_busy || !_form.currentState!.validate()) return;
    await _run(() async {
      if (_register) {
        await account.register(_email.text.trim(), _password.text);
      } else {
        await account.signIn(_email.text.trim(), _password.text);
      }
      if (mounted) {
        TextInput.finishAutofillContext();
        _password.clear();
      }
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _errorCode = null;
    });
    try {
      await action();
    } on FirebaseAuthException catch (error) {
      if (mounted) setState(() => _errorCode = error.code);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _errorText(AppLocalizations strings) => switch (_errorCode) {
        'invalid-email' => strings.accountInvalidEmail,
        'weak-password' => strings.accountWeakPassword,
        'email-already-in-use' => strings.accountEmailInUse,
        'invalid-credential' ||
        'user-not-found' ||
        'wrong-password' =>
          strings.accountInvalidCredentials,
        'network-request-failed' => strings.accountNetworkError,
        _ => strings.accountActionFailed,
      };

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final account = context.watch<AccountService>();
    final signedIn = account.userId != null;
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(strings.account)),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            GrimoirePanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!account.initialized)
                    const LinearProgressIndicator()
                  else if (signedIn) ...[
                    Text(account.email ?? strings.accountSignedIn,
                        style: Theme.of(context).textTheme.titleMedium),
                    if (account.profileError) ...[
                      const SizedBox(height: 8),
                      Text(strings.accountProfileFailed),
                      TextButton(
                        onPressed: _busy ? null : account.retryProfile,
                        child: Text(strings.accountRetry),
                      ),
                    ] else if (!account.profileReady) ...[
                      const SizedBox(height: 12),
                      const LinearProgressIndicator(),
                    ] else if (account.isAdmin) ...[
                      const SizedBox(height: 8),
                      Text(strings.accountAdmin),
                    ],
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: _busy ? null : () => _run(account.signOut),
                      child: Text(strings.accountSignOut),
                    ),
                  ] else
                    AutofillGroup(
                      child: Form(
                        key: _form,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextFormField(
                              controller: _email,
                              enabled: !_busy,
                              decoration: InputDecoration(
                                  labelText: strings.accountEmail),
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.email],
                              autocorrect: false,
                              validator: (value) =>
                                  (value ?? '').trim().contains('@')
                                      ? null
                                      : strings.accountInvalidEmail,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _password,
                              enabled: !_busy,
                              decoration: InputDecoration(
                                  labelText: strings.accountPassword),
                              obscureText: true,
                              enableSuggestions: false,
                              autocorrect: false,
                              autofillHints: [
                                _register
                                    ? AutofillHints.newPassword
                                    : AutofillHints.password,
                              ],
                              onFieldSubmitted: (_) => _submit(account),
                              validator: (value) {
                                if (value == null || value.isEmpty)
                                  return strings.accountPasswordRequired;
                                if (_register && value.length < 6)
                                  return strings.accountWeakPassword;
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            FilledButton(
                              onPressed: _busy ? null : () => _submit(account),
                              child: Text(_register
                                  ? strings.accountRegister
                                  : strings.accountSignIn),
                            ),
                            TextButton(
                              onPressed: _busy
                                  ? null
                                  : () {
                                      _form.currentState?.clearError();
                                      setState(() {
                                        _register = !_register;
                                        _errorCode = null;
                                      });
                                    },
                              child: Text(_register
                                  ? strings.accountSignIn
                                  : strings.accountRegister),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (_busy) const LinearProgressIndicator(),
                  if (_errorCode != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        _errorText(strings),
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }
}

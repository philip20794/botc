import 'dart:convert';

import 'package:blood_on_the_clocktower/models/botc_script.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';

class PublicScriptCatalog {
  const PublicScriptCatalog(this.scripts, {required this.isFromCache});

  final List<BotcScript> scripts;
  final bool isFromCache;
}

class PublicScriptRepository {
  PublicScriptRepository(this._firestore);

  final FirebaseFirestore _firestore;
  CollectionReference<Map<String, dynamic>> get _scripts =>
      _firestore.collection('publicScripts');

  static const idPrefix = 'published:';

  static String publicIdFor(String localId) =>
      '$idPrefix${sha256.convert(utf8.encode(localId))}';

  Stream<PublicScriptCatalog> watch() =>
      _scripts.snapshots(includeMetadataChanges: true).map((snapshot) {
        final scripts = <BotcScript>[];
        for (final document in snapshot.docs) {
          try {
            scripts.add(BotcScript.fromJson({
              ...document.data(),
              'id': '$idPrefix${document.id}',
            }));
          } on FormatException {
            // A malformed document must not hide the rest of the catalog.
          } on TypeError {
            continue;
          } on ArgumentError {
            continue;
          }
        }
        scripts.sort(
            (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
        return PublicScriptCatalog(scripts,
            isFromCache: snapshot.metadata.isFromCache);
      });

  DocumentReference<Map<String, dynamic>> _documentFor(String localId) =>
      _scripts.doc(publicIdFor(localId).substring(idPrefix.length));

  Future<void> publish(BotcScript script, String ownerId) =>
      _firestore.runTransaction((transaction) async {
        final document = _documentFor(script.id);
        await transaction.get(document);
        final fields = script.toJson()..remove('id');
        // Confirm publication only after Firestore accepts the change.
        transaction.set(document, {...fields, 'ownerId': ownerId});
      });

  Future<void> unpublish(String localId) =>
      _firestore.runTransaction((transaction) async {
        final document = _documentFor(localId);
        if ((await transaction.get(document)).exists) {
          transaction.delete(document);
        }
      });
}

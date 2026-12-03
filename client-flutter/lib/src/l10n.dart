import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';

export '../l10n/app_localizations.dart';

/// The strings of the application in the language in use, reachable without a BuildContext (log lines, menu bar,
/// notifications, messages written into the terminal). Updated by [resolveUserLocale] (the MaterialApp calls it when
/// the system languages change).
AppLocalizations _current = lookupAppLocalizations(const Locale('en'));
AppLocalizations get tr => _current;

// English spoken outside the USA and Canada: British spelling (colour, licence)
const _britishEnglish = {'GB', 'IE', 'NZ', 'ZA', 'IN', 'SG', 'HK', 'MT', 'NG', 'KE', 'PK', 'PH'};

Locale? _match(Locale w, Set<String> supported) {
  bool has(String s) => supported.contains(s);
  final l = w.languageCode == 'iw' ? 'he' : w.languageCode == 'in' ? 'id' : (w.languageCode == 'no' || w.languageCode == 'nn') ? 'nb' : w.languageCode;
  final c = w.countryCode ?? '';
  var script = w.scriptCode ?? '';
  if (l == 'zh') {
    if (script.isEmpty) script = const {'TW', 'HK', 'MO'}.contains(c) ? 'Hant' : 'Hans';
    return Locale.fromSubtags(languageCode: 'zh', scriptCode: script == 'Hant' ? 'Hant' : 'Hans');
  }
  if (c.isNotEmpty && has('${l}_$c')) return Locale(l, c);
  if (l == 'en' && c.isNotEmpty && !has('en_$c')) return _britishEnglish.contains(c) ? const Locale('en', 'GB') : const Locale('en');
  if (l == 'es' && c.isNotEmpty && c != 'ES') return const Locale('es', 'MX'); // Latin America
  if (l == 'fr' && c == 'CA') return const Locale('fr', 'CA');
  if (has(l)) return Locale(l);
  return null;
}

/// The supported locale for the system's preferred languages (English when none is supported), and the active language.
Locale resolveUserLocale(List<Locale>? preferred) {
  final supported = AppLocalizations.supportedLocales.map((l) => l.toString()).toSet();
  var list = preferred ?? PlatformDispatcher.instance.locales;
  // development: VOD_LOCALE=ja or zh_Hant or es_MX forces the language
  final forced = kDebugMode ? Platform.environment['VOD_LOCALE'] : null;
  if (forced != null && forced.isNotEmpty) {
    final p = forced.split(RegExp('[_-]'));
    list = [Locale.fromSubtags(languageCode: p[0], scriptCode: p.length > 1 && p[1].length == 4 ? p[1] : null, countryCode: p.length > 1 && p.last.length == 2 ? p.last : null)];
  }
  Locale result = const Locale('en');
  for (final w in list) {
    final m = _match(w, supported);
    if (m != null) {
      result = m;
      break;
    }
  }
  _current = lookupAppLocalizations(result);
  return result;
}

/// The decimal separator of the language in use (the numbers shown are made with "." then adapted).
String get decimalSeparator {
  try {
    return NumberFormat.decimalPattern(_current.localeName).symbols.DECIMAL_SEP;
  } catch (_) {
    return '.';
  }
}

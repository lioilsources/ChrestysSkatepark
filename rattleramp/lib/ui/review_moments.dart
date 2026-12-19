import 'package:flutter/foundation.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/ride_sim.dart';

/// The review prompt of ol1n_liveops: one set of rules for every ol1n app
/// (active days, core actions, cooldowns, yearly limit). The app only reports
/// what happened; the package decides whether the system dialog is asked for,
/// and the store decides whether it shows. No own star dialog, no "Do you
/// like the app?" question, no button that asks for it.

/// `version` of `pubspec.yaml`; `test/review_prompt_test.dart` keeps them equal.
const kAppVersion = '1.0.0';

/// The numeric App Store id (`apple_id` in StoreMetrics `apps.yaml`); null
/// until the app is on the App Store.
const String? kAppStoreId = null;

/// Whether "Rate the app" has a store page to open: iOS needs the id.
bool get canOpenStorePage => !kIsWeb && (kAppStoreId != null || defaultTargetPlatform == TargetPlatform.android);

/// The review rules' few values in SharedPreferences, the only thing the app
/// keeps on the device.
class PrefsLiveOpsStore implements LiveOpsStore {
  PrefsLiveOpsStore(this._prefs);
  final SharedPreferences _prefs;

  @override
  Future<String?> read(String key) async => _prefs.getString(key);

  @override
  Future<void> write(String key, String value) => _prefs.setString(key, value);

  @override
  Future<void> remove(String key) => _prefs.remove(key);
}

/// Starts the rules. Nothing leaves the device: no statistics, so no meter.
Future<void> startReviewPrompt() async {
  if (kIsWeb) return; // no store to rate in
  await Ol1nLiveOps.init(
    LiveOpsConfig(
      app: 'skatepark',
      appVersion: kAppVersion,
      appStoreId: kAppStoreId,
      store: PrefsLiveOpsStore(await SharedPreferences.getInstance()),
    ),
  );
}

/// The ride is over and its card is on screen. Landing a trick counts, only a
/// ride without a bail may ask for a review, a bail holds the prompt back.
void reviewAfterRide({required int landed, required BailReason? bailReason}) {
  if (landed > 0) Ol1nLiveOps.coreAction('ride_finished');
  if (bailReason != null) {
    Ol1nLiveOps.review.negativeSignal('bail');
  } else if (landed > 0) {
    Ol1nLiveOps.review.happyMoment('clean_ride');
  }
}

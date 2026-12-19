import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:rattleramp/core/ride_sim.dart';
import 'package:rattleramp/ui/review_moments.dart';

class _Platform implements ReviewPlatform {
  int asked = 0;
  int storePage = 0;

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<void> requestReview() async => asked++;

  @override
  Future<void> openStoreListing({String? appStoreId}) async => storePage++;
}

/// The app reports its success; ol1n_liveops decides (its rules are tested
/// there). Here: a clean ride after enough use asks once, a bail does not ask.
void main() {
  final start = DateTime(2026, 12, 19, 10);
  late DateTime now;
  late _Platform platform;
  late List<String> metered;

  setUp(() async {
    Ol1nLiveOps.resetForTest();
    now = start;
    platform = _Platform();
    metered = [];
    final today = liveOpsDay(start);
    await Ol1nLiveOps.init(
      LiveOpsConfig(
        app: 'test',
        appVersion: '1.0.0',
        store: MemoryLiveOpsStore({
          LiveOpsReview.kInstallDay: '${today - 10}',
          LiveOpsReview.kActiveDays: '5',
          LiveOpsReview.kLastActiveDay: '${today - 1}',
          LiveOpsReview.kCoreActions: '4',
          LiveOpsReview.kVersion: '1.0.0',
          LiveOpsReview.kVersionDays: '3',
        }),
        meter: (event, _) => metered.add(event),
      ),
      clock: () => now,
      platform: platform,
      reviewDelay: Duration.zero,
      observeLifecycle: false,
    );
    now = start.add(const Duration(minutes: 2));
  });

  tearDown(Ol1nLiveOps.resetForTest);

  Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 20));

  test('a clean ride asks the store for the review dialog', () async {
    reviewAfterRide(landed: 3, bailReason: null);
    await settle();
    expect(platform.asked, 1);
    expect(metered, ['core_action', 'review_requested']);
  });

  test('a bail does not ask and does not mute a later clean ride', () async {
    reviewAfterRide(landed: 3, bailReason: BailReason.timingMiss);
    await settle();
    expect(platform.asked, 0);
    expect(metered, ['core_action']);

    reviewAfterRide(landed: 3, bailReason: null);
    await settle();
    expect(platform.asked, 1);
  });

  test('a ride without a trick is not a success', () async {
    reviewAfterRide(landed: 0, bailReason: null);
    await settle();
    expect(metered, isEmpty);
  });

  test('kAppVersion matches pubspec.yaml', () {
    final version = RegExp(
      r'^version: ([\d.]+)',
      multiLine: true,
    ).firstMatch(File('pubspec.yaml').readAsStringSync())!.group(1);
    expect(kAppVersion, version);
  });
}

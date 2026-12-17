import '../../data/key_value_store.dart';

class OnboardingStore {
  const OnboardingStore(this._store);

  static const _key = "onboarding_seen";

  final KeyValueStore _store;

  bool get isSeen => _store.getBool(_key) ?? false;

  Future<void> markSeen() => _store.setBool(_key, true);
}

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProviderLogger extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderBase provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    String providerName = "${provider.name ?? provider.runtimeType}";
    debugPrint('''
{
  "provider": "$providerName",
  "newValue": "$newValue"
}''');
  }

  @override
  void didDisposeProvider(ProviderBase provider, ProviderContainer container) {
    debugPrint('''
{
  didDisposeProvider:
  "provider": "${provider.name ?? provider.runtimeType}"
}''');
  }

  @override
  void providerDidFail(ProviderBase provider, Object error, StackTrace stackTrace, ProviderContainer container) {
    debugPrint('''
{
  providerDidFail:
  "provider": "${provider.name ?? provider.runtimeType}"
}''');
  }

  @override
  void didAddProvider(ProviderBase provider, Object? value, ProviderContainer container) {
    debugPrint('''
{
  didAddProvider:
  "provider": "${provider.name ?? provider.runtimeType}"
}''');
  }
}

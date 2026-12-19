// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_book_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(bills)
final billsProvider = BillsProvider._();

final class BillsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bill>>,
          List<Bill>,
          FutureOr<List<Bill>>
        >
    with $FutureModifier<List<Bill>>, $FutureProvider<List<Bill>> {
  BillsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billsHash();

  @$internal
  @override
  $FutureProviderElement<List<Bill>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Bill>> create(Ref ref) {
    return bills(ref);
  }
}

String _$billsHash() => r'e1249969906b67ce4ebcef62c4fcd654817f71d5';

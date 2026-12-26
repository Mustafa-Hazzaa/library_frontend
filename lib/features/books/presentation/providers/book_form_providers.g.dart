// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_form_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authors)
final authorsProvider = AuthorsProvider._();

final class AuthorsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Author>>,
          List<Author>,
          FutureOr<List<Author>>
        >
    with $FutureModifier<List<Author>>, $FutureProvider<List<Author>> {
  AuthorsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authorsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authorsHash();

  @$internal
  @override
  $FutureProviderElement<List<Author>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Author>> create(Ref ref) {
    return authors(ref);
  }
}

String _$authorsHash() => r'70f10ab47754910e7a1cc1ae194ab2d5bc4c9f05';

@ProviderFor(bookForEdit)
final bookForEditProvider = BookForEditFamily._();

final class BookForEditProvider
    extends
        $FunctionalProvider<
          AsyncValue<BookInput>,
          BookInput,
          FutureOr<BookInput>
        >
    with $FutureModifier<BookInput>, $FutureProvider<BookInput> {
  BookForEditProvider._({
    required BookForEditFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'bookForEditProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookForEditHash();

  @override
  String toString() {
    return r'bookForEditProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<BookInput> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<BookInput> create(Ref ref) {
    final argument = this.argument as int;
    return bookForEdit(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BookForEditProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookForEditHash() => r'15fc83207e80cf92ca853212d2ede97a4c13de1b';

final class BookForEditFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<BookInput>, int> {
  BookForEditFamily._()
    : super(
        retry: null,
        name: r'bookForEditProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BookForEditProvider call(int id) =>
      BookForEditProvider._(argument: id, from: this);

  @override
  String toString() => r'bookForEditProvider';
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_screen_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HomeScreenStore on HomeScreenStoreBase, Store {
  late final _$searchQueryAtom =
      Atom(name: 'HomeScreenStoreBase.searchQuery', context: context);

  @override
  String get searchQuery {
    _$searchQueryAtom.reportRead();
    return super.searchQuery;
  }

  @override
  set searchQuery(String value) {
    _$searchQueryAtom.reportWrite(value, super.searchQuery, () {
      super.searchQuery = value;
    });
  }

  late final _$unsplashPhotosStateAtom =
      Atom(name: 'HomeScreenStoreBase.unsplashPhotosState', context: context);

  @override
  NetworkState get unsplashPhotosState {
    _$unsplashPhotosStateAtom.reportRead();
    return super.unsplashPhotosState;
  }

  @override
  set unsplashPhotosState(NetworkState value) {
    _$unsplashPhotosStateAtom.reportWrite(value, super.unsplashPhotosState, () {
      super.unsplashPhotosState = value;
    });
  }

  late final _$paginatedStateAtom =
      Atom(name: 'HomeScreenStoreBase.paginatedState', context: context);

  @override
  NetworkState get paginatedState {
    _$paginatedStateAtom.reportRead();
    return super.paginatedState;
  }

  @override
  set paginatedState(NetworkState value) {
    _$paginatedStateAtom.reportWrite(value, super.paginatedState, () {
      super.paginatedState = value;
    });
  }

  late final _$photosAtom =
      Atom(name: 'HomeScreenStoreBase.photos', context: context);

  @override
  ObservableList<CreateSessionDm> get photos {
    _$photosAtom.reportRead();
    return super.photos;
  }

  @override
  set photos(ObservableList<CreateSessionDm> value) {
    _$photosAtom.reportWrite(value, super.photos, () {
      super.photos = value;
    });
  }

  @override
  String toString() {
    return '''
searchQuery: ${searchQuery},
unsplashPhotosState: ${unsplashPhotosState},
paginatedState: ${paginatedState},
photos: ${photos}
    ''';
  }
}

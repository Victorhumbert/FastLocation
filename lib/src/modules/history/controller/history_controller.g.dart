// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HistoryController on _HistoryController, Store {
  Computed<bool>? _$hasAddressesComputed;

  @override
  bool get hasAddresses =>
      (_$hasAddressesComputed ??= Computed<bool>(() => super.hasAddresses,
              name: '_HistoryController.hasAddresses'))
          .value;
  Computed<bool>? _$hasFilteredAddressesComputed;

  @override
  bool get hasFilteredAddresses => (_$hasFilteredAddressesComputed ??=
          Computed<bool>(() => super.hasFilteredAddresses,
              name: '_HistoryController.hasFilteredAddresses'))
      .value;
  Computed<int>? _$totalAddressesComputed;

  @override
  int get totalAddresses =>
      (_$totalAddressesComputed ??= Computed<int>(() => super.totalAddresses,
              name: '_HistoryController.totalAddresses'))
          .value;
  Computed<int>? _$filteredCountComputed;

  @override
  int get filteredCount =>
      (_$filteredCountComputed ??= Computed<int>(() => super.filteredCount,
              name: '_HistoryController.filteredCount'))
          .value;

  late final _$isLoadingAtom =
      Atom(name: '_HistoryController.isLoading', context: context);

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom =
      Atom(name: '_HistoryController.errorMessage', context: context);

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$addressesAtom =
      Atom(name: '_HistoryController.addresses', context: context);

  @override
  ObservableList<AddressModel> get addresses {
    _$addressesAtom.reportRead();
    return super.addresses;
  }

  @override
  set addresses(ObservableList<AddressModel> value) {
    _$addressesAtom.reportWrite(value, super.addresses, () {
      super.addresses = value;
    });
  }

  late final _$searchQueryAtom =
      Atom(name: '_HistoryController.searchQuery', context: context);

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

  late final _$filteredAddressesAtom =
      Atom(name: '_HistoryController.filteredAddresses', context: context);

  @override
  ObservableList<AddressModel> get filteredAddresses {
    _$filteredAddressesAtom.reportRead();
    return super.filteredAddresses;
  }

  @override
  set filteredAddresses(ObservableList<AddressModel> value) {
    _$filteredAddressesAtom.reportWrite(value, super.filteredAddresses, () {
      super.filteredAddresses = value;
    });
  }

  late final _$loadAddressesAsyncAction =
      AsyncAction('_HistoryController.loadAddresses', context: context);

  @override
  Future<void> loadAddresses() {
    return _$loadAddressesAsyncAction.run(() => super.loadAddresses());
  }

  late final _$deleteAddressAsyncAction =
      AsyncAction('_HistoryController.deleteAddress', context: context);

  @override
  Future<void> deleteAddress(AddressModel address) {
    return _$deleteAddressAsyncAction.run(() => super.deleteAddress(address));
  }

  late final _$clearAllAddressesAsyncAction =
      AsyncAction('_HistoryController.clearAllAddresses', context: context);

  @override
  Future<void> clearAllAddresses() {
    return _$clearAllAddressesAsyncAction.run(() => super.clearAllAddresses());
  }

  late final _$_HistoryControllerActionController =
      ActionController(name: '_HistoryController', context: context);

  @override
  void setSearchQuery(String query) {
    final _$actionInfo = _$_HistoryControllerActionController.startAction(
        name: '_HistoryController.setSearchQuery');
    try {
      return super.setSearchQuery(query);
    } finally {
      _$_HistoryControllerActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _filterAddresses() {
    final _$actionInfo = _$_HistoryControllerActionController.startAction(
        name: '_HistoryController._filterAddresses');
    try {
      return super._filterAddresses();
    } finally {
      _$_HistoryControllerActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearError() {
    final _$actionInfo = _$_HistoryControllerActionController.startAction(
        name: '_HistoryController.clearError');
    try {
      return super.clearError();
    } finally {
      _$_HistoryControllerActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
errorMessage: ${errorMessage},
addresses: ${addresses},
searchQuery: ${searchQuery},
filteredAddresses: ${filteredAddresses},
hasAddresses: ${hasAddresses},
hasFilteredAddresses: ${hasFilteredAddresses},
totalAddresses: ${totalAddresses},
filteredCount: ${filteredCount}
    ''';
  }
}

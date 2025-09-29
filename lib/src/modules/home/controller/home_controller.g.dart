// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HomeController on _HomeController, Store {
  Computed<bool>? _$hasCurrentAddressComputed;

  @override
  bool get hasCurrentAddress => (_$hasCurrentAddressComputed ??= Computed<bool>(
          () => super.hasCurrentAddress,
          name: '_HomeController.hasCurrentAddress'))
      .value;
  Computed<bool>? _$hasLastAddressComputed;

  @override
  bool get hasLastAddress =>
      (_$hasLastAddressComputed ??= Computed<bool>(() => super.hasLastAddress,
              name: '_HomeController.hasLastAddress'))
          .value;
  Computed<String>? _$formattedCepInputComputed;

  @override
  String get formattedCepInput => (_$formattedCepInputComputed ??=
          Computed<String>(() => super.formattedCepInput,
              name: '_HomeController.formattedCepInput'))
      .value;

  late final _$isLoadingAtom =
      Atom(name: '_HomeController.isLoading', context: context);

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
      Atom(name: '_HomeController.errorMessage', context: context);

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

  late final _$currentAddressAtom =
      Atom(name: '_HomeController.currentAddress', context: context);

  @override
  AddressModel? get currentAddress {
    _$currentAddressAtom.reportRead();
    return super.currentAddress;
  }

  @override
  set currentAddress(AddressModel? value) {
    _$currentAddressAtom.reportWrite(value, super.currentAddress, () {
      super.currentAddress = value;
    });
  }

  late final _$lastAddressAtom =
      Atom(name: '_HomeController.lastAddress', context: context);

  @override
  AddressModel? get lastAddress {
    _$lastAddressAtom.reportRead();
    return super.lastAddress;
  }

  @override
  set lastAddress(AddressModel? value) {
    _$lastAddressAtom.reportWrite(value, super.lastAddress, () {
      super.lastAddress = value;
    });
  }

  late final _$cepInputAtom =
      Atom(name: '_HomeController.cepInput', context: context);

  @override
  String get cepInput {
    _$cepInputAtom.reportRead();
    return super.cepInput;
  }

  @override
  set cepInput(String value) {
    _$cepInputAtom.reportWrite(value, super.cepInput, () {
      super.cepInput = value;
    });
  }

  late final _$consultAddressByCepAsyncAction =
      AsyncAction('_HomeController.consultAddressByCep', context: context);

  @override
  Future<void> consultAddressByCep() {
    return _$consultAddressByCepAsyncAction
        .run(() => super.consultAddressByCep());
  }

  late final _$_loadLastAddressAsyncAction =
      AsyncAction('_HomeController._loadLastAddress', context: context);

  @override
  Future<void> _loadLastAddress() {
    return _$_loadLastAddressAsyncAction.run(() => super._loadLastAddress());
  }

  late final _$_HomeControllerActionController =
      ActionController(name: '_HomeController', context: context);

  @override
  void setCepInput(String value) {
    final _$actionInfo = _$_HomeControllerActionController.startAction(
        name: '_HomeController.setCepInput');
    try {
      return super.setCepInput(value);
    } finally {
      _$_HomeControllerActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearError() {
    final _$actionInfo = _$_HomeControllerActionController.startAction(
        name: '_HomeController.clearError');
    try {
      return super.clearError();
    } finally {
      _$_HomeControllerActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearCurrentAddress() {
    final _$actionInfo = _$_HomeControllerActionController.startAction(
        name: '_HomeController.clearCurrentAddress');
    try {
      return super.clearCurrentAddress();
    } finally {
      _$_HomeControllerActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
errorMessage: ${errorMessage},
currentAddress: ${currentAddress},
lastAddress: ${lastAddress},
cepInput: ${cepInput},
hasCurrentAddress: ${hasCurrentAddress},
hasLastAddress: ${hasLastAddress},
formattedCepInput: ${formattedCepInput}
    ''';
  }
}

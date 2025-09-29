import 'package:mobx/mobx.dart';
import '../model/address_model.dart';
import '../service/address_service.dart';
import '../repositories/external_address_repository.dart';
import '../repositories/local_address_repository.dart';

part 'home_controller.g.dart';

class HomeController = _HomeController with _$HomeController;

abstract class _HomeController with Store {
  late final AddressService _addressService;

  _HomeController() {
    _addressService = AddressService(
      ExternalAddressRepository(),
      LocalAddressRepository(),
    );
    _loadLastAddress();
  }

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  AddressModel? currentAddress;

  @observable
  AddressModel? lastAddress;

  @observable
  String cepInput = '';

  @action
  void setCepInput(String value) {
    cepInput = value;
    clearError();
  }

  @action
  void clearError() {
    errorMessage = null;
  }

  @action
  Future<void> consultAddressByCep() async {
    if (cepInput.trim().isEmpty) {
      errorMessage = 'Digite um CEP para consultar';
      return;
    }

    if (!_addressService.isValidCep(cepInput)) {
      errorMessage = 'CEP deve conter 8 dígitos';
      return;
    }

    isLoading = true;
    errorMessage = null;

    try {
      final address = await _addressService.consultAddressByCep(cepInput);
      currentAddress = address;
      lastAddress = address;
      cepInput = '';
    } catch (e) {
      errorMessage = e.toString();
      currentAddress = null;
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> _loadLastAddress() async {
    try {
      lastAddress = await _addressService.getLastConsultedAddress();
    } catch (e) {
      // Erro silencioso ao carregar último endereço
    }
  }

  @action
  void clearCurrentAddress() {
    currentAddress = null;
    cepInput = '';
    clearError();
  }

  @computed
  bool get hasCurrentAddress => currentAddress != null;

  @computed
  bool get hasLastAddress => lastAddress != null;

  @computed
  String get formattedCepInput => _addressService.formatCep(cepInput);

  String get fullCurrentAddress {
    return currentAddress?.fullAddress ?? '';
  }

  String get fullLastAddress {
    return lastAddress?.fullAddress ?? '';
  }
}
import 'package:mobx/mobx.dart';
import '../../home/model/address_model.dart';
import '../../home/service/address_service.dart';
import '../../home/repositories/external_address_repository.dart';
import '../../home/repositories/local_address_repository.dart';

part 'history_controller.g.dart';

class HistoryController = _HistoryController with _$HistoryController;

abstract class _HistoryController with Store {
  late final AddressService _addressService;

  _HistoryController() {
    _addressService = AddressService(
      ExternalAddressRepository(),
      LocalAddressRepository(),
    );
    loadAddresses();
  }

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  ObservableList<AddressModel> addresses = ObservableList<AddressModel>();

  @observable
  String searchQuery = '';

  @observable
  ObservableList<AddressModel> filteredAddresses = ObservableList<AddressModel>();

  @action
  void setSearchQuery(String query) {
    searchQuery = query;
    _filterAddresses();
  }

  @action
  Future<void> loadAddresses() async {
    isLoading = true;
    errorMessage = null;

    try {
      final addressList = await _addressService.getAddressHistory();
      addresses.clear();
      addresses.addAll(addressList);
      _filterAddresses();
    } catch (e) {
      errorMessage = 'Erro ao carregar histórico: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> deleteAddress(AddressModel address) async {
    try {
      await _addressService.deleteAddressFromHistory(address.cep);
      addresses.remove(address);
      _filterAddresses();
    } catch (e) {
      errorMessage = 'Erro ao excluir endereço: $e';
    }
  }

  @action
  Future<void> clearAllAddresses() async {
    try {
      await _addressService.clearHistory();
      addresses.clear();
      filteredAddresses.clear();
    } catch (e) {
      errorMessage = 'Erro ao limpar histórico: $e';
    }
  }

  @action
  void _filterAddresses() {
    if (searchQuery.isEmpty) {
      filteredAddresses.clear();
      filteredAddresses.addAll(addresses);
    } else {
      final query = searchQuery.toLowerCase();
      final filtered = addresses.where((address) {
        return address.cep.contains(searchQuery) ||
            address.logradouro.toLowerCase().contains(query) ||
            address.bairro.toLowerCase().contains(query) ||
            address.localidade.toLowerCase().contains(query) ||
            address.uf.toLowerCase().contains(query);
      }).toList();
      
      filteredAddresses.clear();
      filteredAddresses.addAll(filtered);
    }
  }

  @action
  void clearError() {
    errorMessage = null;
  }

  @computed
  bool get hasAddresses => addresses.isNotEmpty;

  @computed
  bool get hasFilteredAddresses => filteredAddresses.isNotEmpty;

  @computed
  int get totalAddresses => addresses.length;

  @computed
  int get filteredCount => filteredAddresses.length;
}
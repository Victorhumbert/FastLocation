import '../model/address_model.dart';
import '../repositories/external_address_repository.dart';
import '../repositories/local_address_repository.dart';

class AddressService {
  final ExternalAddressRepository _externalRepository;
  final LocalAddressRepository _localRepository;

  AddressService(this._externalRepository, this._localRepository);

  Future<AddressModel> consultAddressByCep(String cep) async {
    try {
      // Busca o endereço na API externa
      final address = await _externalRepository.getAddressByCep(cep);
      
      if (address != null) {
        // Salva no armazenamento local
        await _localRepository.saveAddress(address);
        return address;
      } else {
        throw Exception('Endereço não encontrado para o CEP informado');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<AddressModel>> searchAddressByLocation({
    required String uf,
    required String city,
    required String street,
  }) async {
    try {
      final addresses = await _externalRepository.searchAddressByLocation(
        uf: uf,
        city: city,
        street: street,
      );

      // Salva todos os endereços encontrados no armazenamento local
      for (final address in addresses) {
        await _localRepository.saveAddress(address);
      }

      return addresses;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<AddressModel>> getAddressHistory() async {
    return await _localRepository.getAllAddresses();
  }

  Future<AddressModel?> getLastConsultedAddress() async {
    return await _localRepository.getLastAddress();
  }

  Future<void> deleteAddressFromHistory(String cep) async {
    await _localRepository.deleteAddress(cep);
  }

  Future<void> clearHistory() async {
    await _localRepository.clearAllAddresses();
  }

  Future<List<AddressModel>> searchInHistory(String query) async {
    return await _localRepository.searchAddresses(query);
  }

  String formatCep(String cep) {
    final cleanCep = cep.replaceAll(RegExp(r'[^0-9]'), '');
    if (cleanCep.length == 8) {
      return '${cleanCep.substring(0, 5)}-${cleanCep.substring(5)}';
    }
    return cep;
  }

  bool isValidCep(String cep) {
    final cleanCep = cep.replaceAll(RegExp(r'[^0-9]'), '');
    return cleanCep.length == 8;
  }
}
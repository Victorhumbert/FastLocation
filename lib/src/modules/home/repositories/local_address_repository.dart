
import '../../../shared/storage/storage_config.dart';
import '../model/address_model.dart';

class LocalAddressRepository {
  Future<void> saveAddress(AddressModel address) async {
    final box = await StorageConfig.openBox<AddressModel>(
      StorageConfig.addressBoxName,
    );
    
    // Remove endereço duplicado se existir
    final existingKey = box.keys.firstWhere(
      (key) => box.get(key)?.cep == address.cep,
      orElse: () => null,
    );
    
    if (existingKey != null) {
      await box.delete(existingKey);
    }
    
    await box.add(address);
  }

  Future<List<AddressModel>> getAllAddresses() async {
    final box = await StorageConfig.openBox<AddressModel>(
      StorageConfig.addressBoxName,
    );
    
    final addresses = box.values.toList();
    
    // Ordena por data de consulta (mais recente primeiro)
    addresses.sort((a, b) => b.consultedAt.compareTo(a.consultedAt));
    
    return addresses;
  }

  Future<AddressModel?> getLastAddress() async {
    final addresses = await getAllAddresses();
    return addresses.isNotEmpty ? addresses.first : null;
  }

  Future<void> deleteAddress(String cep) async {
    final box = await StorageConfig.openBox<AddressModel>(
      StorageConfig.addressBoxName,
    );
    
    final keyToDelete = box.keys.firstWhere(
      (key) => box.get(key)?.cep == cep,
      orElse: () => null,
    );
    
    if (keyToDelete != null) {
      await box.delete(keyToDelete);
    }
  }

  Future<void> clearAllAddresses() async {
    await StorageConfig.clearBox(StorageConfig.addressBoxName);
  }

  Future<List<AddressModel>> searchAddresses(String query) async {
    final addresses = await getAllAddresses();
    final lowerQuery = query.toLowerCase();
    
    return addresses.where((address) {
      return address.cep.contains(query) ||
          address.logradouro.toLowerCase().contains(lowerQuery) ||
          address.bairro.toLowerCase().contains(lowerQuery) ||
          address.localidade.toLowerCase().contains(lowerQuery) ||
          address.uf.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
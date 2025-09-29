import 'package:dio/dio.dart';
import '../../../http/http_config.dart';
import '../model/address_model.dart';

class ExternalAddressRepository {
  final Dio _dio = HttpConfig.instance;

  Future<AddressModel?> getAddressByCep(String cep) async {
    try {
      final cleanCep = cep.replaceAll(RegExp(r'[^0-9]'), '');
      
      if (cleanCep.length != 8) {
        throw Exception('CEP deve conter 8 dígitos');
      }

      final response = await _dio.get('/$cleanCep/json/');
      
      if (response.data != null && response.data['erro'] == null) {
        return AddressModel.fromJson(response.data);
      } else {
        throw Exception('CEP não encontrado');
      }
    } on DioError catch (e) {
      if (e.type == DioErrorType.connectTimeout ||
          e.type == DioErrorType.receiveTimeout) {
        throw Exception('Timeout na conexão com o servidor');
      } else if (e.type == DioErrorType.other) {
        throw Exception('Erro de conexão com a internet');
      } else {
        throw Exception('Erro ao consultar CEP: ${e.message}');
      }
    } catch (e) {
      throw Exception('Erro inesperado: $e');
    }
  }

  Future<List<AddressModel>> searchAddressByLocation({
    required String uf,
    required String city,
    required String street,
  }) async {
    try {
      if (uf.length != 2) {
        throw Exception('UF deve conter 2 caracteres');
      }

      if (city.isEmpty || street.isEmpty) {
        throw Exception('Cidade e logradouro são obrigatórios');
      }

      final response = await _dio.get('/$uf/$city/$street/json/');
      
      if (response.data != null && response.data is List) {
        final List<dynamic> data = response.data;
        return data.map((json) => AddressModel.fromJson(json)).toList();
      } else {
        return [];
      }
    } on DioError catch (e) {
      if (e.type == DioErrorType.connectTimeout ||
          e.type == DioErrorType.receiveTimeout) {
        throw Exception('Timeout na conexão com o servidor');
      } else if (e.type == DioErrorType.other) {
        throw Exception('Erro de conexão com a internet');
      } else {
        throw Exception('Erro ao buscar endereços: ${e.message}');
      }
    } catch (e) {
      throw Exception('Erro inesperado: $e');
    }
  }
}
import 'package:hive/hive.dart';

part 'address_model.g.dart';

@HiveType(typeId: 0)
class AddressModel extends HiveObject {
  @HiveField(0)
  final String cep;

  @HiveField(1)
  final String logradouro;

  @HiveField(2)
  final String complemento;

  @HiveField(3)
  final String bairro;

  @HiveField(4)
  final String localidade;

  @HiveField(5)
  final String uf;

  @HiveField(6)
  final String ibge;

  @HiveField(7)
  final String gia;

  @HiveField(8)
  final String ddd;

  @HiveField(9)
  final String siafi;

  @HiveField(10)
  final DateTime consultedAt;

  AddressModel({
    required this.cep,
    required this.logradouro,
    required this.complemento,
    required this.bairro,
    required this.localidade,
    required this.uf,
    required this.ibge,
    required this.gia,
    required this.ddd,
    required this.siafi,
    required this.consultedAt,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      cep: json['cep'] ?? '',
      logradouro: json['logradouro'] ?? '',
      complemento: json['complemento'] ?? '',
      bairro: json['bairro'] ?? '',
      localidade: json['localidade'] ?? '',
      uf: json['uf'] ?? '',
      ibge: json['ibge'] ?? '',
      gia: json['gia'] ?? '',
      ddd: json['ddd'] ?? '',
      siafi: json['siafi'] ?? '',
      consultedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cep': cep,
      'logradouro': logradouro,
      'complemento': complemento,
      'bairro': bairro,
      'localidade': localidade,
      'uf': uf,
      'ibge': ibge,
      'gia': gia,
      'ddd': ddd,
      'siafi': siafi,
    };
  }

  String get fullAddress {
    final parts = <String>[];
    
    if (logradouro.isNotEmpty) parts.add(logradouro);
    if (complemento.isNotEmpty) parts.add(complemento);
    if (bairro.isNotEmpty) parts.add(bairro);
    if (localidade.isNotEmpty) parts.add(localidade);
    if (uf.isNotEmpty) parts.add(uf);
    if (cep.isNotEmpty) parts.add('CEP: $cep');
    
    return parts.join(', ');
  }

  @override
  String toString() {
    return 'AddressModel(cep: $cep, logradouro: $logradouro, bairro: $bairro, localidade: $localidade, uf: $uf)';
  }
}
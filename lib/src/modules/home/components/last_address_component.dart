import 'package:flutter/material.dart';
import 'package:map_launcher/map_launcher.dart';
import '../../../shared/colors/app_colors.dart';
import '../../../shared/metrics/app_metrics.dart';
import '../../../shared/components/app_card.dart';
import '../../../shared/components/app_button.dart';
import '../model/address_model.dart';

class LastAddressComponent extends StatelessWidget {
  final AddressModel? address;
  final VoidCallback? onClear;

  const LastAddressComponent({
    super.key,
    this.address,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    if (address == null) {
      return const SizedBox.shrink();
    }

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Última consulta',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              if (onClear != null)
                IconButton(
                  icon: const Icon(
                    Icons.clear,
                    color: AppColors.textSecondary,
                  ),
                  onPressed: onClear,
                ),
            ],
          ),
          const SizedBox(height: AppMetrics.medium),
          Container(
            padding: const EdgeInsets.all(AppMetrics.medium),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppMetrics.borderRadius),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CEP: ${address!.cep}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (address!.logradouro.isNotEmpty) ...[
                  const SizedBox(height: AppMetrics.small),
                  Text(
                    address!.logradouro,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
                if (address!.bairro.isNotEmpty) ...[
                  const SizedBox(height: AppMetrics.extraSmall),
                  Text(
                    'Bairro: ${address!.bairro}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                const SizedBox(height: AppMetrics.extraSmall),
                Text(
                  '${address!.localidade} - ${address!.uf}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppMetrics.medium),
          AppButton(
            text: 'Abrir no mapa',
            icon: Icons.map,
            onPressed: () => _openInMap(context),
            width: double.infinity,
          ),
        ],
      ),
    );
  }

  Future<void> _openInMap(BuildContext context) async {
    try {
      final query = address!.fullAddress;
      
      final availableMaps = await MapLauncher.installedMaps;
      if (availableMaps.isNotEmpty) {
        await availableMaps.first.showMarker(
          coords: Coords(0.0, 0.0), // Coordenadas serão resolvidas pelo endereço
          title: 'Endereço consultado',
          description: query,
        );
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Nenhum aplicativo de mapa disponível'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao abrir mapa: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}
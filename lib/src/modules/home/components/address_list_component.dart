import 'package:flutter/material.dart';
import '../../../shared/colors/app_colors.dart';
import '../../../shared/metrics/app_metrics.dart';
import '../../../shared/components/app_card.dart';
import '../model/address_model.dart';

class AddressListComponent extends StatelessWidget {
  final List<AddressModel> addresses;
  final Function(AddressModel)? onAddressTap;
  final Function(AddressModel)? onDeleteAddress;

  const AddressListComponent({
    super.key,
    required this.addresses,
    this.onAddressTap,
    this.onDeleteAddress,
  });

  @override
  Widget build(BuildContext context) {
    if (addresses.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.location_off,
              size: 64,
              color: AppColors.textSecondary,
            ),
            SizedBox(height: AppMetrics.medium),
            Text(
              'Nenhum endereço encontrado',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: addresses.length,
      padding: const EdgeInsets.all(AppMetrics.medium),
      itemBuilder: (context, index) {
        final address = addresses[index];
        return AppCard(
          onTap: () => onAddressTap?.call(address),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'CEP: ${address.cep}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  if (onDeleteAddress != null)
                    IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: AppColors.error,
                      ),
                      onPressed: () => onDeleteAddress?.call(address),
                    ),
                ],
              ),
              const SizedBox(height: AppMetrics.small),
              if (address.logradouro.isNotEmpty) ...[
                Text(
                  address.logradouro,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AppMetrics.extraSmall),
              ],
              if (address.bairro.isNotEmpty) ...[
                Text(
                  'Bairro: ${address.bairro}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppMetrics.extraSmall),
              ],
              Text(
                '${address.localidade} - ${address.uf}',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppMetrics.small),
              Text(
                'Consultado em: ${_formatDate(address.consultedAt)}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year} às '
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }
}
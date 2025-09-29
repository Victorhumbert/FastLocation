import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';
import '../../../shared/colors/app_colors.dart';
import '../../../shared/metrics/app_metrics.dart';
import '../../../shared/components/app_text_field.dart';
import '../../home/components/address_list_component.dart';
import '../../home/components/empty_search_component.dart';
import '../controller/history_controller.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late final HistoryController _controller;
  late final TextEditingController _searchController;
  late final ReactionDisposer _errorReactionDisposer;

  @override
  void initState() {
    super.initState();
    _controller = HistoryController();
    _searchController = TextEditingController();

    // Reação para mostrar erros
    _errorReactionDisposer = reaction(
      (_) => _controller.errorMessage,
      (String? errorMessage) {
        if (errorMessage != null && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMessage),
              backgroundColor: AppColors.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
          _controller.clearError();
        }
      },
    );
  }

  @override
  void dispose() {
    _errorReactionDisposer();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Observer(
          builder: (context) {
            return Text(
              _controller.hasAddresses
                  ? 'Histórico (${_controller.totalAddresses})'
                  : 'Histórico',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.onPrimary,
              ),
            );
          },
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.onPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          Observer(
            builder: (context) {
              if (_controller.hasAddresses) {
                return PopupMenuButton<String>(
                  icon: const Icon(
                    Icons.more_vert,
                    color: AppColors.onPrimary,
                  ),
                  onSelected: (value) {
                    if (value == 'clear_all') {
                      _showClearAllDialog();
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'clear_all',
                      child: Row(
                        children: [
                          Icon(Icons.delete_sweep, color: AppColors.error),
                          SizedBox(width: AppMetrics.small),
                          Text('Limpar histórico'),
                        ],
                      ),
                    ),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Observer(
        builder: (context) {
          if (_controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return Column(
            children: [
              // Header com busca
              if (_controller.hasAddresses) ...[
                Container(
                  color: AppColors.primary,
                  child: Container(
                    padding: const EdgeInsets.all(AppMetrics.medium),
                    decoration: const BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(AppMetrics.large),
                        topRight: Radius.circular(AppMetrics.large),
                      ),
                    ),
                    child: AppTextField(
                      hint: 'Pesquisar no histórico...',
                      controller: _searchController,
                      prefixIcon: Icons.search,
                      onChanged: _controller.setSearchQuery,
                      suffixIcon: _searchController.text.isNotEmpty
                          ? Icons.clear
                          : null,
                      onSuffixIconPressed: () {
                        _searchController.clear();
                        _controller.setSearchQuery('');
                      },
                    ),
                  ),
                ),
                const SizedBox(height: AppMetrics.small),
              ],

              // Lista de endereços
              Expanded(
                child: _controller.hasAddresses
                    ? (_controller.hasFilteredAddresses
                        ? AddressListComponent(
                            addresses: _controller.filteredAddresses,
                            onDeleteAddress: _showDeleteDialog,
                          )
                        : const EmptySearchComponent(
                            message: 'Nenhum endereço encontrado',
                            icon: Icons.search_off,
                          ))
                    : const EmptySearchComponent(
                        message: 'Histórico vazio',
                        icon: Icons.history_toggle_off,
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showDeleteDialog(address) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir endereço'),
        content: Text(
          'Deseja excluir o endereço CEP ${address.cep} do histórico?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _controller.deleteAddress(address);
            },
            style: TextButton.styleFrom(
              foregroundColor: AppColors.error,
            ),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limpar histórico'),
        content: const Text(
          'Deseja excluir todo o histórico de consultas? Esta ação não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _controller.clearAllAddresses();
            },
            style: TextButton.styleFrom(
              foregroundColor: AppColors.error,
            ),
            child: const Text('Limpar tudo'),
          ),
        ],
      ),
    );
  }
}
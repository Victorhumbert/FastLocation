import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';
import '../../../shared/colors/app_colors.dart';
import '../../../shared/metrics/app_metrics.dart';
import '../../../shared/components/app_text_field.dart';
import '../../../shared/components/app_button.dart';
import '../../../routes/app_routes.dart';
import '../controller/home_controller.dart';
import '../components/last_address_component.dart';
import '../components/empty_search_component.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeController _controller;
  late final TextEditingController _cepController;
  late final ReactionDisposer _errorReactionDisposer;

  @override
  void initState() {
    super.initState();
    _controller = HomeController();
    _cepController = TextEditingController();
    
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
        }
      },
    );
  }

  @override
  void dispose() {
    _errorReactionDisposer();
    _cepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FastLocation',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.onPrimary,
          ),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.history,
              color: AppColors.onPrimary,
            ),
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.history),
          ),
        ],
      ),
      body: Observer(
        builder: (context) {
          return Column(
            children: [
              // Header com busca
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
                  child: Column(
                    children: [
                      AppTextField(
                        label: 'Consultar CEP',
                        hint: 'Digite o CEP (ex: 01234-567)',
                        controller: _cepController,
                        prefixIcon: Icons.location_on,
                        keyboardType: TextInputType.number,
                        onChanged: _controller.setCepInput,
                        suffixIcon: _cepController.text.isNotEmpty
                            ? Icons.clear
                            : null,
                        onSuffixIconPressed: () {
                          _cepController.clear();
                          _controller.setCepInput('');
                        },
                      ),
                      const SizedBox(height: AppMetrics.medium),
                      Row(
                        children: [
                          Expanded(
                            child: AppButton(
                              text: 'Consultar',
                              icon: Icons.search,
                              onPressed: _controller.cepInput.isNotEmpty
                                  ? _consultCep
                                  : null,
                              isLoading: _controller.isLoading,
                            ),
                          ),
                          const SizedBox(width: AppMetrics.medium),
                          AppButton(
                            text: '',
                            icon: Icons.clear_all,
                            onPressed: _clearSearch,
                            width: 56,
                            backgroundColor: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              // Conteúdo principal
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppMetrics.medium),
                  child: Column(
                    children: [
                      // Endereço encontrado
                      if (_controller.hasCurrentAddress) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppMetrics.medium),
                          decoration: BoxDecoration(
                            color: AppColors.success.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(AppMetrics.borderRadius),
                            border: Border.all(
                              color: AppColors.success.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    color: AppColors.success,
                                  ),
                                  SizedBox(width: AppMetrics.small),
                                  Text(
                                    'Endereço encontrado:',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.success,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppMetrics.medium),
                              Text(
                                _controller.fullCurrentAddress,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppMetrics.medium),
                      ],
                      
                      // Último endereço consultado
                      if (_controller.hasLastAddress && !_controller.hasCurrentAddress)
                        LastAddressComponent(
                          address: _controller.lastAddress,
                          onClear: _controller.clearCurrentAddress,
                        ),
                      
                      // Estado vazio
                      if (!_controller.hasCurrentAddress && !_controller.hasLastAddress)
                        const EmptySearchComponent(
                          message: 'Bem-vindo ao FastLocation!',
                          icon: Icons.location_searching,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _consultCep() {
    FocusScope.of(context).unfocus();
    _controller.consultAddressByCep();
  }

  void _clearSearch() {
    _cepController.clear();
    _controller.clearCurrentAddress();
    FocusScope.of(context).unfocus();
  }
}
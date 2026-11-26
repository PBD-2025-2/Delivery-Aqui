import 'package:flutter/material.dart';
import 'package:delivery_aqui_app/ui/core/ui/app_colors.dart';

class StoreInfoData {
  final String storeName;
  final String responsibleName;
  final String cnpj;
  final String category;
  final String phone;
  final String email;

  const StoreInfoData({
    required this.storeName,
    required this.responsibleName,
    required this.cnpj,
    required this.category,
    required this.phone,
    required this.email,
  });

  StoreInfoData copyWith({
    String? storeName,
    String? responsibleName,
    String? cnpj,
    String? category,
    String? phone,
    String? email,
  }) {
    return StoreInfoData(
      storeName: storeName ?? this.storeName,
      responsibleName: responsibleName ?? this.responsibleName,
      cnpj: cnpj ?? this.cnpj,
      category: category ?? this.category,
      phone: phone ?? this.phone,
      email: email ?? this.email,
    );
  }
}

class EditStoreInfoScreen extends StatefulWidget {
  final StoreInfoData initialData;

  const EditStoreInfoScreen({
    Key? key,
    required this.initialData,
  }) : super(key: key);

  @override
  State<EditStoreInfoScreen> createState() => _EditStoreInfoScreenState();
}

class _EditStoreInfoScreenState extends State<EditStoreInfoScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _storeNameController;
  late final TextEditingController _responsibleController;
  late final TextEditingController _cnpjController;
  late final TextEditingController _categoryController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _storeNameController =
        TextEditingController(text: widget.initialData.storeName);
    _responsibleController =
        TextEditingController(text: widget.initialData.responsibleName);
    _cnpjController = TextEditingController(text: widget.initialData.cnpj);
    _categoryController =
        TextEditingController(text: widget.initialData.category);
    _phoneController = TextEditingController(text: widget.initialData.phone);
    _emailController = TextEditingController(text: widget.initialData.email);
  }

  @override
  void dispose() {
    _storeNameController.dispose();
    _responsibleController.dispose();
    _cnpjController.dispose();
    _categoryController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final updated = StoreInfoData(
      storeName: _storeNameController.text.trim(),
      responsibleName: _responsibleController.text.trim(),
      cnpj: _cnpjController.text.trim(),
      category: _categoryController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
    );

    Navigator.of(context).pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -80,
              right: -80,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.orange.withOpacity(0.12),
                ),
              ),
            ),
            Column(
              children: [
                // Cabeçalho
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.maybePop(context),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.text,
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          'Editar Informações',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 8),
                          const Text(
                            'Dados do Estabelecimento',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.muted,
                            ),
                          ),
                          const SizedBox(height: 12),

                          _buildField(
                            controller: _storeNameController,
                            hintText: 'Nome do estabelecimento',
                            icon: Icons.storefront_outlined,
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Informe o nome da loja';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),

                          _buildField(
                            controller: _responsibleController,
                            hintText: 'Nome do responsável',
                            icon: Icons.person_outline,
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Informe o nome do responsável';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),

                          _buildField(
                            controller: _cnpjController,
                            hintText: 'CNPJ',
                            icon: Icons.business_outlined,
                            keyboardType: TextInputType.number,
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Informe o CNPJ';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),

                          _buildField(
                            controller: _categoryController,
                            hintText: 'Categoria (Ex.: Restaurante, Mercado)',
                            icon: Icons.category_outlined,
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Informe a categoria';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 22),

                          const Text(
                            'Contato',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.muted,
                            ),
                          ),
                          const SizedBox(height: 12),

                          _buildField(
                            controller: _phoneController,
                            hintText: 'Telefone / WhatsApp',
                            icon: Icons.phone_outlined,
                            keyboardType: TextInputType.phone,
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Informe o telefone';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),

                          _buildField(
                            controller: _emailController,
                            hintText: 'E-mail',
                            icon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Informe o e-mail';
                              }
                              if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                  .hasMatch(v.trim())) {
                                return 'E-mail inválido';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 28),

                          SizedBox(
                            height: 52,
                            child: FilledButton(
                              onPressed: _saveChanges,
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.orange,
                                foregroundColor: AppColors.bg,
                                shape: const StadiumBorder(),
                              ),
                              child: const Text(
                                'Salvar Alterações',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(fontSize: 15, color: AppColors.text),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: AppColors.muted, fontSize: 15),
        prefixIcon: Icon(icon, color: AppColors.muted, size: 20),
        filled: true,
        fillColor: AppColors.field,
        errorStyle: const TextStyle(color: Color(0xFFDC2626)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.orange, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFDC2626)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFDC2626), width: 1.5),
        ),
      ),
    );
  }
}
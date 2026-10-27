import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'dart:io';

class ProductCreateScreen extends StatefulWidget {
  const ProductCreateScreen({super.key});

  @override
  State<ProductCreateScreen> createState() => _ProductCreateScreenState();
}

class _ProductCreateScreenState extends State<ProductCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _salePriceController = TextEditingController();
  final _costPriceController = TextEditingController();

  static const Color primaryColor = Color(0xFFFF6418);
  static const Color textColor = Color(0xFF171923);
  static const Color secondaryTextColor = Color(0xFF858995);
  static const Color fieldColor = Color(0xFFF5F5F7);
  static const Color borderColor = Color(0xFFDEDFE3);

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _salePriceController.dispose();
    _costPriceController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();

    // Próxima etapa: selecionar categoria e continuar
    // o cadastro do produto.

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Informações básicas validadas!')),
    );

    debugPrint('Nome: ${_nameController.text}');
    debugPrint('Descrição: ${_descriptionController.text}');
    debugPrint('Preço de venda: ${_salePriceController.text}');
    debugPrint('Preço de custo: ${_costPriceController.text}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),

                const SizedBox(height: 14),

                const Center(
                  child: Text(
                    'Cadastrar Produto',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                      height: 1.2,
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                const SizedBox(height: 20),

                const Text(
                  'Informações básicas',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: primaryColor,
                  ),
                ),

                const SizedBox(height: 10),

                _buildField(
                  controller: _nameController,
                  label: 'Nome do produto *',
                  hint: 'Ex.: Pizza Margherita',
                  icon: Icons.sell_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Informe o nome do produto';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 14),

                _buildField(
                  controller: _descriptionController,
                  label: 'Descrição',
                  hint: 'Descreva o produto...',
                  icon: Icons.description_outlined,
                  maxLines: 3,
                  maxLength: 500,
                ),

                const SizedBox(height: 14),

                _buildField(
                  controller: _salePriceController,
                  label: 'Preço de venda *',
                  hint: 'R\$ 0,00',
                  icon: Icons.monetization_on_outlined,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9,.]')),
                  ],
                  validator: _validatePrice,
                ),

                const SizedBox(height: 14),

                _buildField(
                  controller: _costPriceController,
                  label: 'Preço de custo *',
                  hint: 'R\$ 0,00',
                  icon: Icons.monetization_on_outlined,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9,.]')),
                  ],
                  validator: _validatePrice,
                ),

                const SizedBox(height: 14),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _nextStep,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Próximo',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 4),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 21,
                color: Colors.black,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            ),
          ),

          const SizedBox(height: 2),

          const Icon(Icons.delivery_dining, color: primaryColor, size: 45),

          const SizedBox(height: 2),
        ],
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    int? maxLength,
  }) {
    final isMultiline = maxLines > 1;

    return Container(
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1.2),
      ),
      child: Row(
        crossAxisAlignment: isMultiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 12, top: isMultiline ? 17 : 0),
            child: Icon(icon, color: const Color(0xFF4F535C), size: 21),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: TextFormField(
              controller: controller,
              validator: validator,
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
              maxLines: maxLines,
              maxLength: maxLength,
              maxLengthEnforcement: MaxLengthEnforcement.enforced,
              style: const TextStyle(fontSize: 13, color: textColor),
              decoration: InputDecoration(
                labelText: label,
                hintText: hint,
                labelStyle: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF666B75),
                ),
                floatingLabelBehavior: FloatingLabelBehavior.always,
                hintStyle: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9CA3AF),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  vertical: isMultiline ? 15 : 13,
                  horizontal: 0,
                ),
                counterStyle: const TextStyle(
                  fontSize: 10,
                  color: secondaryTextColor,
                ),
                errorStyle: const TextStyle(fontSize: 11),
              ),
            ),
          ),

          const SizedBox(width: 12),
        ],
      ),
    );
  }

  String? _validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe o preço';
    }

    final normalized = value.trim().replaceAll(',', '.');
    final price = double.tryParse(normalized);

    if (price == null || !price.isFinite || price < 0) {
      return 'Informe um preço válido';
    }

    return null;
  }
}

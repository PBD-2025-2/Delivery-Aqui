import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:app/ui/core/themes/app_colors.dart';
import 'package:app/utils/validators.dart';
import 'package:app/ui/core/ui/app_text.field.dart';
import 'package:app/ui/core/ui/create_header.dart';

import './product_photo_field.dart';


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

  File? _productImage;

  final _priceFormatters = [
    FilteringTextInputFormatter.allow(RegExp(r'[0-9,.]')),
  ];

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

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Informações básicas validadas!')),
    );

    debugPrint('Foto: ${_productImage?.path}');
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
                const CreateHeader(),
                const SizedBox(height: 14),
                const Center(
                  child: Text(
                    'Cadastrar Produto',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text,
                      height: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                const Text(
                  'Informações básicas',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 10),
                ProductPhotoField(
                  image: _productImage,
                  onChanged: (file) => setState(() => _productImage = file),
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _nameController,
                  label: 'Nome do produto *',
                  hint: 'Ex.: Pizza Margherita',
                  icon: Icons.sell_outlined,
                  validator: (v) =>
                      Validators.required(v, 'Informe o nome do produto'),
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _descriptionController,
                  label: 'Descrição',
                  hint: 'Descreva o produto...',
                  icon: Icons.description_outlined,
                  maxLines: 3,
                  maxLength: 500,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _salePriceController,
                  label: 'Preço de venda *',
                  hint: 'R\$ 0,00',
                  icon: Icons.monetization_on_outlined,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: _priceFormatters,
                  validator: Validators.price,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _costPriceController,
                  label: 'Preço de custosss *',
                  hint: 'R\$ 0,00',
                  icon: Icons.monetization_on_outlined,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: _priceFormatters,
                  validator: Validators.price,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _nextStep,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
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
}
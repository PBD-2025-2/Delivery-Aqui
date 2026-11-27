import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:app/ui/core/themes/app_colors.dart';
import 'package:app/utils/validators.dart';
import 'package:app/ui/core/ui/app_text.field.dart';
import 'package:app/ui/core/ui/create_header.dart';
import 'package:app/ui/product_extras/widgets/product_extras_screen.dart';
import 'package:app/ui/product_create/view_models/product_create_viewmodel.dart';
import 'package:app/data/repositories/product_repository.dart';

import './product_photo_field.dart';

class ProductCreateScreen extends StatefulWidget {
  const ProductCreateScreen({super.key});

  @override
  State<ProductCreateScreen> createState() => _ProductCreateScreenState();
}

class _ProductCreateScreenState extends State<ProductCreateScreen> {
  late final ProductCreateViewModel _viewModel;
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
  void initState() {
    super.initState();
    _viewModel = ProductCreateViewModel(ProductRepository());
  }

  @override
  void dispose() {
    _viewModel.dispose();

    _nameController.dispose();
    _descriptionController.dispose();
    _salePriceController.dispose();
    _costPriceController.dispose();

    super.dispose();
  }

  Future<void> _nextStep() async {
    if (!_formKey.currentState!.validate()) return;

    final product = await _viewModel.createProduct(
      storeId: 9, // Substituir pelo ID real da loja
      categoryId: 11, // Substituir pela categoria selecionada
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
      photo: null,
      salePrice: double.parse(_salePriceController.text.replaceAll(',', '.')),
      costPrice: double.parse(_costPriceController.text.replaceAll(',', '.')),
    );

    if (!mounted) return;

    if (product == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_viewModel.error ?? 'Erro ao cadastrar produto.'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductExtrasScreen(productId: product.id),
      ),
    );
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
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: _priceFormatters,
                  validator: Validators.price,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _costPriceController,
                  label: 'Preço de custosss *',
                  hint: 'R\$ 0,00',
                  icon: Icons.monetization_on_outlined,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: _priceFormatters,
                  validator: Validators.price,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _viewModel.isLoading ? null : _nextStep,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: _viewModel.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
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

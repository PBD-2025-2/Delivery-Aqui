
import 'package:flutter/material.dart';
import 'package:delivery_aqui_app/ui/core/validators/cpf_validator.dart';

enum UserType { cliente, entregador, loja }

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  UserType _selectedType = UserType.cliente;
  bool _obscurePassword = true;

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _cpfController = TextEditingController();
  final _vehicleController = TextEditingController();
  final _cnpjController = TextEditingController();
  final _storeNameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _responsibleStoreController = TextEditingController();

  static const primaryOrange = Color(0xFFFF5722);
  static const inputFillColor = Color(0xFFF3F4F6);

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _cpfController.dispose();
    _vehicleController.dispose();
    _cnpjController.dispose();
    _storeNameController.dispose();
    _categoryController.dispose();
    _responsibleStoreController.dispose();
    super.dispose();
  }

  void _submitForm() {
    FocusScope.of(context).unfocus();

    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Cadastro realizado como ${_selectedType.name.toUpperCase()}!',
          ),
          backgroundColor: primaryOrange,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                  color: primaryOrange.withOpacity(0.12),
                ),
              ),
            ),
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),

                    // Identidade visual
                    Center(
                      child: Column(
                        children: const [
                          Icon(
                            Icons.delivery_dining,
                            size: 72,
                            color: primaryOrange,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Delivery Aqui',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      'Criar Conta',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                        letterSpacing: -0.5,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Selecione o tipo de perfil e preencha os dados.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Seleção do perfil
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: inputFillColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          _buildTypeTab('Cliente', UserType.cliente),
                          _buildTypeTab('Entregador', UserType.entregador),
                          _buildTypeTab('Loja', UserType.loja),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Dados pessoais
                    if(_selectedType != UserType.loja) ...[
                    _buildTextField(
                      controller: _firstNameController,
                      hintText: 'Primeiro nome',
                      icon: Icons.person_outline,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Informe o primeiro nome';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: _lastNameController,
                      hintText: 'Sobrenome',
                      icon: Icons.person_outline,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Informe o sobrenome';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                      _buildTextField(
                        controller: _cpfController,
                        hintText: 'CPF',
                        icon: Icons.badge_outlined,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Informe o CPF';
                          }

                          if (!validarCPF(v)) {
                            return 'Informe um CPF válido';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 16),
                    ],
                    if (_selectedType == UserType.loja) ...[
                      _buildTextField(
                        controller: _responsibleStoreController,
                        hintText: 'Nome do reponsável',
                        icon: Icons.storefront_outlined,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Informe o nome do responsável';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      _buildTextField(
                        controller: _responsibleStoreController,
                        hintText: 'Nome do estabelecimento',
                        icon: Icons.storefront_outlined,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Informe o nome da loja';
                          }
                          return null;
                        },
                      ),


                      const SizedBox(height: 16),

                      _buildTextField(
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

                      const SizedBox(height: 16),

                    ],

                    _buildTextField(
                      controller: _emailController,
                      hintText: 'E-mail',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Informe o e-mail';
                        }

                        if (!RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(v.trim())) {
                          return 'E-mail inválido';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),



                    _buildTextField(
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

                    const SizedBox(height: 16),

                    // Campos exclusivos do entregador
                    if (_selectedType == UserType.entregador) ...[
                      _buildTextField(
                        controller: _vehicleController,
                        hintText: 'Veículo (Moto, Bicicleta, Carro)',
                        icon: Icons.directions_bike_outlined,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Informe o veículo';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: inputFillColor,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.account_balance_wallet_outlined,
                              color: primaryOrange,
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Ganhos acumulados',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 13,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'R\$ 0,00',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),
                    ],

                    // Campos exclusivos da loja
                    if (_selectedType == UserType.loja) ...[

                      _buildTextField(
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

                      const SizedBox(height: 16),
                    ],

                    // Senha
                    _buildTextField(
                      controller: _passwordController,
                      hintText: 'Senha',
                      icon: Icons.lock_outline,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return 'Informe a senha';
                        }

                        if (v.length < 6) {
                          return 'Mínimo de 6 caracteres';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 28),

                    // Botão de cadastro
                    ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryOrange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Cadastrar',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Retorno para o login
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Já tem uma conta? ',
                          style: TextStyle(color: Colors.grey),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.maybePop(context),
                          child: const Text(
                            'Entrar',
                            style: TextStyle(
                              color: primaryOrange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeTab(String label, UserType type) {
    final isSelected = _selectedType == type;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedType = type;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ]
                : [],
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight:
              isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? primaryOrange : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(fontSize: 15),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          color: Colors.grey,
          fontSize: 15,
        ),
        prefixIcon: Icon(
          icon,
          color: Colors.grey[600],
          size: 20,
        ),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: inputFillColor,
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: primaryOrange,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}

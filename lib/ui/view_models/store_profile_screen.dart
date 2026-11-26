import 'package:flutter/material.dart';
import 'package:delivery_aqui_app/ui/core/ui/app_colors.dart';
import 'edit_store_info_screen.dart';
import 'store_schedule_screen.dart';


class StoreProfileScreen extends StatefulWidget {
  const StoreProfileScreen({Key? key}) : super(key: key);

  @override
  State<StoreProfileScreen> createState() => _StoreProfileScreenState();
}

class _StoreProfileScreenState extends State<StoreProfileScreen> {
  static const activeGreen = Color(0xFF22C55E);
  static const dangerRed = Color(0xFFDC2626);
  
  StoreInfoData _storeInfo = const StoreInfoData(
  storeName: 'Restaurante Sabor & Grill',
  responsibleName: 'Responsável',
  cnpj: '00.000.000/0001-00',
  category: 'Restaurante',
  phone: '(87) 99999-9999',
  email: 'contato@loja.com',
    );

    List<DaySchedule> _schedule = [
        const DaySchedule(
            dayLabel: 'Segunda-feira',
            shortLabel: 'Seg',
            isOpen: true,
            openTime: TimeOfDay(hour: 18, minute: 0),
            closeTime: TimeOfDay(hour: 23, minute: 0),
    ),
    const DaySchedule(
        dayLabel: 'Terça-feira',
        shortLabel: 'Ter',
        isOpen: true,
        openTime: TimeOfDay(hour: 18, minute: 0),
        closeTime: TimeOfDay(hour: 23, minute: 0),
    ),
    const DaySchedule(
        dayLabel: 'Quarta-feira',
        shortLabel: 'Qua',
        isOpen: true,
        openTime: TimeOfDay(hour: 18, minute: 0),
        closeTime: TimeOfDay(hour: 23, minute: 0),
    ),
    const DaySchedule(
        dayLabel: 'Quinta-feira',
        shortLabel: 'Qui',
        isOpen: true,
        openTime: TimeOfDay(hour: 18, minute: 0),
        closeTime: TimeOfDay(hour: 23, minute: 0),
    ),
    const DaySchedule(
        dayLabel: 'Sexta-feira',
        shortLabel: 'Sex',
        isOpen: true,
        openTime: TimeOfDay(hour: 18, minute: 0),
        closeTime: TimeOfDay(hour: 23, minute: 0),
    ),
    const DaySchedule(
        dayLabel: 'Sábado',
        shortLabel: 'Sáb',
        isOpen: true,
        openTime: TimeOfDay(hour: 18, minute: 0),
        closeTime: TimeOfDay(hour: 23, minute: 0),
    ),
    const DaySchedule(
        dayLabel: 'Domingo',
        shortLabel: 'Dom',
        isOpen: true,
        openTime: TimeOfDay(hour: 18, minute: 0),
        closeTime: TimeOfDay(hour: 23, minute: 0),
        ),
    ];

    String get _scheduleSummary {
        final openDays = _schedule.where((d) => d.isOpen).toList();
        if (openDays.isEmpty) return 'Fechado todos os dias';
        if (openDays.length == 7) {
            final first = openDays.first;
            final h1 =
                '${first.openTime.hour.toString().padLeft(2, '0')}:${first.openTime.minute.toString().padLeft(2, '0')}';
            final h2 =
                '${first.closeTime.hour.toString().padLeft(2, '0')}:${first.closeTime.minute.toString().padLeft(2, '0')}';
            return 'Seg a Dom • $h1 às $h2';
        }
        return '${openDays.map((d) => d.shortLabel).join(', ')} • Horários configurados';
    }
  bool _isStoreOpen = true;

  void _showOptionFeedback(String optionTitle) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Abrindo: $optionTitle'),
        backgroundColor: AppColors.orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.bg,
        title: const Text(
          'Sair da Conta',
          style: TextStyle(color: AppColors.text),
        ),
        content: const Text(
          'Deseja realmente encerrar a sessão da loja?',
          style: TextStyle(color: AppColors.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancelar',
              style: TextStyle(color: AppColors.muted),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.maybePop(context);
            },
            child: const Text(
              'Sair',
              style: TextStyle(
                color: dangerRed,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Stack(
          children: [
            // Círculo decorativo superior direito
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
                // Cabeçalho superior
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
                          'Perfil da Loja',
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 8),

                        // Avatar circular com botão de edição rápida
                        Center(
                          child: Stack(
                            children: [
                              Container(
                                width: 96,
                                height: 96,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      AppColors.orange.withOpacity(0.85),
                                      AppColors.orange,
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.orange.withOpacity(0.25),
                                      blurRadius: 16,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.storefront_outlined,
                                  size: 46,
                                  color: AppColors.bg,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: GestureDetector(
                                  onTap: () =>
                                      _showOptionFeedback('Alterar Foto da Loja'),
                                  child: Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: AppColors.bg,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.border,
                                        width: 1.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.08),
                                          blurRadius: 6,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.edit_outlined,
                                      size: 16,
                                      color: AppColors.text,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 14),

                        // Nome e resumo rápido da loja
                        const Text(
                          'Restaurante Sabor & Grill',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.text,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              'Restaurante',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.muted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '  •  ',
                              style: TextStyle(color: AppColors.muted),
                            ),
                            Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: AppColors.orange,
                            ),
                            SizedBox(width: 2),
                            Text(
                              '4,8',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.text,
                              ),
                            ),
                            Text(
                              '  •  ',
                              style: TextStyle(color: AppColors.muted),
                            ),
                            Text(
                              '30-45 min',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.muted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Card de status operacional com Switch
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.field,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _isStoreOpen
                                      ? activeGreen
                                      : AppColors.muted,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _isStoreOpen
                                          ? 'Loja Aberta'
                                          : 'Loja Fechada',
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.text,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      _isStoreOpen
                                          ? 'Recebendo pedidos • Fecha às 23:00'
                                          : 'Pausada para novos pedidos',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: _isStoreOpen,
                                activeColor: AppColors.bg,
                                activeTrackColor: activeGreen,
                                onChanged: (value) {
                                  setState(() {
                                    _isStoreOpen = value;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),

                        // Seção: Gestão da Loja
                        const _SectionLabel(title: 'GESTÃO DA LOJA'),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.field,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            children: [
                              _buildMenuTile(
                                icon: Icons.edit_note_outlined,
                                title: 'Editar Informações',
                                subtitle: '${_storeInfo.cnpj} • ${_storeInfo.phone}',
                                onTap: () async {
                                    final StoreInfoData? updated =
                                        await Navigator.of(context).push<StoreInfoData>(
                                    MaterialPageRoute(
                                        builder: (_) => EditStoreInfoScreen(initialData: _storeInfo),
                                    ),
                                );

                                if (updated != null && mounted) {
                                    setState(() {
                                        _storeInfo = updated;
                                    });
                                    }
                                },
                              ),
                              _buildDivider(),
                              _buildMenuTile(
                                icon: Icons.schedule_outlined,
                                title: 'Horário de Funcionamento',
                                subtitle: _scheduleSummary,
                                onTap: () async {
                                    final List<DaySchedule>? updatedSchedule =
                                        await Navigator.of(context).push<List<DaySchedule>>(
                                    MaterialPageRoute(
                                        builder: (_) => StoreScheduleScreen(initialSchedule: _schedule),
                                    ),
                                );
                                    if (updatedSchedule != null && mounted) {
                                    setState(() {
                                        _schedule = updatedSchedule;
                                        });
                                    }
                                },
                                ),
                              _buildDivider(),
                              _buildMenuTile(
                                icon: Icons.credit_card_outlined,
                                title: 'Formas de Pagamento',
                                subtitle: 'Pix, Cartão de Crédito e Débito',
                                onTap: () => _showOptionFeedback(
                                  'Formas de Pagamento',
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Seção: Preferências e Suporte
                        const _SectionLabel(title: 'PREFERÊNCIAS E SUPORTE'),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.field,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            children: [
                              _buildMenuTile(
                                icon: Icons.notifications_none_outlined,
                                title: 'Notificações',
                                subtitle: 'Alertas sonoros de novos pedidos',
                                onTap: () =>
                                    _showOptionFeedback('Notificações'),
                              ),
                              _buildDivider(),
                              _buildMenuTile(
                                icon: Icons.help_outline,
                                title: 'Ajuda e Suporte',
                                subtitle: 'Central de atendimento ao parceiro',
                                onTap: () =>
                                    _showOptionFeedback('Ajuda e Suporte'),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Botão isolado para sair da conta
                        Material(
                          color: AppColors.errorBg,
                          borderRadius: BorderRadius.circular(18),
                          child: InkWell(
                            onTap: _confirmLogout,
                            borderRadius: BorderRadius.circular(18),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 15,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.logout,
                                    color: dangerRed,
                                    size: 20,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'Sair da Conta',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: dangerRed,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 56,
      endIndent: 16,
      color: AppColors.border,
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.text, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.muted,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(
          top: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.bg,
        selectedItemColor: AppColors.orange,
        unselectedItemColor: AppColors.muted,
        selectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
        elevation: 0,
        onTap: (index) {
          if (index != 3) {
            const labels = ['Início', 'Pedidos', 'Cardápio', 'Perfil'];
            _showOptionFeedback(labels[index]);
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment),
            label: 'Pedidos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront),
            label: 'Cardápio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String title;

  const _SectionLabel({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
          color: AppColors.muted,
        ),
      ),
    );
  }
}
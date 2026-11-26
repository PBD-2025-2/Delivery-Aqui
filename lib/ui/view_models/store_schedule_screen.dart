import 'package:flutter/material.dart';
import 'package:delivery_aqui_app/ui/core/ui/app_colors.dart';


class DaySchedule {
  final String dayLabel;
  final String shortLabel;
  final bool isOpen;
  final TimeOfDay openTime;
  final TimeOfDay closeTime;

  const DaySchedule({
    required this.dayLabel,
    required this.shortLabel,
    required this.isOpen,
    required this.openTime,
    required this.closeTime,
  });

  DaySchedule copyWith({
    String? dayLabel,
    String? shortLabel,
    bool? isOpen,
    TimeOfDay? openTime,
    TimeOfDay? closeTime,
  }) {
    return DaySchedule(
      dayLabel: dayLabel ?? this.dayLabel,
      shortLabel: shortLabel ?? this.shortLabel,
      isOpen: isOpen ?? this.isOpen,
      openTime: openTime ?? this.openTime,
      closeTime: closeTime ?? this.closeTime,
    );
  }
}

class StoreScheduleScreen extends StatefulWidget {
  final List<DaySchedule> initialSchedule;

  const StoreScheduleScreen({
    Key? key,
    required this.initialSchedule,
  }) : super(key: key);

  @override
  State<StoreScheduleScreen> createState() => _StoreScheduleScreenState();
}

class _StoreScheduleScreenState extends State<StoreScheduleScreen> {
  static const activeGreen = Color(0xFF22C55E);
  late List<DaySchedule> _schedule;

  @override
  void initState() {
    super.initState();
    _schedule = widget.initialSchedule
        .map(
          (d) => DaySchedule(
            dayLabel: d.dayLabel,
            shortLabel: d.shortLabel,
            isOpen: d.isOpen,
            openTime: d.openTime,
            closeTime: d.closeTime,
          ),
        )
        .toList();
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  Future<void> _pickTime(int index, {required bool isOpening}) async {
    final current = isOpening ? _schedule[index].openTime : _schedule[index].closeTime;
    final picked = await showTimePicker(
      context: context,
      initialTime: current,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.orange,
              onPrimary: AppColors.bg,
              onSurface: AppColors.text,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked == null) return;

    setState(() {
      _schedule[index] = isOpening
          ? _schedule[index].copyWith(openTime: picked)
          : _schedule[index].copyWith(closeTime: picked);
    });
  }

  void _applyMondayToAll() {
    if (_schedule.isEmpty) return;
    final base = _schedule.first;
    setState(() {
      for (var i = 1; i < _schedule.length; i++) {
        _schedule[i] = _schedule[i].copyWith(
          isOpen: base.isOpen,
          openTime: base.openTime,
          closeTime: base.closeTime,
        );
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Horário de segunda-feira replicado para todos os dias.'),
        backgroundColor: AppColors.orange,
        behavior: SnackBarBehavior.floating,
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
                          'Horário de Funcionamento',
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'DIAS DA SEMANA',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.8,
                                color: AppColors.muted,
                              ),
                            ),
                            TextButton(
                              onPressed: _applyMondayToAll,
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.orange,
                                padding: EdgeInsets.zero,
                                minimumSize: const Size(0, 32),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text(
                                'Repetir Seg em todos',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _schedule.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = _schedule[index];
                            return Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: AppColors.field,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.dayLabel,
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.text,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        item.isOpen ? 'Aberto' : 'Fechado',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: item.isOpen
                                              ? activeGreen
                                              : AppColors.muted,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Switch(
                                        value: item.isOpen,
                                        activeColor: AppColors.bg,
                                        activeTrackColor: activeGreen,
                                        onChanged: (val) {
                                          setState(() {
                                            _schedule[index] =
                                                item.copyWith(isOpen: val);
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                  if (item.isOpen) ...[
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: _TimeChip(
                                            label: 'Abre',
                                            value: _formatTime(item.openTime),
                                            onTap: () => _pickTime(
                                              index,
                                              isOpening: true,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: _TimeChip(
                                            label: 'Fecha',
                                            value: _formatTime(item.closeTime),
                                            onTap: () => _pickTime(
                                              index,
                                              isOpening: false,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ],
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 24),

                        SizedBox(
                          height: 52,
                          child: FilledButton(
                            onPressed: () =>
                                Navigator.of(context).pop(_schedule),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.orange,
                              foregroundColor: AppColors.bg,
                              shape: const StadiumBorder(),
                            ),
                            child: const Text(
                              'Salvar Horários',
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;

  const _TimeChip({
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.bg,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.muted,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.text,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
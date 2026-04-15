import 'package:flutter/material.dart';

class TechnicianJobScreen extends StatefulWidget {
  const TechnicianJobScreen({super.key});

  @override
  State<TechnicianJobScreen> createState() => _TechnicianJobScreenState();
}

class _TechnicianJobScreenState extends State<TechnicianJobScreen> {
  static const _primary = Color(0xFF185FA5);

  static const _statuses = [
    'Aceptado',
    'En camino',
    'En sitio',
    'Completado',
  ];

  int _currentStatus = 0;
  final _notesController = TextEditingController();
  final _priceController = TextEditingController(text: '350');

  @override
  void dispose() {
    _notesController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _advance() {
    if (_currentStatus < _statuses.length - 1) {
      setState(() => _currentStatus++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCompleted = _currentStatus == _statuses.length - 1;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Trabajo Activo'),
        actions: [
          IconButton(
              icon: const Icon(Icons.phone_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Status stepper ─────────────────────────────────────────
            _StatusStepper(
                statuses: _statuses, current: _currentStatus),
            const SizedBox(height: 16),

            // ── Client info card ────────────────────────────────────────
            _ClientInfoCard(),
            const SizedBox(height: 14),

            // ── Diagnosis notes ─────────────────────────────────────────
            _SectionCard(
              title: 'Notas de diagnóstico',
              child: TextField(
                controller: _notesController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText:
                      'Describe el problema encontrado y los trabajos realizados...',
                  hintStyle:
                      const TextStyle(color: Colors.grey, fontSize: 13),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide:
                        const BorderSide(color: _primary, width: 2),
                  ),
                  contentPadding: const EdgeInsets.all(12),
                  filled: true,
                  fillColor: const Color(0xFFF5F7FA),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // ── Final price ─────────────────────────────────────────────
            _SectionCard(
              title: 'Precio final',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ajusta el precio según materiales y trabajo adicional.',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixText: 'L. ',
                      prefixStyle: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _primary,
                          fontSize: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                            BorderSide(color: Colors.grey[300]!),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                            BorderSide(color: Colors.grey[300]!),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                            const BorderSide(color: _primary, width: 2),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 14),
                      filled: true,
                      fillColor: const Color(0xFFF5F7FA),
                    ),
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ── Action button ───────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              child: isCompleted
                  ? ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text('Trabajo completado. ¡Buen trabajo!'),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      icon: const Icon(Icons.check_circle_outline_rounded),
                      label: const Text('Confirmar y finalizar',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding:
                            const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                    )
                  : ElevatedButton.icon(
                      onPressed: _advance,
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: Text(
                          'Avanzar a: ${_statuses[_currentStatus + 1]}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: Colors.white,
                        padding:
                            const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                    ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ── Status stepper ──────────────────────────────────────────────────────────

class _StatusStepper extends StatelessWidget {
  final List<String> statuses;
  final int current;

  const _StatusStepper(
      {required this.statuses, required this.current});

  static const _primary = Color(0xFF185FA5);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF185FA5), Color(0xFF0D3D6B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Estado del trabajo',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            statuses[current],
            style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 18),
          Row(
            children: List.generate(statuses.length * 2 - 1, (i) {
              if (i.isOdd) {
                // Connector line
                final filled = i ~/ 2 < current;
                return Expanded(
                  child: Container(
                    height: 3,
                    color: filled
                        ? Colors.white
                        : Colors.white.withAlpha(60),
                  ),
                );
              }
              final step = i ~/ 2;
              final done = step < current;
              final active = step == current;
              return Column(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: done || active
                          ? Colors.white
                          : Colors.white.withAlpha(40),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: done
                          ? const Icon(Icons.check,
                              size: 16, color: _primary)
                          : Text(
                              '${step + 1}',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: active
                                      ? _primary
                                      : Colors.white60),
                            ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    statuses[step],
                    style: TextStyle(
                      fontSize: 9,
                      color: active || done
                          ? Colors.white
                          : Colors.white54,
                      fontWeight: active
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ── Client info card ────────────────────────────────────────────────────────

class _ClientInfoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(12),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Información del cliente',
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 14),
          Row(
            children: [
              const CircleAvatar(
                radius: 26,
                backgroundColor: Color(0xFFE3EDFA),
                child: Text('AL',
                    style: TextStyle(
                        color: Color(0xFF185FA5),
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ana López',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15)),
                    Text('Plomería · Fuga de agua en cocina',
                        style:
                            TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.phone,
                    color: Color(0xFF185FA5), size: 22),
                onPressed: () {},
              ),
            ],
          ),
          const Divider(height: 22),
          _DetailRow(
              Icons.location_on_outlined,
              'Dirección',
              'Col. Las Palmas, Blvd. Morazán'),
          const Divider(height: 20),
          _DetailRow(Icons.schedule, 'Inicio', '10:30 AM'),
          const Divider(height: 20),
          _DetailRow(Icons.payments_outlined, 'Tarifa base',
              'L. 350/hora'),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _DetailRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF185FA5)),
        const SizedBox(width: 8),
        Text('$label: ',
            style: const TextStyle(color: Colors.grey, fontSize: 13)),
        Expanded(
          child: Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w500, fontSize: 13),
              overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}

// ── Section card wrapper ────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(12),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

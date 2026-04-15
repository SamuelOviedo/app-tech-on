import 'package:flutter/material.dart';

class TechnicianEarningsScreen extends StatelessWidget {
  const TechnicianEarningsScreen({super.key});

  static const _primary = Color(0xFF185FA5);
  static const _commissionRate = 0.25;

  static const _history = [
    _EarningEntry(
      date: '14 abr 2026',
      client: 'Ana López',
      service: 'Reparación de tubería',
      grossAmount: 525.0,
      icon: Icons.plumbing,
    ),
    _EarningEntry(
      date: '14 abr 2026',
      client: 'José Reyes',
      service: 'Reparación de llave de paso',
      grossAmount: 280.0,
      icon: Icons.plumbing,
    ),
    _EarningEntry(
      date: '14 abr 2026',
      client: 'María Castro',
      service: 'Instalación de ducha',
      grossAmount: 245.0,
      icon: Icons.plumbing,
    ),
    _EarningEntry(
      date: '13 abr 2026',
      client: 'Roberto Núñez',
      service: 'Fuga en lavamanos',
      grossAmount: 350.0,
      icon: Icons.plumbing,
    ),
    _EarningEntry(
      date: '13 abr 2026',
      client: 'Sandra Mejía',
      service: 'Sustitución de tubería',
      grossAmount: 700.0,
      icon: Icons.plumbing,
    ),
    _EarningEntry(
      date: '12 abr 2026',
      client: 'Luis Aguilar',
      service: 'Reparación de inodoro',
      grossAmount: 420.0,
      icon: Icons.plumbing,
    ),
  ];

  double get _totalGross =>
      _history.fold(0, (s, e) => s + e.grossAmount);
  double get _totalCommission => _totalGross * _commissionRate;
  double get _totalNet => _totalGross - _totalCommission;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(title: const Text('Mis Ganancias')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Summary card ─────────────────────────────────────────────
            _EarningsSummaryCard(
              totalGross: _totalGross,
              totalCommission: _totalCommission,
              totalNet: _totalNet,
            ),
            const SizedBox(height: 20),

            // ── Commission explanation ────────────────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF185FA5).withAlpha(18),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline,
                      size: 16, color: _primary),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'TechOn deduce el 25% de comisión por cada servicio completado.',
                      style:
                          TextStyle(color: _primary, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── History list ─────────────────────────────────────────────
            const Text(
              'Historial de pagos',
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E)),
            ),
            const SizedBox(height: 12),
            ..._history.map((e) => _EarningCard(entry: e)),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// ── Summary card ────────────────────────────────────────────────────────────

class _EarningsSummaryCard extends StatelessWidget {
  final double totalGross;
  final double totalCommission;
  final double totalNet;

  const _EarningsSummaryCard({
    required this.totalGross,
    required this.totalCommission,
    required this.totalNet,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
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
            'Total recibido (últimos 3 días)',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 6),
          Text(
            'L. ${totalNet.toStringAsFixed(2)}',
            style: const TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.bold,
                letterSpacing: 1),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _StatChip(
                  label: 'Bruto generado',
                  value: 'L. ${totalGross.toStringAsFixed(2)}'),
              const SizedBox(width: 12),
              _StatChip(
                  label: 'Comisión (25%)',
                  value: '− L. ${totalCommission.toStringAsFixed(2)}',
                  valueColor: Colors.redAccent[100]!),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _StatChip({
    required this.label,
    required this.value,
    this.valueColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(26),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
                  const TextStyle(color: Colors.white60, fontSize: 11)),
          const SizedBox(height: 2),
          Text(value,
              style: TextStyle(
                  color: valueColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 13)),
        ],
      ),
    );
  }
}

// ── Earning card ────────────────────────────────────────────────────────────

class _EarningCard extends StatelessWidget {
  final _EarningEntry entry;
  const _EarningCard({required this.entry});

  static const _commissionRate = 0.25;
  static const _primary = Color(0xFF185FA5);

  @override
  Widget build(BuildContext context) {
    final commission = entry.grossAmount * _commissionRate;
    final net = entry.grossAmount - commission;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 6,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _primary.withAlpha(22),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(entry.icon, color: _primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.service,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                Text(entry.client,
                    style: const TextStyle(
                        color: Colors.grey, fontSize: 12)),
                Text(entry.date,
                    style: const TextStyle(
                        color: Colors.grey, fontSize: 11)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'L. ${net.toStringAsFixed(2)}',
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Color(0xFF1A1A2E)),
              ),
              Text(
                '− L. ${commission.toStringAsFixed(2)} com.',
                style: TextStyle(
                    color: Colors.red[400], fontSize: 11),
              ),
              Text(
                'Bruto: L. ${entry.grossAmount.toStringAsFixed(2)}',
                style:
                    const TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Data model ──────────────────────────────────────────────────────────────

class _EarningEntry {
  final String date;
  final String client;
  final String service;
  final double grossAmount;
  final IconData icon;

  const _EarningEntry({
    required this.date,
    required this.client,
    required this.service,
    required this.grossAmount,
    required this.icon,
  });
}

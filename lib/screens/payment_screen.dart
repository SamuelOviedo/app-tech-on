import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  static const _primary = Color(0xFF185FA5);
  int _selectedMethod = 0;

  static const _methods = [
    _PayMethod(Icons.money_rounded, 'Efectivo',
        'Pago directo al técnico'),
    _PayMethod(Icons.credit_card_rounded, 'Tarjeta de crédito/débito',
        'Visa •••• 4521'),
    _PayMethod(Icons.account_balance_rounded, 'Transferencia bancaria',
        'Banco Atlántida'),
    _PayMethod(Icons.phone_android_rounded, 'Pago móvil',
        'Tigo Money / Tengo'),
  ];

  static const _serviceHours = 1.5;
  static const _ratePerHour = 350.0;
  static const _materials = 120.0;
  static const _serviceFee = 30.0;
  static const _isvRate = 0.15;

  double get _subtotal => _serviceHours * _ratePerHour;
  double get _isv => (_subtotal + _materials + _serviceFee) * _isvRate;
  double get _total => _subtotal + _materials + _serviceFee + _isv;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(title: const Text('Resumen de Pago')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service summary card
            _SummaryCard(
              subtotal: _subtotal,
              materials: _materials,
              serviceFee: _serviceFee,
              isv: _isv,
              total: _total,
            ),
            const SizedBox(height: 16),

            // Coupon field
            _CouponField(),
            const SizedBox(height: 20),

            // Payment methods
            const Text('Método de pago',
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            ...List.generate(_methods.length, (i) {
              final selected = _selectedMethod == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedMethod = i),
                child: _MethodTile(
                    method: _methods[i], selected: selected, index: i),
              );
            }),
            const SizedBox(height: 24),

            // Pay button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: Text(
                  'Confirmar pago  L. ${_total.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Center(child: _SecureBadge()),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ────────────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  final double subtotal;
  final double materials;
  final double serviceFee;
  final double isv;
  final double total;

  const _SummaryCard({
    required this.subtotal,
    required this.materials,
    required this.serviceFee,
    required this.isv,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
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
          const Text('Resumen del servicio',
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 14),

          // Technician row
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF185FA5).withAlpha(22),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.plumbing,
                    color: Color(0xFF185FA5)),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Reparación de tubería',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15)),
                  Text('Carlos Mendoza  ·  1h 30min',
                      style: TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 10),

          _CostRow(
              label: 'Servicio (1.5 hrs × L. 350)',
              amount: subtotal),
          const SizedBox(height: 8),
          _CostRow(label: 'Materiales', amount: materials),
          const SizedBox(height: 8),
          _CostRow(label: 'Cargo por servicio', amount: serviceFee),
          const SizedBox(height: 8),
          _CostRow(label: 'ISV (15%)', amount: isv),
          const Divider(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total a pagar',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 17)),
              Text(
                'L. ${total.toStringAsFixed(2)}',
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Color(0xFF185FA5)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CostRow extends StatelessWidget {
  final String label;
  final double amount;
  const _CostRow({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        Text('L. ${amount.toStringAsFixed(2)}',
            style:
                const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _CouponField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
          const Icon(Icons.local_offer_outlined,
              color: Color(0xFF185FA5), size: 20),
          const SizedBox(width: 10),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Código de descuento',
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('Aplicar',
                style: TextStyle(
                    color: Color(0xFF185FA5),
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  final _PayMethod method;
  final bool selected;
  final int index;
  const _MethodTile(
      {required this.method, required this.selected, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: selected
              ? const Color(0xFF185FA5)
              : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 4,
              offset: const Offset(0, 1))
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: selected
                  ? const Color(0xFF185FA5).withAlpha(24)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              method.icon,
              color: selected ? const Color(0xFF185FA5) : Colors.grey[500],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(method.label,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                Text(method.subtitle,
                    style:
                        const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected
                    ? const Color(0xFF185FA5)
                    : Colors.grey[400]!,
                width: 2,
              ),
            ),
            child: selected
                ? Center(
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Color(0xFF185FA5),
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
        ],
      ),
    );
  }
}

class _SecureBadge extends StatelessWidget {
  const _SecureBadge();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Icon(Icons.lock_outline, size: 14, color: Colors.grey),
        SizedBox(width: 4),
        Text('Pago seguro con cifrado SSL',
            style: TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}

class _PayMethod {
  final IconData icon;
  final String label;
  final String subtitle;
  const _PayMethod(this.icon, this.label, this.subtitle);
}

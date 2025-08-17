import 'package:flutter/material.dart';

class TariffCard extends StatelessWidget {
  final double tariffPerKWh;
  final ValueChanged<double> onChanged;

  const TariffCard({
    super.key,
    required this.tariffPerKWh,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(theme),
            const SizedBox(height: 16),
            _buildInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.electric_bolt,
            color: theme.colorScheme.onPrimaryContainer,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Tarif Listrik',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildInput() {
    return TextFormField(
      initialValue: tariffPerKWh.toStringAsFixed(0),
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        prefixText: 'Rp ',
        suffixText: '/kWh',
        hintText: '1500',
        helperText: 'Tarif PLN rata-rata Rp 1.500/kWh',
      ),
      onChanged: (value) {
        final newValue = double.tryParse(value.replaceAll(',', '.'));
        if (newValue != null) {
          onChanged(newValue);
        }
      },
    );
  }
}

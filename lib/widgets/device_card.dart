import 'package:flutter/material.dart';
import '../models/appliance.dart';
import '../utils/device_icon_helper.dart';

class DeviceCard extends StatelessWidget {
  final Appliance appliance;
  final int index;
  final VoidCallback onDelete;
  final VoidCallback onChanged;

  const DeviceCard({
    super.key,
    required this.appliance,
    required this.index,
    required this.onDelete,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, theme),
            const SizedBox(height: 16),
            _buildInputFields(context),
            const SizedBox(height: 12),
            _buildConsumptionInfo(context, theme),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ThemeData theme) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.tertiaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            DeviceIconHelper.getDeviceIcon(appliance.name),
            color: theme.colorScheme.onTertiaryContainer,
            size: 18,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextFormField(
            initialValue: appliance.name,
            decoration: const InputDecoration(
              labelText: 'Nama Perangkat',
              border: InputBorder.none,
            ),
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            onChanged: (value) {
              appliance.name = value;
              onChanged();
            },
          ),
        ),
        IconButton(
          onPressed: onDelete,
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Hapus perangkat',
        ),
      ],
    );
  }

  Widget _buildInputFields(BuildContext context) {
    return Column(
      children: [
        // First row: Quantity and Watt
        Row(
          children: [
            Expanded(
              child: TextFormField(
                initialValue: appliance.quantity.toString(),
                decoration: const InputDecoration(
                  labelText: 'Jumlah',
                  prefixIcon: Icon(Icons.numbers),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 12,
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  appliance.quantity =
                      int.tryParse(value) ?? appliance.quantity;
                  onChanged();
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                initialValue: appliance.watt.toStringAsFixed(0),
                decoration: const InputDecoration(
                  labelText: 'Watt per Unit',
                  prefixIcon: Icon(Icons.flash_on),
                  suffixText: 'W',
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 12,
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  appliance.watt =
                      double.tryParse(value.replaceAll(',', '.')) ??
                      appliance.watt;
                  onChanged();
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Second row: Hours per day (full width for better visibility)
        TextFormField(
          initialValue: appliance.hoursPerDay.toStringAsFixed(1),
          decoration: const InputDecoration(
            labelText: 'Jam Penggunaan per Hari',
            prefixIcon: Icon(Icons.schedule),
            suffixText: 'jam',
            contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            helperText: 'Masukkan berapa jam perangkat digunakan per hari',
          ),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            appliance.hoursPerDay =
                double.tryParse(value.replaceAll(',', '.')) ??
                appliance.hoursPerDay;
            onChanged();
          },
        ),
      ],
    );
  }

  Widget _buildConsumptionInfo(BuildContext context, ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.analytics_outlined,
            size: 16,
            color: theme.colorScheme.onPrimaryContainer,
          ),
          const SizedBox(width: 8),
          Text(
            'Konsumsi: ${appliance.dailyKWh.toStringAsFixed(2)} kWh/hari',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

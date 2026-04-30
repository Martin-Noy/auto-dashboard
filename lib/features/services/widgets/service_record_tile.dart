import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/models/service_record.dart';

/// Widget presentacional puro — tile para un registro de service.
/// No accede a providers. Recibe el label del tipo como parámetro.
class ServiceRecordTile extends StatelessWidget {
  const ServiceRecordTile({
    super.key,
    required this.record,
    required this.typeLabel,
    required this.onTap,
  });

  final ServiceRecord record;
  final String typeLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dateStr =
        DateFormat('dd/MM/yyyy').format(record.serviceDate.toLocal());

    return ListTile(
      key: ValueKey('service_tile_${record.id}'),
      title: Text(typeLabel),
      subtitle: Text('$dateStr · ${record.kmAtService} km'),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

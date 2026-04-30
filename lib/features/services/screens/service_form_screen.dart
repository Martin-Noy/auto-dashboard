import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../domain/models/maintenance_type.dart';
import '../../../domain/models/service_record.dart';
import '../../../domain/models/vehicle.dart';
import '../providers/maintenance_type_providers.dart';
import '../providers/service_record_mutation_provider.dart';
import '../providers/service_record_providers.dart';
import '../../vehicles/providers/vehicle_providers.dart';

// ─── Container ───────────────────────────────────────────────────────────────

/// Pantalla de formulario. Modo edición cuando [serviceId] != null.
class ServiceFormScreen extends ConsumerStatefulWidget {
  const ServiceFormScreen({
    super.key,
    required this.vehicleId,
    this.serviceId,
  });

  final int vehicleId;
  final int? serviceId;

  @override
  ConsumerState<ServiceFormScreen> createState() => _ServiceFormScreenState();
}

class _ServiceFormScreenState extends ConsumerState<ServiceFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _kmController = TextEditingController();
  final _costController = TextEditingController();
  final _notesController = TextEditingController();

  MaintenanceType? _selectedType;
  DateTime? _selectedDate;
  bool _initialized = false;

  bool get _isEditMode => widget.serviceId != null;

  @override
  void dispose() {
    _kmController.dispose();
    _costController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _prefillFromRecord(ServiceRecord record, List<MaintenanceType> types) {
    if (_initialized) return;
    _selectedType = types.firstWhere(
      (t) => t.id == record.maintenanceTypeId,
      orElse: () => types.first,
    );
    _selectedDate = record.serviceDate;
    _kmController.text = record.kmAtService.toString();
    if (record.cost != null) {
      _costController.text = record.cost!.toStringAsFixed(2);
    }
    if (record.notes != null) {
      _notesController.text = record.notes!;
    }
    _initialized = true;
  }

  void _prefillDefaults(Vehicle vehicle) {
    if (_initialized) return;
    _selectedDate = DateTime.now();
    _kmController.text = vehicle.currentKm.toString();
    _initialized = true;
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDate == null || _selectedType == null) return;

    final km = int.parse(_kmController.text);
    final cost = _costController.text.isEmpty
        ? null
        : double.tryParse(_costController.text);
    final notes =
        _notesController.text.isEmpty ? null : _notesController.text.trim();

    final record = ServiceRecord(
      id: widget.serviceId ?? 0,
      vehicleId: widget.vehicleId,
      maintenanceTypeId: _selectedType!.id,
      serviceDate: _selectedDate!.toUtc(),
      kmAtService: km,
      cost: cost,
      notes: notes,
    );

    final notifier = ref.read(serviceRecordMutationProvider.notifier);
    if (_isEditMode) {
      await notifier.updateRecord(record);
    } else {
      await notifier.add(record);
    }

    if (mounted) {
      context.go('/vehicles/${widget.vehicleId}/services');
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehicleAsync = ref.watch(vehicleByIdProvider(widget.vehicleId));
    final typesAsync = ref.watch(maintenanceTypesProvider);

    return vehicleAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        body: Center(child: Text('Error: $err')),
      ),
      data: (vehicle) {
        if (vehicle == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Vehículo no encontrado')),
          );
        }
        return typesAsync.when(
          loading: () => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          error: (err, _) => Scaffold(
            body: Center(child: Text('Error: $err')),
          ),
          data: (types) {
            if (_isEditMode) {
              final recordAsync = ref.watch(
                serviceRecordByIdProvider(
                  widget.vehicleId,
                  widget.serviceId!,
                ),
              );
              return recordAsync.when(
                loading: () => const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                ),
                error: (err, _) => Scaffold(
                  body: Center(child: Text('Error: $err')),
                ),
                data: (record) {
                  if (record != null) {
                    _prefillFromRecord(record, types);
                  }
                  return _buildForm(context, vehicle, types);
                },
              );
            }
            _prefillDefaults(vehicle);
            return _buildForm(context, vehicle, types);
          },
        );
      },
    );
  }

  Widget _buildForm(
    BuildContext context,
    Vehicle vehicle,
    List<MaintenanceType> types,
  ) {
    return ServiceFormBody(
      formKey: _formKey,
      kmController: _kmController,
      costController: _costController,
      notesController: _notesController,
      types: types,
      selectedType: _selectedType,
      selectedDate: _selectedDate,
      isEditMode: _isEditMode,
      onTypeChanged: (t) => setState(() => _selectedType = t),
      onDateTap: () => _selectDate(context),
      onSubmit: _submit,
    );
  }
}

// ─── Presentational ──────────────────────────────────────────────────────────

class ServiceFormBody extends StatelessWidget {
  const ServiceFormBody({
    super.key,
    required this.formKey,
    required this.kmController,
    required this.costController,
    required this.notesController,
    required this.types,
    required this.selectedType,
    required this.selectedDate,
    required this.isEditMode,
    required this.onTypeChanged,
    required this.onDateTap,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController kmController;
  final TextEditingController costController;
  final TextEditingController notesController;
  final List<MaintenanceType> types;
  final MaintenanceType? selectedType;
  final DateTime? selectedDate;
  final bool isEditMode;
  final void Function(MaintenanceType?) onTypeChanged;
  final VoidCallback onDateTap;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final dateStr = selectedDate != null
        ? DateFormat('dd/MM/yyyy').format(selectedDate!)
        : 'Seleccionar fecha';

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'Editar servicio' : 'Agregar servicio'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Tipo de mantenimiento
              DropdownButtonFormField<MaintenanceType>(
                key: const Key('service_type_dropdown'),
                initialValue: selectedType,
                decoration: const InputDecoration(
                  labelText: 'Tipo de mantenimiento',
                ),
                items: types
                    .map(
                      (t) => DropdownMenuItem(
                        value: t,
                        child: Text(t.nameEs),
                      ),
                    )
                    .toList(),
                onChanged: onTypeChanged,
                validator: (v) =>
                    v == null ? 'Seleccioná el tipo de mantenimiento' : null,
              ),
              const SizedBox(height: 12),

              // Fecha
              FormField<DateTime>(
                key: const Key('service_date_field'),
                initialValue: selectedDate,
                validator: (_) =>
                    selectedDate == null ? 'Seleccioná la fecha' : null,
                builder: (state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: onDateTap,
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Fecha',
                            errorText: state.errorText,
                          ),
                          child: Text(dateStr),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),

              // Kilometraje
              TextFormField(
                key: const Key('service_km_field'),
                controller: kmController,
                decoration: const InputDecoration(
                  labelText: 'Kilometraje',
                  suffixText: 'km',
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingresá el kilometraje';
                  final km = int.tryParse(v);
                  if (km == null || km < 0) {
                    return 'El kilometraje debe ser mayor o igual a 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Costo (opcional)
              TextFormField(
                key: const Key('service_cost_field'),
                controller: costController,
                decoration: const InputDecoration(
                  labelText: 'Costo (opcional)',
                  prefixText: '\$',
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 12),

              // Notas (opcional)
              TextFormField(
                key: const Key('service_notes_field'),
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notas (opcional)',
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),

              FilledButton(
                onPressed: onSubmit,
                child: Text(isEditMode ? 'Guardar cambios' : 'Agregar servicio'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

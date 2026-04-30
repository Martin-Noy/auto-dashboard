import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/models/vehicle.dart';
import '../providers/vehicle_providers.dart';
import '../providers/vehicle_mutation_provider.dart';

// ─── Labels de combustible ────────────────────────────────────────────────────

const _fuelTypes = ['nafta', 'diesel', 'híbrido', 'eléctrico'];

const _fuelLabels = {
  'nafta': 'Nafta',
  'diesel': 'Diesel',
  'híbrido': 'Híbrido',
  'eléctrico': 'Eléctrico',
};

bool _fuelSupportsGnc(String? fuelType) =>
    fuelType == 'nafta' || fuelType == 'diesel';

// ─── Container ───────────────────────────────────────────────────────────────

/// Pantalla de formulario. Modo edición cuando [vehicleId] != null.
class VehicleFormScreen extends ConsumerStatefulWidget {
  const VehicleFormScreen({super.key, this.vehicleId});

  final int? vehicleId;

  @override
  ConsumerState<VehicleFormScreen> createState() => _VehicleFormScreenState();
}

class _VehicleFormScreenState extends ConsumerState<VehicleFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _makeController = TextEditingController();
  final _modelController = TextEditingController();
  final _yearController = TextEditingController();
  final _kmController = TextEditingController();

  String? _selectedFuelType;
  bool _hasGnc = false;
  bool _initialized = false;

  bool get _isEditMode => widget.vehicleId != null;

  @override
  void dispose() {
    _makeController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _kmController.dispose();
    super.dispose();
  }

  void _prefillFrom(Vehicle vehicle) {
    if (_initialized) return;
    _makeController.text = vehicle.make;
    _modelController.text = vehicle.model;
    _yearController.text = vehicle.year.toString();
    _kmController.text = vehicle.currentKm.toString();
    _selectedFuelType = vehicle.fuelType;
    _hasGnc = vehicle.hasGnc;
    _initialized = true;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now().toUtc();
    final vehicle = Vehicle(
      id: widget.vehicleId ?? 0,
      make: _makeController.text.trim(),
      model: _modelController.text.trim(),
      year: int.parse(_yearController.text),
      fuelType: _selectedFuelType!,
      hasGnc: _fuelSupportsGnc(_selectedFuelType) ? _hasGnc : false,
      currentKm: int.parse(_kmController.text),
      lastKmUpdateAt: now,
      createdAt: now,
    );

    final notifier = ref.read(vehicleMutationProvider.notifier);
    if (_isEditMode) {
      await notifier.updateVehicle(vehicle);
    } else {
      await notifier.addVehicle(vehicle);
    }

    if (mounted) context.go('/vehicles');
  }

  @override
  Widget build(BuildContext context) {
    if (_isEditMode) {
      final vehicleAsync = ref.watch(vehicleByIdProvider(widget.vehicleId!));
      return vehicleAsync.when(
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (err, _) => Scaffold(
          body: Center(child: Text('Error: $err')),
        ),
        data: (vehicle) {
          if (vehicle != null) _prefillFrom(vehicle);
          return _buildForm(context);
        },
      );
    }
    return _buildForm(context);
  }

  Widget _buildForm(BuildContext context) {
    final makes = ref.watch(vehicleMakesProvider);
    final selectedMake = _makeController.text;
    final models = ref.watch(vehicleModelsProvider(selectedMake));

    return VehicleFormBody(
      formKey: _formKey,
      makeController: _makeController,
      modelController: _modelController,
      yearController: _yearController,
      kmController: _kmController,
      selectedFuelType: _selectedFuelType,
      hasGnc: _hasGnc,
      makes: makes,
      models: models,
      isEditMode: _isEditMode,
      onFuelTypeChanged: (value) =>
          setState(() => _selectedFuelType = value),
      onGncChanged: (value) => setState(() => _hasGnc = value),
      onMakeChanged: () => setState(() {}), // rebuild para modelos
      onSubmit: _submit,
    );
  }
}

// ─── Presentational ──────────────────────────────────────────────────────────

/// Widget presentacional puro — recibe todo via parámetros, no toca providers.
class VehicleFormBody extends StatelessWidget {
  const VehicleFormBody({
    super.key,
    required this.formKey,
    required this.makeController,
    required this.modelController,
    required this.yearController,
    required this.kmController,
    required this.selectedFuelType,
    required this.hasGnc,
    required this.makes,
    required this.models,
    required this.isEditMode,
    required this.onFuelTypeChanged,
    required this.onGncChanged,
    required this.onMakeChanged,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController makeController;
  final TextEditingController modelController;
  final TextEditingController yearController;
  final TextEditingController kmController;
  final String? selectedFuelType;
  final bool hasGnc;
  final List<String> makes;
  final List<String> models;
  final bool isEditMode;
  final void Function(String?) onFuelTypeChanged;
  final void Function(bool) onGncChanged;
  final VoidCallback onMakeChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final currentYear = DateTime.now().year;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'Editar vehículo' : 'Agregar vehículo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Marca — Autocomplete
              _AutocompleteField(
                controller: makeController,
                label: 'Marca',
                suggestions: makes,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Ingresá la marca' : null,
                onSelected: (_) => onMakeChanged(),
              ),
              const SizedBox(height: 12),

              // Modelo — Autocomplete
              _AutocompleteField(
                controller: modelController,
                label: 'Modelo',
                suggestions: models,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Ingresá el modelo' : null,
              ),
              const SizedBox(height: 12),

              // Año
              TextFormField(
                controller: yearController,
                decoration: const InputDecoration(labelText: 'Año'),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingresá el año';
                  final year = int.tryParse(v);
                  if (year == null) return 'Año inválido';
                  if (year < 1950 || year > currentYear + 1) {
                    return 'El año debe estar entre 1950 y ${currentYear + 1}';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Tipo de combustible
              DropdownButtonFormField<String>(
                initialValue: selectedFuelType,
                decoration:
                    const InputDecoration(labelText: 'Tipo de combustible'),
                items: _fuelTypes
                    .map(
                      (f) => DropdownMenuItem(
                        value: f,
                        child: Text(_fuelLabels[f] ?? f),
                      ),
                    )
                    .toList(),
                onChanged: onFuelTypeChanged,
                validator: (v) =>
                    v == null ? 'Seleccioná el tipo de combustible' : null,
              ),
              const SizedBox(height: 12),

              // GNC — sólo visible para nafta o diesel
              if (_fuelSupportsGnc(selectedFuelType))
                SwitchListTile(
                  title: const Text('¿Tiene GNC?'),
                  value: hasGnc,
                  onChanged: onGncChanged,
                  contentPadding: EdgeInsets.zero,
                ),

              const SizedBox(height: 12),

              // Kilometraje actual
              TextFormField(
                controller: kmController,
                decoration:
                    const InputDecoration(labelText: 'Kilometraje actual', suffixText: 'km'),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingresá el kilometraje';
                  final km = int.tryParse(v);
                  if (km == null || km < 0) return 'Kilometraje inválido';
                  return null;
                },
              ),
              const SizedBox(height: 24),

              FilledButton(
                onPressed: onSubmit,
                child:
                    Text(isEditMode ? 'Guardar cambios' : 'Agregar vehículo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

/// Campo de texto con autocomplete. Permite texto libre (no fuerza selección).
class _AutocompleteField extends StatelessWidget {
  const _AutocompleteField({
    required this.controller,
    required this.label,
    required this.suggestions,
    required this.validator,
    this.onSelected,
  });

  final TextEditingController controller;
  final String label;
  final List<String> suggestions;
  final String? Function(String?) validator;
  final void Function(String)? onSelected;

  @override
  Widget build(BuildContext context) {
    return Autocomplete<String>(
      optionsBuilder: (textEditingValue) {
        if (textEditingValue.text.isEmpty) return const Iterable.empty();
        return suggestions.where(
          (s) => s.toLowerCase().contains(
                textEditingValue.text.toLowerCase(),
              ),
        );
      },
      onSelected: (value) {
        controller.text = value;
        onSelected?.call(value);
      },
      fieldViewBuilder: (ctx, fieldController, focusNode, onSubmitted) {
        // Sincronizamos el controller externo con el interno del Autocomplete
        fieldController.text = controller.text;
        return TextFormField(
          controller: fieldController,
          focusNode: focusNode,
          decoration: InputDecoration(labelText: label),
          onChanged: (value) => controller.text = value,
          validator: (_) => validator(controller.text),
          onFieldSubmitted: (_) => onSubmitted(),
        );
      },
    );
  }
}

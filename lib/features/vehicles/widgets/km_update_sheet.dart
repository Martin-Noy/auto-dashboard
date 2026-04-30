import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Bottom sheet presentacional para actualizar el kilometraje de un vehículo.
///
/// Recibe [currentKm] para validación y [onConfirm] que se llama con
/// el nuevo valor sólo cuando es válido (>= currentKm).
class KmUpdateSheet extends StatefulWidget {
  const KmUpdateSheet({
    super.key,
    required this.currentKm,
    required this.onConfirm,
  });

  final int currentKm;
  final void Function(int newKm) onConfirm;

  @override
  State<KmUpdateSheet> createState() => _KmUpdateSheetState();
}

class _KmUpdateSheetState extends State<KmUpdateSheet> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Actualizar kilometraje',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Km actual: ${widget.currentKm}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Nuevo kilometraje',
                suffixText: 'km',
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              autofocus: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Ingresá el kilometraje';
                }
                final km = int.tryParse(value);
                if (km == null) {
                  return 'Ingresá un número válido';
                }
                if (km < widget.currentKm) {
                  return 'El km no puede ser menor al actual (${widget.currentKm})';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  widget.onConfirm(int.parse(_controller.text));
                }
              },
              child: const Text('Confirmar'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
          ],
        ),
      ),
    );
  }
}

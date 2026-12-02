import 'package:material_ui/material_ui.dart';

import 'service_item.dart';

class ServiceFormDialog extends StatefulWidget {
  final ServiceItem? existingService;
  final Future<void> Function(String title, String description, String iconName)
  onSave;

  const ServiceFormDialog({
    super.key,
    this.existingService,
    required this.onSave,
  });

  @override
  State<ServiceFormDialog> createState() => _ServiceFormDialogState();
}

class _ServiceFormDialogState extends State<ServiceFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late String _selectedIcon;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.existingService?.title ?? '',
    );
    _descController = TextEditingController(
      text: widget.existingService?.description ?? '',
    );
    _selectedIcon = widget.existingService?.iconName ?? 'build';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    try {
      await widget.onSave(
        _titleController.text,
        _descController.text,
        _selectedIcon,
      );
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingService != null;
    final colors = Theme.of(context).colorScheme;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(isEditing ? 'Edit Service' : 'New Service'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Service Title',
                  hintText: 'e.g., Electrical Inspection',
                ),
                validator: (val) => (val == null || val.trim().isEmpty)
                    ? 'Service title is required'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Briefly describe what this service covers...',
                ),
                validator: (val) => (val == null || val.trim().isEmpty)
                    ? 'Description is required'
                    : null,
              ),
              const SizedBox(height: 18),
              const Text(
                'Select Service Icon',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ServiceItem.availableIcons.entries.map((entry) {
                  final selected = _selectedIcon == entry.key;
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => setState(() => _selectedIcon = entry.key),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: selected
                            ? colors.primary
                            : colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        entry.value,
                        color: selected ? Colors.white : colors.onSurface,
                        size: 22,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _submit,
          child: Text(
            _isSaving ? 'Saving...' : (isEditing ? 'Update' : 'Add Service'),
          ),
        ),
      ],
    );
  }
}

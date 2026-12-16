import 'package:material_ui/material_ui.dart';

import '../utils/validators.dart';

class WeightDialog extends StatefulWidget {
  final double currentWeight;

  const WeightDialog({super.key, required this.currentWeight});

  @override
  State<WeightDialog> createState() => _WeightDialogState();
}

class _WeightDialogState extends State<WeightDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentWeight.toString());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(context, Validators.parseNumber(_controller.text));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        title: const Text('تحديث الوزن'),
        content: Form(
          key: _formKey,
          child: TextFormField(
            controller: _controller,
            autofocus: true,
            validator: Validators.weight,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onFieldSubmitted: (_) => _submit(),
            decoration: const InputDecoration(
              labelText: 'الوزن بالكيلوجرام',
              suffixText: 'KG',
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(onPressed: _submit, child: const Text('حفظ')),
        ],
      ),
    );
  }
}

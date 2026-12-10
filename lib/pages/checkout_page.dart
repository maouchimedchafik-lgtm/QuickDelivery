import 'package:flutter/material.dart';
import '../services/cart.dart';
import 'order_tracking_page.dart';
import '../services/profile.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController(text: deliveryAddress);

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    super.dispose();
  }

Future<void> _reviewDelivery() async {
  if (!_formKey.currentState!.validate()) {
    return;
  }

  final name = _nameController.text.trim();
  final address = _addressController.text.trim();

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Coordonnées de livraison'),
      content: Text('$name\n$address'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Modifier'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: const Text('Confirmer la commande'),
        ),
      ],
    ),
  );

  if (!mounted || confirmed != true) {
    return;
  }

  cart.clear();
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute<void>(
      builder: (context) => OrderTrackingPage(address: address),
    ),
    (route) => route.isFirst,
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Livraison')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Text(
                  'Où livrer ta commande ?',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Nom complet',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Entre ton nom complet.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _addressController,
                  keyboardType: TextInputType.streetAddress,
                  decoration: const InputDecoration(
                    labelText: 'Adresse de livraison',
                    hintText: 'Numéro, rue, ville et code postal',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Entre une adresse de livraison.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _reviewDelivery,
                  child: const Text('Vérifier les coordonnées'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
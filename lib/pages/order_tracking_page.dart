import 'package:flutter/material.dart';

class OrderTrackingPage extends StatefulWidget {
  const OrderTrackingPage({super.key, required this.address});

  final String address;

  @override
  State<OrderTrackingPage> createState() => _OrderTrackingPageState();
}

class _OrderTrackingPageState extends State<OrderTrackingPage> {
  static const statuses = [
    'Commande confirmée',
    'En cours de livraison',
    'Commande livrée',
  ];

  int currentStep = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDelivered = currentStep == statuses.length - 1;

    return Scaffold(
      appBar: AppBar(title: const Text('Suivi de commande')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                statuses[currentStep],
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('Livraison à ${widget.address}'),
              const SizedBox(height: 24),
              for (var index = 0; index < statuses.length; index++)
                ListTile(
                  leading: Icon(
                    index <= currentStep
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: index <= currentStep
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outline,
                  ),
                  title: Text(statuses[index]),
                  selected: index == currentStep,
                ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: isDelivered
                    ? null
                    : () => setState(() => currentStep++),
                child: const Text('Simuler l’étape suivante'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
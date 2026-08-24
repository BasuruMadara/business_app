import 'package:flutter/material.dart';

void main() => runApp(const BusinessApp());

class BusinessApp extends StatelessWidget {
  const BusinessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lanka Moto Services',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const CatalogScreen(),
    const OrderReservationScreen(),
    const PaymentScreen(),
    const ExtraServicesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.store), label: 'Catalog'),
          NavigationDestination(icon: Icon(Icons.event_note), label: 'Booking'),
          NavigationDestination(icon: Icon(Icons.payment), label: 'Payment'),
          NavigationDestination(icon: Icon(Icons.stars), label: 'Services+'),
        ],
      ),
    );
  }
}

// 1. Display of Services Component
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catalog & Services')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const CategoryChipHeader(),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: const Icon(Icons.motorcycle, size: 40, color: Colors.deepOrange),
              title: const Text('Cassia Gold Full Body Kit'),
              subtitle: const Text('LKR 45,000 | Premium Vinyl Wrap'),
              trailing: ElevatedButton(
                onPressed: () => showSnackBar(context, 'Added to Reservation list!'),
                child: const Text('Select'),
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.brush, size: 40, color: Colors.deepOrange),
              title: const Text('Custom "SRI LANKA" Decals'),
              subtitle: const Text('LKR 2,500 | Water-resistant'),
              trailing: ElevatedButton(
                onPressed: () => showSnackBar(context, 'Added to Reservation list!'),
                child: const Text('Select'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showSnackBar(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}

class CategoryChipHeader extends StatelessWidget {
  const CategoryChipHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      children: const [
        Chip(label: Text('All Services')),
        Chip(label: Text('Full Wraps')),
        Chip(label: Text('Custom Decals')),
      ],
    );
  }
}

// 2. Order Processing and Reservations Component
class OrderReservationScreen extends StatefulWidget {
  const OrderReservationScreen({super.key});

  @override
  State<OrderReservationScreen> createState() => _OrderReservationScreenState();
}

class _OrderReservationScreenState extends State<OrderReservationScreen> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order & Reservation Workflow')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Selected Item: Cassia Gold Full Body Kit', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Text('Scheduled Fitting Date: ${selectedDate.toLocal().toString().split(' ')[0]}'),
            ElevatedButton(
              onPressed: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                );
                if (picked != null) setState(() => selectedDate = picked);
              },
              child: const Text('Select Booking Date'),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (c) => AlertDialog(
                      title: const Text('Reservation Confirmed!'),
                      content: Text('Your fitting is scheduled for ${selectedDate.toLocal().toString().split(' ')[0]}.'),
                      actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('OK'))],
                    ),
                  );
                },
                child: const Text('Confirm Reservation'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. Online Payment Integration Component
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _method = 'Credit/Debit Card';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Secure Payment Integration')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Payment Option:', style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile(
              title: const Text('Credit / Debit Card'),
              value: 'Credit/Debit Card',
              groupValue: _method,
              onChanged: (val) => setState(() => _method = val!),
            ),
            RadioListTile(
              title: const Text('Digital Wallet (e.g., EzCash / Genie)'),
              value: 'Digital Wallet',
              groupValue: _method,
              onChanged: (val) => setState(() => _method = val!),
            ),
            const TextField(decoration: InputDecoration(labelText: 'Account / Card Number')),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Payment processed securely via $_method!')),
                  );
                },
                child: const Text('Process Secure Payment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 4. Attractive Additional Services Component
class ExtraServicesScreen extends StatelessWidget {
  const ExtraServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loyalty & Support')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.amber.shade200,
            child: const Text('⭐ Loyalty Balance: 250 Points (LKR 2,500 Discount Eligible)'),
          ),
          const SizedBox(height: 20),
          const Card(
            child: ListTile(
              leading: Icon(Icons.chat, color: Colors.blue),
              title: Text('Live Customer Support Chat'),
              subtitle: Text('Agent online. Tap to start messaging.'),
            ),
          ),
        ],
      ),
    );
  }
}
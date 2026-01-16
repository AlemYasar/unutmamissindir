
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  TimeOfDay quietStart = const TimeOfDay(hour: 18, minute: 0);
  TimeOfDay quietEnd = const TimeOfDay(hour: 8, minute: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ayarlar')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              title: const Text('Bildirimler'),
              subtitle: Text('Sessiz saatler: ${quietStart.format(context)} - ${quietEnd.format(context)}'),
              value: notificationsEnabled,
              onChanged: (v) => setState(() => notificationsEnabled = v),
            ),
          ),
          ListTile(
            title: const Text('Engellenen kişiler'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: const Text('JSON’yi dışarı aktar'),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';
import '../models/person.dart';
import 'package:url_launcher/url_launcher.dart';

class PersonDetailScreen extends StatelessWidget {
  final Person? person;
  const PersonDetailScreen({super.key, this.person});

  @override
  Widget build(BuildContext context) {
    final p = person ??
        const Person(
          name: 'Kişi',
          relation: 'yakın',
          labels: ['yakın arkadaş'],
          daysSinceLastInteraction: 365,
          channels: [CommChannel(type: ChannelType.phone, value: '+491234567890', allowed: true)],
        );

    return Scaffold(
      appBar: AppBar(title: Text(p.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              CircleAvatar(radius: 32, backgroundColor: Colors.blue.shade200),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  Text(p.relation),
                ],
              )
            ]),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('En son görüştüğün', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Text('Şubat 2023'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: _availableChannels(p.channels).map((c) => FilledButton.icon(
                        onPressed: () => _launch(c),
                        icon: Icon(_iconFor(c.type)),
                        label: Text(_labelFor(c.type)),
                      )).toList(),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Wrap(spacing: 8, children: p.labels.map((e) => Chip(label: Text(e))).toList()),
                    IconButton(onPressed: () {}, icon: const Icon(Icons.edit)),
                  ],
                ),
              ),
            ),
            const Spacer(),
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/message', arguments: p),
              child: const Text('Mesaj Gönder'),
            ),
          ],
        ),
      ),
    );
  }

  List<CommChannel> _availableChannels(List<CommChannel> all) {
    return all.where((c) {
      if (!c.allowed) return false;
      switch (c.type) {
        case ChannelType.phone:
        case ChannelType.whatsapp:
        case ChannelType.sms:
        case ChannelType.email:
          return (c.value != null && c.value!.isNotEmpty);
        case ChannelType.messenger:
          final ok = (c.isFacebookFriend == true) && (c.mutualAppConsent == true);
          return ok && (c.value != null && c.value!.isNotEmpty);
      }
    }).toList();
  }

  IconData _iconFor(ChannelType t) {
    switch (t) {
      case ChannelType.phone:
        return Icons.phone;
      case ChannelType.whatsapp:
        return Icons.whatsapp;
      case ChannelType.messenger:
        return Icons.message;
      case ChannelType.sms:
        return Icons.sms;
      case ChannelType.email:
        return Icons.email;
    }
  }

  String _labelFor(ChannelType t) {
    switch (t) {
      case ChannelType.phone:
        return 'Telefon';
      case ChannelType.whatsapp:
        return 'WhatsApp';
      case ChannelType.messenger:
        return 'Messenger';
      case ChannelType.sms:
        return 'SMS';
      case ChannelType.email:
        return 'E-posta';
    }
  }

  Future<void> _launch(CommChannel c) async {
    Uri? uri;
    switch (c.type) {
      case ChannelType.phone:
        uri = Uri.parse('tel:${c.value}');
        break;
      case ChannelType.whatsapp:
        uri = Uri.parse('https://wa.me/${c.value}');
        break;
      case ChannelType.messenger:
        uri = Uri.parse('https://m.me/${c.value}');
        break;
      case ChannelType.sms:
        uri = Uri.parse('sms:${c.value}');
        break;
      case ChannelType.email:
        uri = Uri.parse('mailto:${c.value}');
        break;
    }
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

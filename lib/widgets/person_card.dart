
import 'package:flutter/material.dart';
import '../models/person.dart';
import '../utils/score_calculator.dart';
import 'package:url_launcher/url_launcher.dart';

class PersonCard extends StatelessWidget {
  final Person person;
  final VoidCallback? onSnooze;
  final VoidCallback? onBlock;

  const PersonCard({super.key, required this.person, this.onSnooze, this.onBlock});

  @override
  Widget build(BuildContext context) {
    final months = person.daysSinceLastInteraction ~/ 30;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(radius: 28, backgroundColor: Colors.blue.shade200),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(person.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      Text(person.relation),
                      Text('En son ${months > 0 ? '$months ay' : 'yakın zamanda'} önce'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: () => _showContactOptions(context, person.channels),
                  icon: const Icon(Icons.phone),
                  label: const Text('Ara'),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: onSnooze,
                  child: const Text('Ertele'),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: onBlock,
                  child: const Text('Bir daha gösterme'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _showContactOptions(BuildContext context, List<CommChannel> channels) {
    final opts = _availableChannels(channels);
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(height: 4, width: 40, decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 12),
            ...opts.map((c) => ListTile(
                  leading: Icon(_iconFor(c.type)),
                  title: Text(_labelFor(c.type)),
                  onTap: () => _launch(c),
                )),
            const SizedBox(height: 12),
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
      // ignore: deprecated_member_use
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

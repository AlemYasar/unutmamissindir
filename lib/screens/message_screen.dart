
import 'package:flutter/material.dart';
import '../models/person.dart';
import 'package:url_launcher/url_launcher.dart';

class MessageScreen extends StatefulWidget {
  final Person? person;
  const MessageScreen({super.key, this.person});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  final List<String> templates = const [
    'Seni hatırladım 😊 – bir gün kahveye var mısın?',
    'Uzun zaman oldu, görüşelim mi?',
    'Merhaba! Umarım iyisindir.',
  ];
  late TextEditingController controller;
  ChannelType? selectedChannel;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: templates.first);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.person;
    final allowed = p != null ? _availableChannels(p.channels) : const <CommChannel>[];

    return Scaffold(
      appBar: AppBar(title: const Text('Mesaj Gönder')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Arkadaşına nazik bir hatırlatma gönder', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            ...templates.map((t) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: OutlinedButton(
                    onPressed: () => setState(() => controller.text = t),
                    child: Align(alignment: Alignment.centerLeft, child: Text(t)),
                  ),
                )),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(hintText: 'Kendi mesajını yaz...'),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: allowed.map((c) => ChoiceChip(
                label: Text(_labelFor(c.type)),
                selected: selectedChannel == c.type,
                onSelected: (_) => setState(() => selectedChannel = c.type),
              )).toList(),
            ),
            const Spacer(),
            FilledButton(
              onPressed: allowed.isEmpty ? null : () => _send(allowed),
              child: const Text('Gönder'),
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

  Future<void> _send(List<CommChannel> allowed) async {
    final channel = selectedChannel ?? (allowed.isNotEmpty ? allowed.first.type : null);
    if (channel == null) return;
    final target = allowed.firstWhere((c) => c.type == channel);
    final text = Uri.encodeComponent(controller.text);
    Uri? uri;
    switch (channel) {
      case ChannelType.phone:
        uri = Uri.parse('sms:${target.value}?body=$text');
        break;
      case ChannelType.whatsapp:
        uri = Uri.parse('https://wa.me/${target.value}?text=$text');
        break;
      case ChannelType.messenger:
        uri = Uri.parse('https://m.me/${target.value}');
        break;
      case ChannelType.sms:
        uri = Uri.parse('sms:${target.value}?body=$text');
        break;
      case ChannelType.email:
        uri = Uri.parse('mailto:${target.value}?subject=${Uri.encodeComponent('Selam')}&body=$text');
        break;
    }
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

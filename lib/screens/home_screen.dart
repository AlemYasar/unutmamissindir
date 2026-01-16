
import 'package:flutter/material.dart';
import '../models/person.dart';
import '../widgets/person_card.dart';
import '../utils/score_calculator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Person> people;

  @override
  void initState() {
    super.initState();
    people = [
      Person(
        name: 'Emre',
        relation: 'yakın',
        labels: ['yakın arkadaş'],
        daysSinceLastInteraction: 365,
        channels: const [
          CommChannel(type: ChannelType.phone, value: '+491234567890', allowed: true),
          CommChannel(type: ChannelType.whatsapp, value: '+491234567890', allowed: true),
          CommChannel(type: ChannelType.messenger, value: 'emre.username', allowed: true, isFacebookFriend: true, mutualAppConsent: true),
        ],
      ),
      Person(
        name: 'Ayşe',
        relation: 'aile',
        labels: ['çok önemli'],
        daysSinceLastInteraction: 180,
        channels: const [
          CommChannel(type: ChannelType.phone, value: '+905551112233', allowed: true),
          CommChannel(type: ChannelType.sms, value: '+905551112233', allowed: true),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    people.sort((a, b) => calculateScore(b).compareTo(calculateScore(a)));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bugün öneriler'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: people.length,
        itemBuilder: (context, index) {
          final p = people[index];
          return PersonCard(
            person: p,
            onSnooze: () => _snooze(p),
            onBlock: () => _block(p),
          );
        },
      ),
    );
  }

  void _snooze(Person p) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${p.name} ertelendi')));
  }

  void _block(Person p) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${p.name} bir daha gösterilmeyecek')));
  }
}

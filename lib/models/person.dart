
enum ChannelType { phone, whatsapp, messenger, sms, email }

class CommChannel {
  final ChannelType type;
  final String? value; // e.g., E.164 phone, messenger username, email address
  final bool allowed; // user granted permission & we have data
  final bool? isFacebookFriend; // messenger only
  final bool? mutualAppConsent; // messenger only

  const CommChannel({
    required this.type,
    this.value,
    this.allowed = false,
    this.isFacebookFriend,
    this.mutualAppConsent,
  });
}

class Person {
  final String name;
  final String relation; // 'aile', 'yakın', 'iş', 'okul', ...
  final List<String> labels;
  final int daysSinceLastInteraction;
  final bool mutualConsent; // general mutual consent in app
  final bool firstConsentByThem;
  final bool blocked;
  final bool snoozed;
  final int interactionTrendScore;
  final List<CommChannel> channels;

  const Person({
    required this.name,
    required this.relation,
    required this.labels,
    required this.daysSinceLastInteraction,
    this.mutualConsent = false,
    this.firstConsentByThem = false,
    this.blocked = false,
    this.snoozed = false,
    this.interactionTrendScore = 0,
    this.channels = const [],
  });
}

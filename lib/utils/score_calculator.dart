
import 'dart:math';
import '../models/person.dart';

double calculateScore(Person p) {
  if (p.blocked) return double.negativeInfinity;
  double score = 0;

  switch (p.relation) {
    case 'aile':
      score += 40;
      break;
    case 'yakın':
      score += 30;
      break;
    case 'iş':
      score += 20;
      break;
    case 'okul':
      score += 15;
      break;
    default:
      score += 10;
  }

  if (p.labels.contains('çok önemli')) score += 20;
  if (p.labels.contains('görüşmeyi özledim')) score += 10;

  if (p.daysSinceLastInteraction > 0) {
    final recency = 4 * log(p.daysSinceLastInteraction + 1);
    score += recency.clamp(0, 25);
  }

  score += p.interactionTrendScore;

  if (p.mutualConsent) score += 15;
  if (p.firstConsentByThem) score += 5;

  if (p.snoozed) score -= 20;

  return score;
}

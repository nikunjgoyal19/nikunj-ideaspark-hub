// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class IdeaTaxonomy {
  static const List<String> statuses = [
    'Idea',
    'Shortlisted',
    'Building',
    'Shipped',
  ];

  static const List<String> categories = [
    'AI & ML',
    'DevTools',
    'FinTech',
    'HealthTech',
    'EdTech',
    'Climate',
    'Web3',
    'Open Source',
  ];

  static const List<MapEntry<String, String>> sortOptions = [
    MapEntry('newest', 'Newest'),
    MapEntry('popular', 'Most Upvoted'),
    MapEntry('title', 'Title A–Z'),
  ];

  static Color statusColor(String status) {
    return switch (status) {
      'Shortlisted' => const Color(0xFF0EA5E9),
      'Building' => const Color(0xFFF59E0B),
      'Shipped' => const Color(0xFF10B981),
      _ => const Color(0xFF6366F1),
    };
  }

  static Color categoryColor(String category) {
    return switch (category) {
      'AI & ML' => const Color(0xFF8B5CF6),
      'DevTools' => const Color(0xFF3B82F6),
      'FinTech' => const Color(0xFF10B981),
      'HealthTech' => const Color(0xFFEC4899),
      'EdTech' => const Color(0xFFF59E0B),
      'Climate' => const Color(0xFF14B8A6),
      'Web3' => const Color(0xFFF97316),
      'Open Source' => const Color(0xFF6366F1),
      _ => const Color(0xFF64748B),
    };
  }

  static String? nextStatus(String current) {
    final index = statuses.indexOf(current);
    if (index < 0 || index >= statuses.length - 1) return null;
    return statuses[index + 1];
  }
}

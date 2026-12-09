import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Navlo marketing palette (MoveX branding kept in copy).
  static const Color orange = Color(0xFFC44021);
  static const Color ink = Color(0xFF1A1A1A);
  static const Color bar = Color(0xFF1A1A1A);
  static const Color surface = Color(0xFFF2EFE8);
  static const Color border = Color(0xFF1A1A1A);
  static const Color muted = Color(0xFF6B6558);
  static const Color mist = Color(0xFFE8E4DA);
  static const Color white = Color(0xFFFFFDF8);
  static const Color onBar = Color(0xFFCFC8BA);

  static const Color navy = orange;
  static const Color navyDeep = bar;
  static const Color headerFrom = bar;
  static const Color accentFrom = orange;
  static const Color accentTo = orange;
  static const Color amber = orange;
  static const Color onAccent = ink;
  static const Color onNeon = ink;
  static const Color amberSoft = Color(0xFFF6E4DE);
  static const Color navySoft = Color(0xFFF6E4DE);
  static const Color navyMuted = Color(0xFF9A958A);

  static const Color info = Color(0xFF3D5A6C);
  static const Color infoSoft = Color(0xFFE6EEF1);
  static const Color success = Color(0xFF2F6B4F);
  static const Color danger = Color(0xFFA33B32);
  static const Color successSoft = Color(0xFFE8F7EF);
  static const Color dangerSoft = Color(0xFFFDECEC);
  static const Color progress = Color(0xFFC44021);

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [orange, orange],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [orange, orange],
  );

  static Color statusBackground(String status) {
    switch (status) {
      case 'published':
      case 'assigned':
      case 'issued':
        return infoSoft;
      case 'awarded':
      case 'accepted':
      case 'completed':
      case 'delivered':
      case 'paid':
      case 'active':
        return successSoft;
      case 'submitted':
      case 'in_progress':
      case 'in_transit':
      case 'processing':
      case 'loaded':
      case 'arrived':
      case 'arrived_at_pickup':
      case 'pending_dispatch':
        return amberSoft;
      case 'cancelled':
      case 'expired':
      case 'rejected':
      case 'failed':
      case 'void':
      case 'suspended':
      case 'inactive':
        return dangerSoft;
      default:
        return mist;
    }
  }

  static Color statusForeground(String status) {
    switch (status) {
      case 'published':
      case 'assigned':
      case 'issued':
        return info;
      case 'awarded':
      case 'accepted':
      case 'completed':
      case 'delivered':
      case 'paid':
      case 'active':
        return success;
      case 'submitted':
      case 'in_progress':
      case 'in_transit':
      case 'processing':
      case 'loaded':
      case 'arrived':
      case 'arrived_at_pickup':
      case 'pending_dispatch':
        return progress;
      case 'cancelled':
      case 'expired':
      case 'rejected':
      case 'failed':
      case 'void':
      case 'suspended':
      case 'inactive':
        return danger;
      default:
        return muted;
    }
  }
}

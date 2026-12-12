import 'package:flutter/foundation.dart';

enum BookingStatus { upcoming, completed, cancelled }

class StudentAccount {
  final String fullName;
  final String studentId;
  final String school;
  final String email;

  const StudentAccount({
    required this.fullName,
    required this.studentId,
    required this.school,
    required this.email,
  });

  String get firstName {
  final parts = fullName.trim().split(RegExp(r'\s+'));
  return parts.isNotEmpty && parts.first.isNotEmpty ? parts.first : fullName;
}

  StudentAccount copyWith({
    String? fullName,
    String? studentId,
    String? school,
    String? email,
  }) {
    return StudentAccount(
      fullName: fullName ?? this.fullName,
      studentId: studentId ?? this.studentId,
      school: school ?? this.school,
      email: email ?? this.email,
    );
  }
}

class URideSession {
  static final ValueNotifier<StudentAccount> currentAccount =
      ValueNotifier<StudentAccount>(
    const StudentAccount(
      fullName: 'Sophia Doraemon',
      studentId: '2024-123456',
      school: 'National Teachers College',
      email: '2024-123456@ntc.edu.ph',
    ),
  );

  static void loginAs(String identifier) {
    final trimmed = identifier.trim();
    final current = currentAccount.value;

    if (trimmed.isEmpty) {
      currentAccount.value = StudentAccount(
        fullName: current.fullName,
        studentId: current.studentId,
        school: current.school,
        email: current.email,
      );
      return;
    }

    final isEmail = trimmed.contains('@');
    final basePart = isEmail ? trimmed.split('@').first : trimmed;
    final cleanName = basePart
        .replaceAll(RegExp(r'[._-]+'), ' ')
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .map(
          (part) => part[0].toUpperCase() + part.substring(1).toLowerCase(),
        )
        .join(' ');

    currentAccount.value = StudentAccount(
      fullName: cleanName.isNotEmpty ? cleanName : current.fullName,
      studentId: isEmail ? current.studentId : trimmed,
      school: current.school,
      email: isEmail ? trimmed : current.email,
    );
  }

  static void signIn({required String identifier, String? displayName}) {
    final raw = identifier.trim();
    final isEmail = raw.contains('@');
    final extractedId = isEmail ? raw.split('@').first : raw;
    final cleanId = extractedId.isEmpty ? currentAccount.value.studentId : extractedId;
    final resolvedName = (displayName != null && displayName.trim().isNotEmpty)
        ? displayName.trim()
        : (isEmail ? _nameFromEmailPrefix(extractedId) : 'Student $cleanId');

    currentAccount.value = currentAccount.value.copyWith(
      fullName: resolvedName,
      studentId: cleanId,
      email: isEmail ? raw : '$cleanId@ntc.edu.ph',
    );
  }

  static void signUp({
    required String fullName,
    required String studentId,
    required String school,
    required String email,
  }) {
    final cleanName = fullName.trim().isEmpty ? 'New Student' : fullName.trim();
    final cleanId = studentId.trim().isEmpty ? '2026-000001' : studentId.trim();
    final cleanSchool = school.trim().isEmpty
        ? 'National Teachers College'
        : school.trim();
    final cleanEmail =
        email.trim().isEmpty ? '$cleanId@ntc.edu.ph' : email.trim();

    currentAccount.value = StudentAccount(
      fullName: cleanName,
      studentId: cleanId,
      school: cleanSchool,
      email: cleanEmail,
    );
  }

  static String _nameFromEmailPrefix(String prefix) {
    final parts = prefix
        .replaceAll(RegExp(r'[._-]+'), ' ')
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .map((p) => p[0].toUpperCase() + p.substring(1).toLowerCase())
        .toList();
    return parts.isEmpty ? 'Student User' : parts.join(' ');
  }
}

class RouteStop {
  final String name;
  final String address;
  final String time;

  const RouteStop({
    required this.name,
    required this.address,
    required this.time,
  });
}

class ScheduleSlot {
  final String id;
  final String departureTime;
  final String arrivalTime;
  final int seatsLeft;

  const ScheduleSlot({
    required this.id,
    required this.departureTime,
    required this.arrivalTime,
    required this.seatsLeft,
  });
}

class ShuttleRoute {
  final String id;
  final String routeBadge;
  final String title;
  final String summaryPath;
  final double fare;
  final String estTravelTime;
  final String distance;
  final String plateNo;
  final String driverName;
  final List<RouteStop> stops;
  final List<ScheduleSlot> schedules;

  const ShuttleRoute({
    required this.id,
    required this.routeBadge,
    required this.title,
    required this.summaryPath,
    required this.fare,
    required this.estTravelTime,
    required this.distance,
    required this.plateNo,
    required this.driverName,
    required this.stops,
    required this.schedules,
  });
}

class BookingRecord {
  final String refNo;
  final ShuttleRoute route;
  final String dateLabel;
  final String timeLabel;
  final String pickupLocation;
  final String destination;
  final int seatNo;
  final double fare;
  final String paymentMethod;
  BookingStatus status;
  String? cancellationReason;

  BookingRecord({
    required this.refNo,
    required this.route,
    required this.dateLabel,
    required this.timeLabel,
    required this.pickupLocation,
    required this.destination,
    required this.seatNo,
    required this.fare,
    required this.paymentMethod,
    this.status = BookingStatus.upcoming,
    this.cancellationReason,
  });
}
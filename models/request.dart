// models/request.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Request {
  final String id;
  final String employeeId;
  final String employeeName;
  final String phoneNumber;
  final String nationality;
  final String profession;
  final String role;
  final String requestType;
  final String status;
  final String description;
  final DateTime requestDate;
  final DateTime? approvalDate;
  final String? approvedBy;

  Request({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.phoneNumber,
    required this.nationality,
    required this.profession,
    required this.role,
    required this.requestType,
    required this.status,
    required this.description,
    required this.requestDate,
    this.approvalDate,
    this.approvedBy,
  });

  // Convert to Firestore Map
  Map<String, dynamic> toFirestore() {
    return {
      'employeeId': employeeId,
      'employeeName': employeeName,
      'phoneNumber': phoneNumber,
      'nationality': nationality,
      'profession': profession,
      'role': role,
      'requestType': requestType,
      'status': status,
      'description': description,
      'requestDate': Timestamp.fromDate(requestDate),
      'approvalDate': approvalDate != null ? Timestamp.fromDate(approvalDate!) : null,
      'approvedBy': approvedBy,
    };
  }

  // Create from Firestore
  factory Request.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Request(
      id: documentId,
      employeeId: data['employeeId'] ?? '',
      employeeName: data['employeeName'] ?? '',
      phoneNumber: data['phoneNumber'] ?? '',
      nationality: data['nationality'] ?? '',
      profession: data['profession'] ?? '',
      role: data['role'] ?? '',
      requestType: data['requestType'] ?? '',
      status: data['status'] ?? 'pending',
      description: data['description'] ?? '',
      requestDate: data['requestDate'] != null
          ? (data['requestDate'] as Timestamp).toDate()
          : DateTime.now(),
      approvalDate: data['approvalDate'] != null
          ? (data['approvalDate'] as Timestamp).toDate()
          : null,
      approvedBy: data['approvedBy'],
    );
  }

  // Convert to Map (للاستخدام المحلي)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employeeId': employeeId,
      'employeeName': employeeName,
      'phoneNumber': phoneNumber,
      'nationality': nationality,
      'profession': profession,
      'role': role,
      'requestType': requestType,
      'status': status,
      'description': description,
      'requestDate': requestDate.toIso8601String(),
      'approvalDate': approvalDate?.toIso8601String(),
      'approvedBy': approvedBy,
    };
  }

  // Create from Map (للاستخدام المحلي)
  factory Request.fromJson(Map<String, dynamic> json) {
    return Request(
      id: json['id'] ?? '',
      employeeId: json['employeeId'] ?? '',
      employeeName: json['employeeName'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      nationality: json['nationality'] ?? '',
      profession: json['profession'] ?? '',
      role: json['role'] ?? '',
      requestType: json['requestType'] ?? '',
      status: json['status'] ?? 'pending',
      description: json['description'] ?? '',
      requestDate: json['requestDate'] != null
          ? DateTime.parse(json['requestDate'])
          : DateTime.now(),
      approvalDate: json['approvalDate'] != null
          ? DateTime.parse(json['approvalDate'])
          : null,
      approvedBy: json['approvedBy'],
    );
  }

  Request copyWith({
    String? id,
    String? employeeId,
    String? employeeName,
    String? phoneNumber,
    String? nationality,
    String? profession,
    String? role,
    String? requestType,
    String? status,
    String? description,
    DateTime? requestDate,
    DateTime? approvalDate,
    String? approvedBy,
  }) {
    return Request(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      nationality: nationality ?? this.nationality,
      profession: profession ?? this.profession,
      role: role ?? this.role,
      requestType: requestType ?? this.requestType,
      status: status ?? this.status,
      description: description ?? this.description,
      requestDate: requestDate ?? this.requestDate,
      approvalDate: approvalDate ?? this.approvalDate,
      approvedBy: approvedBy ?? this.approvedBy,
    );
  }

  // Helper method للحصول على لون الحالة
  Color get statusColor {
    switch (status.toLowerCase()) {
      case 'approved':
      case 'مقبول':
        return Colors.green;
      case 'rejected':
      case 'مرفوض':
        return Colors.red;
      case 'pending':
      case 'منتظر':
        return Colors.orange;
      case 'in_progress':
      case 'قيد التنفيذ':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  // Helper method للحصول على النص العربي للحالة
  String get statusArabic {
    switch (status.toLowerCase()) {
      case 'approved':
        return 'مقبول';
      case 'rejected':
        return 'مرفوض';
      case 'pending':
        return 'منتظر';
      case 'in_progress':
        return 'قيد التنفيذ';
      default:
        return status;
    }
  }

  // Helper method للحصول على النص العربي لنوع الطلب
  String get requestTypeArabic {
    switch (requestType.toLowerCase()) {
      case 'maintenance':
        return 'طلب صيانة';
      case 'transfer':
        return 'نقل أصول';
      case 'registration':
        return 'طلب تسجيل';
      case 'permission':
        return 'طلب إذن';
      default:
        return requestType;
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Request && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Request(id: $id, employeeName: $employeeName, requestType: $requestType, status: $status)';
  }
}
import 'package:intl/intl.dart';

/// Unified ledger row for `food_driver_wallet` (value) or `driver_wallet` (amount).
class DriverWalletEntryModel {
  final int id;
  final String driverId;
  final double amount;
  final bool sent;
  final bool viaStripe;
  final DateTime? date;
  final int? orderId;
  /// `food_driver_wallet` | `driver_wallet`
  final String sourceTable;

  DriverWalletEntryModel({
    required this.id,
    required this.driverId,
    required this.amount,
    this.sent = false,
    this.viaStripe = false,
    this.date,
    this.orderId,
    required this.sourceTable,
  });

  factory DriverWalletEntryModel.fromFoodJson(Map<String, dynamic> json) {
    return DriverWalletEntryModel(
      id: _parseInt(json['id']),
      driverId: json['driver_id']?.toString() ?? '',
      amount: _parseDouble(json['value'] ?? json['amount']),
      sent: json['sent'] == true,
      viaStripe: json['via_stripe'] == true,
      date: _parseDate(json['date']),
      orderId: json['order_id'] != null ? _parseInt(json['order_id']) : null,
      sourceTable: 'food_driver_wallet',
    );
  }

  factory DriverWalletEntryModel.fromRideJson(Map<String, dynamic> json) {
    return DriverWalletEntryModel(
      id: _parseInt(json['id']),
      driverId: json['driver_id']?.toString() ?? '',
      amount: _parseDouble(json['amount']),
      sent: json['sent'] == true,
      viaStripe: json['via_stripe'] == true,
      date: _parseDate(json['date']),
      orderId: json['order_id'] != null ? _parseInt(json['order_id']) : null,
      sourceTable: 'driver_wallet',
    );
  }

  bool get countsInBalance => !sent && !viaStripe;

  String get formattedAmount => '\$${amount.toStringAsFixed(2)}';

  String get formattedDate {
    if (date == null) return '—';
    return DateFormat('MMM dd, yyyy HH:mm').format(date!.toLocal());
  }

  static int _parseInt(dynamic v) {
    if (v == null) return 0;
    if (v is int) return v;
    if (v is num) return v.toInt();
    return int.tryParse(v.toString()) ?? 0;
  }

  static double _parseDouble(dynamic v) {
    if (v == null) return 0;
    if (v is num) return v.toDouble();
    return double.tryParse(v.toString()) ?? 0;
  }

  static DateTime? _parseDate(dynamic raw) {
    if (raw == null) return null;
    if (raw is DateTime) return raw;
    if (raw is String && raw.isNotEmpty) return DateTime.tryParse(raw);
    return null;
  }
}

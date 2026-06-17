class WithdrawalRequest {
  final double amount;
  final String walletAddress;
  final String network;

  WithdrawalRequest({
    required this.amount,
    required this.walletAddress,
    required this.network,
  });

  Map<String, dynamic> toJson() => {
    'amount': amount,
    'walletAddress': walletAddress,
    'network': network,
  };
}

class WithdrawalData {
  final String withdrawalId;
  final double amount;
  final double systemFee;
  final double amountToReceive;
  final String walletAddress;
  final String network;
  final String status;
  final String verificationStatus;
  final int otpExpiresInSeconds;

  WithdrawalData({
    required this.withdrawalId,
    required this.amount,
    required this.systemFee,
    required this.amountToReceive,
    required this.walletAddress,
    required this.network,
    required this.status,
    required this.verificationStatus,
    required this.otpExpiresInSeconds,
  });

  factory WithdrawalData.fromJson(Map<String, dynamic> json) {
    return WithdrawalData(
      withdrawalId: json['withdrawalId'] ?? '',
      amount: (json['amount'] is int)
          ? (json['amount'] as int).toDouble()
          : (json['amount'] as double? ?? 0.0),
      systemFee: (json['systemFee'] is int)
          ? (json['systemFee'] as int).toDouble()
          : (json['systemFee'] as double? ?? 0.0),
      amountToReceive: (json['amountToReceive'] is int)
          ? (json['amountToReceive'] as int).toDouble()
          : (json['amountToReceive'] as double? ?? 0.0),
      walletAddress: json['walletAddress'] ?? '',
      network: json['network'] ?? '',
      status: json['status'] ?? 'pending',
      verificationStatus: json['verificationStatus'] ?? 'otp_pending',
      otpExpiresInSeconds: json['otpExpiresInSeconds'] ?? 600,
    );
  }

  Map<String, dynamic> toJson() => {
    'withdrawalId': withdrawalId,
    'amount': amount,
    'systemFee': systemFee,
    'amountToReceive': amountToReceive,
    'walletAddress': walletAddress,
    'network': network,
    'status': status,
    'verificationStatus': verificationStatus,
    'otpExpiresInSeconds': otpExpiresInSeconds,
  };
}

class WithdrawalResponse {
  final bool success;
  final int statusCode;
  final String message;
  final WithdrawalData? data;

  WithdrawalResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    this.data,
  });
}

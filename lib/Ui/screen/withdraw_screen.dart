// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
// import 'package:apex_investment_project/Ui/screen/otp_verification_screen.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:apex_investment_project/services/transaction_service.dart';
// import 'package:apex_investment_project/services/withdraw_service.dart';

// class WithdrawScreen extends StatefulWidget {
//   const WithdrawScreen({super.key});

//   @override
//   State<WithdrawScreen> createState() => _WithdrawScreenState();
// }

// class _WithdrawScreenState extends State<WithdrawScreen> {
//   final _amountController = TextEditingController();
//   final _walletAddressController = TextEditingController();

//   double _availableBalance = 0;
//   double _platformFee = 0.0;
//   double _payableAmount = 0.0;
//   double _toP2PWallet = 0.0;
//   double _totalDeduction = 0.0;
//   String? profilePictureUrl;
//   String _selectedNetwork = 'BEP20';
//   bool _isSubmitting = false;

//   @override
//   void initState() {
//     super.initState();
//     _fetchProfilePicture();
//     _fetchAvailableBalance();
//   }

//   Future<void> _fetchProfilePicture() async {
//     try {
//       final token = await ApiClient.getToken();
//       final userId = await ApiClient.getUserId();
//       if (token != null && userId != null) {
//         final result = await TransactionService.fetchUserDetails(
//           userId: userId,
//           token: token,
//         );
//         if (result['success'] && mounted) {
//           final userData = result['data']['user'];
//           setState(() {
//             profilePictureUrl = userData?['profilePictureUrl'];
//           });
//         }
//       }
//     } catch (e) {
//       // Handle error silently
//     }
//   }

//   Future<void> _fetchAvailableBalance() async {
//     try {
//       final token = await ApiClient.getToken();
//       final userId = await ApiClient.getUserId();
//       if (token != null && userId != null) {
//         final result = await TransactionService.fetchUserDetails(
//           userId: userId,
//           token: token,
//         );
//         if (result['success'] && mounted) {
//           final userData = result['data']['user'];
//           final balance = userData?['accountBalance'] ?? 0.0;
//           setState(() {
//             _availableBalance = (balance is int)
//                 ? balance.toDouble()
//                 : (balance as double? ?? 0.0);
//           });
//         }
//       }
//     } catch (e) {
//       // Handle error silently
//     }
//   }

//   @override
//   void dispose() {
//     _amountController.dispose();
//     _walletAddressController.dispose();
//     super.dispose();
//   }

//   void _updateAmount(String value) {
//     final amount = double.tryParse(value) ?? 0.0;
//     setState(() {
//       _platformFee = amount * 0.05; // 5%
//       _payableAmount = amount * 0.70; // 70%
//       _toP2PWallet = amount * 0.30; // 30%
//       _totalDeduction = amount;
//     });
//   }

//   void _setMaxAmount() {
//     _amountController.text = _availableBalance.toStringAsFixed(2);
//     _updateAmount(_availableBalance.toStringAsFixed(2));
//   }

//   Future<void> _submitWithdrawal() async {
//     if (_isSubmitting) return;

//     final amountText = _amountController.text.trim();
//     final amount = double.tryParse(amountText);
//     final walletAddress = _walletAddressController.text.trim();

//     if (amount == null || amount <= 0) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text(
//             'Please enter a valid amount',
//             style: TextStyle(color: Colors.white),
//           ),
//           backgroundColor: const Color(0xFF2862BA),
//         ),
//       );
//       return;
//     }

//     if (amount > _availableBalance) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text(
//             'Insufficient available balance',
//             style: TextStyle(color: Colors.white),
//           ),
//           backgroundColor: const Color(0xFF2862BA),
//         ),
//       );
//       return;
//     }

//     if (walletAddress.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text(
//             'Please enter wallet address',
//             style: TextStyle(color: Colors.white),
//           ),
//           backgroundColor: const Color(0xFF2862BA),
//         ),
//       );
//       return;
//     }

//     setState(() {
//       _isSubmitting = true;
//     });

//     try {
//       print('[WITHDRAW] Starting withdrawal request...');
//       print(
//         '[WITHDRAW] Amount: $amount, Address: $walletAddress, Network: $_selectedNetwork',
//       );

//       final result = await WithdrawService.requestWithdrawal(
//         amount: amount,
//         walletAddress: walletAddress,
//         network: _selectedNetwork,
//       );

//       print(
//         '[WITHDRAW] API Response: ${result['success']}, Code: ${result['statusCode']}',
//       );

//       // Check if widget is still mounted after async operation
//       if (!mounted) {
//         print('[WITHDRAW] Widget unmounted, aborting navigation');
//         return;
//       }

//       final message = (result['message'] ?? 'Something went wrong').toString();

//       // SUCCESS PATH - Navigate to OTP screen
//       if (result['success'] == true) {
//         print('[WITHDRAW] API Success - extracting data...');

//         final data = result['data'];
//         print('[WITHDRAW] Response data: $data');

//         // Safely extract and validate withdrawal data
//         if (data is! Map<String, dynamic>) {
//           print(
//             '[WITHDRAW] ERROR: data is not a Map, type: ${data.runtimeType}',
//           );
//           if (mounted) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: const Text(
//                   'Invalid response format from server',
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 backgroundColor: Colors.red,
//               ),
//             );
//           }
//           return;
//         }

//         // Extract and validate withdrawalId
//         final withdrawalId = (data['withdrawalId'] as String?)?.trim() ?? '';
//         print('[WITHDRAW] Extracted withdrawalId: "$withdrawalId"');

//         if (withdrawalId.isEmpty) {
//           print('[WITHDRAW] ERROR: withdrawalId is empty!');
//           if (mounted) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: const Text(
//                   'Failed to get withdrawal ID from server',
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 backgroundColor: Colors.red,
//               ),
//             );
//           }
//           return;
//         }

//         // Safely parse double values
//         final systemFee = _safeParseDouble(data['systemFee']);
//         final amountToReceive = _safeParseDouble(data['amountToReceive']);

//         print(
//           '[WITHDRAW] Validated data - Fee: $systemFee, ToReceive: $amountToReceive',
//         );
//         print('[WITHDRAW] Preparing to navigate to OTP screen...');
//         print(
//           '[WITHDRAW] Navigation parameters - withdrawalId: $withdrawalId, amount: $amount, network: $_selectedNetwork',
//         );

//         if (!mounted) {
//           print('[WITHDRAW] Widget not mounted before navigation');
//           return;
//         }

//         // Navigate to OTP Verification Screen
//         try {
//           print('[WITHDRAW] Calling Navigator.push...');
//           final otpResult = await Navigator.push<Map<String, dynamic>>(
//             context,
//             MaterialPageRoute(
//               builder: (navContext) {
//                 print('[WITHDRAW] OtpVerificationScreen builder called');
//                 return OtpVerificationScreen(
//                   withdrawalId: withdrawalId,
//                   amount: amount,
//                   walletAddress: walletAddress,
//                   network: _selectedNetwork,
//                   systemFee: systemFee,
//                   amountToReceive: amountToReceive,
//                 );
//               },
//             ),
//           );

//           print('[WITHDRAW] Navigator.push returned: $otpResult');

//           if (!mounted) {
//             print('[WITHDRAW] Widget unmounted after navigation');
//             return;
//           }

//           // Handle result from OTP screen
//           if (otpResult != null && otpResult['success'] == true) {
//             print('[WITHDRAW] OTP verification successful');

//             // Clear form
//             setState(() {
//               _amountController.clear();
//               _walletAddressController.clear();
//               _platformFee = 0.0;
//               _payableAmount = 0.0;
//               _toP2PWallet = 0.0;
//               _totalDeduction = 0.0;
//             });

//             // Refresh balance
//             await _fetchAvailableBalance();

//             if (!mounted) return;

//             if (mounted) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: const Text(
//                     'Withdrawal verified successfully!',
//                     style: TextStyle(color: Colors.white),
//                   ),
//                   backgroundColor: Colors.green,
//                   duration: const Duration(seconds: 2),
//                 ),
//               );
//             }
//           } else {
//             print(
//               '[WITHDRAW] OTP verification was not successful or user cancelled',
//             );
//           }
//         } catch (navError, stackTrace) {
//           print('[WITHDRAW] Navigation error: $navError');
//           print('[WITHDRAW] Stack trace: $stackTrace');
//           if (mounted) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(
//                   'Navigation error: ${navError.toString()}',
//                   style: const TextStyle(color: Colors.white),
//                 ),
//                 backgroundColor: Colors.red,
//                 duration: const Duration(seconds: 3),
//               ),
//             );
//           }
//         }
//       }
//       // FAILURE PATH - Show error
//       else {
//         print('[WITHDRAW] API Failed - showing error message');
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(
//                 message,
//                 style: const TextStyle(color: Colors.white),
//               ),
//               backgroundColor: const Color(0xFF2862BA),
//             ),
//           );
//         }
//       }
//     } catch (e, stackTrace) {
//       print('[WITHDRAW] Exception caught: $e');
//       print('[WITHDRAW] Stack trace: $stackTrace');

//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: const Text(
//               'An error occurred',
//               style: TextStyle(color: Colors.white),
//             ),
//             backgroundColor: const Color(0xFF2862BA),
//           ),
//         );
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isSubmitting = false;
//         });
//         print('[WITHDRAW] _isSubmitting set to false');
//       }
//     }
//   }

//   // Helper method to safely parse double values
//   double _safeParseDouble(dynamic value) {
//     if (value is int) {
//       return value.toDouble();
//     } else if (value is double) {
//       return value;
//     } else if (value is String) {
//       return double.tryParse(value) ?? 0.0;
//     }
//     return 0.0;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       appBar: Coustomappbar(
//         profilePictureUrl: profilePictureUrl,
//         title: 'Withdrawal Request',
//         onNotificationTap: _showWithdrawalHistory,
//         actionIcon: Icons.history,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: 16),
//                     _balanceHeader(),
//                     const SizedBox(height: 32),
//                     const Text(
//                       'Enter Details',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     _amountInputField(),
//                     const SizedBox(height: 36),
//                     _walletAddressField(),
//                     const SizedBox(height: 36),
//                     _networkSelectorField(),
//                     const SizedBox(height: 52),
//                     // _breakdownSection(),
//                     // const SizedBox(height: 32),
//                     _actionButton(),
//                     const SizedBox(height: 16),
//                     // _disclaimer(),
//                     const SizedBox(height: 32),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _showWithdrawalHistory() async {
//     final result = await WithdrawService.getMyWithdrawals();

//     if (!mounted) return;

//     if (result['success'] != true) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             (result['message'] ?? 'Failed to fetch withdrawal history')
//                 .toString(),
//             style: const TextStyle(color: Colors.white),
//           ),
//           backgroundColor: const Color(0xFF2862BA),
//         ),
//       );
//       return;
//     }

//     final data = result['data'];
//     final withdrawals = data is Map<String, dynamic>
//         ? (data['withdrawals'] as List<dynamic>? ?? const <dynamic>[])
//         : const <dynamic>[];

//     showModalBottomSheet<void>(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.black,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         side: BorderSide(color: Color(0xFF2862BA), width: 1),
//       ),
//       builder: (sheetContext) {
//         return SafeArea(
//           child: SizedBox(
//             height: MediaQuery.of(sheetContext).size.height * 0.7,
//             child: Column(
//               children: [
//                 const SizedBox(height: 12),
//                 Container(
//                   width: 44,
//                   height: 4,
//                   decoration: BoxDecoration(
//                     gradient: AppColors.surfaceGradient,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 16),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Withdrawal History',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Expanded(
//                   child: withdrawals.isEmpty
//                       ? const Center(
//                           child: Text(
//                             'No withdrawal history found',
//                             style: TextStyle(color: AppColors.textSecondary),
//                           ),
//                         )
//                       : ListView.separated(
//                           padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//                           itemCount: withdrawals.length,
//                           separatorBuilder: (_, __) =>
//                               const SizedBox(height: 10),
//                           itemBuilder: (_, index) {
//                             final item =
//                                 withdrawals[index] as Map<String, dynamic>? ??
//                                 const <String, dynamic>{};

//                             final withdrawalId = (item['withdrawalId'] ?? '-')
//                                 .toString();
//                             final transactionID = (item['transactionID'] ?? '')
//                                 .toString();
//                             final amountValue = item['amount'];
//                             final amount = amountValue is num
//                                 ? amountValue.toDouble()
//                                 : 0.0;
//                             final network = (item['network'] ?? '-').toString();
//                             final status = (item['status'] ?? 'pending')
//                                 .toString();
//                             final createdAt = (item['createdAt'] ?? '')
//                                 .toString();
//                             final rejectionReason =
//                                 (item['rejectionReason'] ?? '').toString();
//                             final walletAddress = (item['walletAddress'] ?? '-')
//                                 .toString();

//                             final systemFeePercentageValue =
//                                 item['systemFeePercentage'];
//                             final systemFeePercentage =
//                                 systemFeePercentageValue is num
//                                 ? systemFeePercentageValue.toDouble()
//                                 : 0.0;

//                             final systemFeeAmountValue =
//                                 item['systemFeeAmount'];
//                             final systemFeeAmount = systemFeeAmountValue is num
//                                 ? systemFeeAmountValue.toDouble()
//                                 : 0.0;

//                             final amountAfterFeeValue = item['amountAfterFee'];
//                             final amountAfterFee = amountAfterFeeValue is num
//                                 ? amountAfterFeeValue.toDouble()
//                                 : 0.0;

//                             return Container(
//                               padding: const EdgeInsets.all(14),
//                               decoration: BoxDecoration(
//                                 gradient: AppColors.surfaceGradient,
//                                 borderRadius: BorderRadius.circular(14),
//                                 border: Border.all(
//                                   color: Colors.white.withOpacity(0.08),
//                                 ),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Expanded(
//                                         child: Text(
//                                           withdrawalId,
//                                           style: const TextStyle(
//                                             fontSize: 13,
//                                             fontWeight: FontWeight.w600,
//                                             color: AppColors.textPrimary,
//                                           ),
//                                         ),
//                                       ),
//                                       _statusBadge(status),
//                                     ],
//                                   ),
//                                   if (transactionID.isNotEmpty) ...[
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       'Transaction ID: $transactionID',
//                                       style: const TextStyle(
//                                         color: AppColors.textSecondary,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ],
//                                   const SizedBox(height: 10),
//                                   Text(
//                                     'Amount: \$${amount.toStringAsFixed(2)}',
//                                     style: const TextStyle(
//                                       color: AppColors.textPrimary,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                   if (systemFeeAmount > 0) ...[
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       'System Fee (${systemFeePercentage.toStringAsFixed(0)}%): \$${systemFeeAmount.toStringAsFixed(2)}',
//                                       style: const TextStyle(
//                                         color: AppColors.textSecondary,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ],
//                                   if (amountAfterFee > 0 &&
//                                       systemFeeAmount > 0) ...[
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       'Amount After Fee: \$${amountAfterFee.toStringAsFixed(2)}',
//                                       style: const TextStyle(
//                                         color: AppColors.textPrimary,
//                                         fontWeight: FontWeight.w600,
//                                         fontSize: 13,
//                                       ),
//                                     ),
//                                   ],
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     'Network: $network',
//                                     style: const TextStyle(
//                                       color: AppColors.textSecondary,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     'Wallet: ${walletAddress.length > 20 ? '${walletAddress.substring(0, 20)}...' : walletAddress}',
//                                     style: const TextStyle(
//                                       color: AppColors.textSecondary,
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     'Requested: ${_formatDate(createdAt)}',
//                                     style: const TextStyle(
//                                       color: AppColors.textSecondary,
//                                     ),
//                                   ),
//                                   if (status.toLowerCase() == 'rejected' &&
//                                       rejectionReason.trim().isNotEmpty) ...[
//                                     const SizedBox(height: 8),
//                                     Text(
//                                       'Reason: $rejectionReason',
//                                       style: const TextStyle(
//                                         color: Colors.redAccent,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ],
//                                 ],
//                               ),
//                             );
//                           },
//                         ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _statusBadge(String status) {
//     final normalized = status.toLowerCase();
//     Color color;

//     switch (normalized) {
//       case 'completed':
//         color = Colors.greenAccent;
//         break;
//       case 'processing':
//         color = Colors.orangeAccent;
//         break;
//       case 'rejected':
//         color = Colors.redAccent;
//         break;
//       default:
//         color = Colors.green;
//     }

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.16),
//         borderRadius: BorderRadius.circular(999),
//       ),
//       child: Text(
//         normalized,
//         style: TextStyle(
//           color: color,
//           fontSize: 11,
//           fontWeight: FontWeight.w700,
//         ),
//       ),
//     );
//   }

//   String _formatDate(String value) {
//     final parsed = DateTime.tryParse(value);
//     if (parsed == null) return '-';
//     final local = parsed.toLocal();
//     final month = local.month.toString().padLeft(2, '0');
//     final day = local.day.toString().padLeft(2, '0');
//     final hour = local.hour.toString().padLeft(2, '0');
//     final minute = local.minute.toString().padLeft(2, '0');
//     return '${local.year}-$month-$day $hour:$minute';
//   }

//   Widget _balanceHeader() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Center(
//           child: const Text(
//             'AVAILABLE BALANCE',
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//               letterSpacing: 1.5,
//               color: AppColors.mutedText,
//             ),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           '\$${_availableBalance.toStringAsFixed(2)}',
//           style: const TextStyle(
//             fontSize: 36,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _amountInputField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.only(left: 4, bottom: 8),
//           child: Text(
//             'Amount to Withdraw',
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               color: AppColors.textSecondary,
//             ),
//           ),
//         ),
//         Container(
//           height: 56,
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 Color(0xFF2862BA),
//                 Color(0xFF2862BA),
//                 Color(0xFF89C8FB),
//                 Color(0xFF2862BA),
//                 Color(0xFF2862BA),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: Colors.white.withOpacity(0.1)),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 56,
//                 height: 56,
//                 decoration: BoxDecoration(
//                   border: Border(
//                     right: BorderSide(color: Colors.white.withOpacity(0.1)),
//                   ),
//                 ),
//                 child: const Icon(
//                   Icons.payments,
//                   color: AppColors.mutedText,
//                   size: 20,
//                 ),
//               ),
//               Expanded(
//                 child: TextField(
//                   controller: _amountController,
//                   keyboardType: const TextInputType.numberWithOptions(
//                     decimal: true,
//                   ),
//                   onChanged: _updateAmount,
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w500,
//                     color: AppColors.textPrimary,
//                   ),
//                   decoration: const InputDecoration(
//                     hintText: '0.00',
//                     hintStyle: TextStyle(color: AppColors.textSecondary),
//                     border: InputBorder.none,
//                     contentPadding: EdgeInsets.symmetric(horizontal: 16),
//                   ),
//                 ),
//               ),
//               GestureDetector(
//                 onTap: _setMaxAmount,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   height: 56,
//                   alignment: Alignment.center,
//                   child: const Text(
//                     'MAX',
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _walletAddressField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.only(left: 4, bottom: 8),
//           child: Text(
//             'Destination Wallet Address',
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               color: AppColors.textSecondary,
//             ),
//           ),
//         ),
//         Container(
//           height: 56,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 Color(0xFF2862BA).withOpacity(0.08),
//                 Color(0xFF2862BA).withOpacity(0.08),
//                 Color(0xFF89C8FB).withOpacity(0.08),
//                 Color(0xFF2862BA).withOpacity(0.08),
//                 Color(0xFF2862BA).withOpacity(0.08),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: Color(0xFF2862BA).withOpacity(0.1)),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 56,
//                 height: 56,
//                 decoration: BoxDecoration(
//                   border: Border(
//                     right: BorderSide(
//                       color: AppColors.surfaceDark.withOpacity(0.1),
//                     ),
//                   ),
//                 ),
//                 child: const Icon(
//                   Icons.account_balance_wallet,
//                   color: AppColors.mutedText,
//                   size: 20,
//                 ),
//               ),
//               Expanded(
//                 child: TextField(
//                   controller: _walletAddressController,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: AppColors.textPrimary,
//                   ),
//                   decoration: const InputDecoration(
//                     hintText: 'Enter wallet address',
//                     hintStyle: TextStyle(color: AppColors.textSecondary),
//                     border: InputBorder.none,
//                     contentPadding: EdgeInsets.symmetric(horizontal: 16),
//                   ),
//                 ),
//               ),
//               Container(
//                 width: 56,
//                 height: 56,
//                 decoration: BoxDecoration(
//                   border: Border(
//                     left: BorderSide(color: Color(0xFF2862BA).withOpacity(0.1)),
//                   ),
//                 ),
//                 child: IconButton(
//                   icon: const Icon(Icons.qr_code_scanner),
//                   color: AppColors.mutedText,
//                   onPressed: () {
//                     // TODO: Implement QR scanner
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _networkSelectorField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.only(left: 4, bottom: 8),
//           child: Text(
//             'Select Network',
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               color: AppColors.textSecondary,
//             ),
//           ),
//         ),
//         Container(
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 Color(0xFF2862BA),
//                 Color(0xFF2862BA),
//                 Color(0xFF89C8FB),
//                 Color(0xFF2862BA),
//                 Color(0xFF2862BA),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: Colors.white.withOpacity(0.1)),
//           ),
//           child: Row(
//             children: [
//               Expanded(child: _networkButton('BEP20')),
//               Expanded(child: _networkButton('TRC20')),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _networkButton(String network) {
//     final isSelected = _selectedNetwork == network;
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _selectedNetwork = network;
//         });
//       },
//       child: Container(
//         height: 56,
//         decoration: BoxDecoration(
//           color: isSelected
//               ? AppColors.primary.withOpacity(0.2)
//               : Colors.white.withOpacity(0.05),
//           border: isSelected
//               ? Border(right: BorderSide(color: AppColors.primary, width: 2))
//               : Border(right: BorderSide(color: Colors.white.withOpacity(0.1))),
//         ),
//         alignment: Alignment.center,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 20,
//               height: 20,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(
//                   color: isSelected ? AppColors.primary : AppColors.mutedText,
//                   width: 2,
//                 ),
//               ),
//               child: isSelected
//                   ? Center(
//                       child: Container(
//                         width: 10,
//                         height: 10,
//                         decoration: const BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: AppColors.primary,
//                         ),
//                       ),
//                     )
//                   : null,
//             ),
//             const SizedBox(width: 8),
//             Text(
//               network,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: isSelected ? AppColors.primary : AppColors.textPrimary,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _breakdownSection() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFF2862BA).withOpacity(0.08),
//             Color(0xFF2862BA).withOpacity(0.08),
//             Color(0xFF89C8FB).withOpacity(0.08),
//             Color(0xFF2862BA).withOpacity(0.08),
//             Color(0xFF2862BA).withOpacity(0.08),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Color(0xFF2862BA).withOpacity(0.05)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'TRANSACTION BREAKDOWN',
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 1.5,
//               color: AppColors.mutedText,
//             ),
//           ),
//           const SizedBox(height: 16),
//           _breakdownRow(
//             'Platform Fee (0%)',
//             '\$${_platformFee.toStringAsFixed(2)}',
//           ),
//           const SizedBox(height: 16),
//           _breakdownRow(
//             'Payable Amount (0%)',
//             '\$${_payableAmount.toStringAsFixed(2)}',
//             isPrimary: true,
//           ),
//           const SizedBox(height: 16),
//           _breakdownRow(
//             'To P2P Wallet (0%)',
//             '\$${_toP2PWallet.toStringAsFixed(2)}',
//           ),
//           const SizedBox(height: 16),
//           const Divider(color: Color(0xFF2862BA), height: 1),
//           const SizedBox(height: 16),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Total Deduction',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//               Text(
//                 '\$${_totalDeduction.toStringAsFixed(2)}',
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _breakdownRow(String label, String value, {bool isPrimary = false}) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
//         ),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: isPrimary ? AppColors.primary : AppColors.textPrimary,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _actionButton() {
//     return SizedBox(
//       width: double.infinity,
//       height: 64,
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color(0xFF2862BA),
//               Color(0xFF2862BA),
//               Color(0xFF89C8FB),
//               Color(0xFF2862BA),
//               Color(0xFF2862BA),
//             ],
//           ),
//           borderRadius: BorderRadius.circular(999),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.primary.withOpacity(0.35),
//               blurRadius: 7,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(999),
//             ),
//             elevation: 0,
//           ),
//           onPressed: _isSubmitting ? null : _submitWithdrawal,
//           child: _isSubmitting
//               ? const SizedBox(
//                   width: 24,
//                   height: 24,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2.5,
//                     color: AppColors.textPrimary,
//                   ),
//                 )
//               : const Text(
//                   'Request Withdrawal',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//         ),
//       ),
//     );
//   }

//   Widget _disclaimer() {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Icon(Icons.info, size: 16, color: AppColors.textSecondary),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Text(
//             'Withdrawals are processed manually by admin. Please allow up to 6-12 hours for the transaction to be verified and completed.',
//             style: TextStyle(
//               fontSize: 12,
//               fontStyle: FontStyle.italic,
//               color: AppColors.textSecondary.withOpacity(0.7),
//               height: 1.4,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
import 'package:apex_investment_project/Ui/screen/otp_verification_screen.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/transaction_service.dart';
import 'package:apex_investment_project/services/withdraw_service.dart';

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  final _amountController = TextEditingController();
  final _walletAddressController = TextEditingController();

  double _availableBalance = 0;
  String? profilePictureUrl;
  String _selectedNetwork = 'BEP20';
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _fetchProfilePicture();
    _fetchAvailableBalance();
  }

  Future<void> _fetchProfilePicture() async {
    try {
      final token = await ApiClient.getToken();
      final userId = await ApiClient.getUserId();
      if (token != null && userId != null) {
        final result = await TransactionService.fetchUserDetails(
          userId: userId,
          token: token,
        );
        if (result['success'] && mounted) {
          setState(
            () => profilePictureUrl =
                result['data']['user']?['profilePictureUrl'],
          );
        }
      }
    } catch (_) {}
  }

  Future<void> _fetchAvailableBalance() async {
    try {
      final token = await ApiClient.getToken();
      final userId = await ApiClient.getUserId();
      if (token != null && userId != null) {
        final result = await TransactionService.fetchUserDetails(
          userId: userId,
          token: token,
        );
        if (result['success'] && mounted) {
          final balance = result['data']['user']?['accountBalance'] ?? 0.0;
          setState(
            () => _availableBalance = (balance is int)
                ? balance.toDouble()
                : (balance as double? ?? 0.0),
          );
        }
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _amountController.dispose();
    _walletAddressController.dispose();
    super.dispose();
  }

  void _setMaxAmount() {
    _amountController.text = _availableBalance.toStringAsFixed(2);
  }

  void _showSnack(String message, {bool isError = true}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: isError ? AppColors.error : AppColors.success,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _submitWithdrawal() async {
    if (_isSubmitting) return;

    final amount = double.tryParse(_amountController.text.trim());
    final walletAddress = _walletAddressController.text.trim();

    if (amount == null || amount <= 0) {
      _showSnack('Please enter a valid amount');
      return;
    }
    if (amount > _availableBalance) {
      _showSnack('Insufficient available balance');
      return;
    }
    if (walletAddress.isEmpty) {
      _showSnack('Please enter wallet address');
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final result = await WithdrawService.requestWithdrawal(
        amount: amount,
        walletAddress: walletAddress,
        network: _selectedNetwork,
      );

      if (!mounted) return;

      final message = (result['message'] ?? 'Something went wrong').toString();

      if (result['success'] == true) {
        final data = result['data'];
        if (data is! Map<String, dynamic>) {
          _showSnack('Invalid response format from server');
          return;
        }

        final withdrawalId = (data['withdrawalId'] as String?)?.trim() ?? '';
        if (withdrawalId.isEmpty) {
          _showSnack('Failed to get withdrawal ID from server');
          return;
        }

        final systemFee = _safeDouble(data['systemFee']);
        final amountToReceive = _safeDouble(data['amountToReceive']);

        if (!mounted) return;

        final otpResult = await Navigator.push<Map<String, dynamic>>(
          context,
          MaterialPageRoute(
            builder: (_) => OtpVerificationScreen(
              withdrawalId: withdrawalId,
              amount: amount,
              walletAddress: walletAddress,
              network: _selectedNetwork,
              systemFee: systemFee,
              amountToReceive: amountToReceive,
            ),
          ),
        );

        if (!mounted) return;

        if (otpResult != null && otpResult['success'] == true) {
          setState(() {
            _amountController.clear();
            _walletAddressController.clear();
          });
          await _fetchAvailableBalance();
          if (mounted)
            _showSnack('Withdrawal verified successfully!', isError: false);
        }
      } else {
        _showSnack(message);
      }
    } catch (e) {
      if (mounted) _showSnack('An error occurred: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  double _safeDouble(dynamic value) {
    if (value is int) return value.toDouble();
    if (value is double) return value;
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: Coustomappbar(
        profilePictureUrl: profilePictureUrl,
        title: 'Withdrawal Request',
        onNotificationTap: _showWithdrawalHistory,
        actionIcon: Icons.history,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              _balanceCard(),
              const SizedBox(height: 28),
              _sectionLabel('Enter Details'),
              const SizedBox(height: 16),
              _amountField(),
              const SizedBox(height: 16),
              _walletAddressField(),
              const SizedBox(height: 16),
              _networkSelector(),
              const SizedBox(height: 28),
              _disclaimer(),
              const SizedBox(height: 28),
              _primaryButton(
                label: 'Request Withdrawal',
                onPressed: _submitWithdrawal,
                isLoading: _isSubmitting,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _balanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryYellow,
            AppColors.lightYellow,
            AppColors.primaryYellow,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryYellow.withOpacity(0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'AVAILABLE BALANCE',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
              color: AppColors.black.withOpacity(0.65),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${_availableBalance.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
    ),
  );

  Widget _fieldLabel(String text) => Padding(
    padding: const EdgeInsets.only(left: 2, bottom: 8),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.5,
        color: AppColors.textSecondary.withOpacity(0.8),
      ),
    ),
  );

  Widget _amountField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('AMOUNT TO WITHDRAW'),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.textSecondary.withOpacity(0.15),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.12),
                    ),
                  ),
                ),
                child: const Icon(
                  Icons.payments_outlined,
                  color: AppColors.primaryYellow,
                  size: 20,
                ),
              ),
              Expanded(
                child: TextField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: '0.00',
                    hintStyle: TextStyle(
                      color: AppColors.textSecondary.withOpacity(0.45),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                  ),
                ),
              ),
              GestureDetector(
                onTap: _setMaxAmount,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryYellow.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.primaryYellow.withOpacity(0.4),
                    ),
                  ),
                  child: const Text(
                    'MAX',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryYellow,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _walletAddressField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('DESTINATION WALLET ADDRESS'),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.textSecondary.withOpacity(0.15),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.12),
                    ),
                  ),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: AppColors.primaryYellow,
                  size: 20,
                ),
              ),
              Expanded(
                child: TextField(
                  controller: _walletAddressController,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Enter wallet address',
                    hintStyle: TextStyle(
                      color: AppColors.textSecondary.withOpacity(0.45),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                  ),
                ),
              ),
              Container(
                width: 52,
                decoration: BoxDecoration(
                  border: Border(
                    left: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.12),
                    ),
                  ),
                ),
                child: IconButton(
                  icon: const Icon(Icons.qr_code_scanner, size: 20),
                  color: AppColors.primaryYellow,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _networkSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('SELECT NETWORK'),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.textSecondary.withOpacity(0.15),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Expanded(child: _networkButton('BEP20', isFirst: true)),
              Container(
                width: 1,
                color: AppColors.textSecondary.withOpacity(0.12),
              ),
              Expanded(child: _networkButton('TRC20', isFirst: false)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _networkButton(String network, {required bool isFirst}) {
    final isSelected = _selectedNetwork == network;
    return GestureDetector(
      onTap: () => setState(() => _selectedNetwork = network),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryYellow.withOpacity(0.12)
              : Colors.transparent,
          borderRadius: isFirst
              ? const BorderRadius.horizontal(left: Radius.circular(15))
              : const BorderRadius.horizontal(right: Radius.circular(15)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryYellow
                      : AppColors.textSecondary.withOpacity(0.4),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryYellow,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 8),
            Text(
              network,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? AppColors.primaryYellow
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _disclaimer() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.info_outline,
          size: 16,
          color: AppColors.textSecondary.withOpacity(0.6),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Withdrawals are processed manually. Please allow 6–12 hours for verification and completion.',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary.withOpacity(0.7),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _primaryButton({
    required String label,
    required VoidCallback onPressed,
    required bool isLoading,
  }) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: double.infinity,
        height: 58,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primaryYellow,
              AppColors.lightYellow,
              AppColors.primaryYellow,
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryYellow.withOpacity(0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.black),
                  ),
                )
              : Text(
                  label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                    letterSpacing: 0.5,
                  ),
                ),
        ),
      ),
    );
  }

  // ── Withdrawal History bottom sheet ──────────────────
  Future<void> _showWithdrawalHistory() async {
    final result = await WithdrawService.getMyWithdrawals();
    if (!mounted) return;

    if (result['success'] != true) {
      _showSnack(
        (result['message'] ?? 'Failed to fetch withdrawal history').toString(),
      );
      return;
    }

    final data = result['data'];
    final withdrawals = data is Map<String, dynamic>
        ? (data['withdrawals'] as List<dynamic>? ?? const <dynamic>[])
        : const <dynamic>[];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          height: MediaQuery.of(sheetContext).size.height * 0.75,
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(
              color: AppColors.textSecondary.withOpacity(0.15),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textSecondary.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Withdrawal History',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: withdrawals.isEmpty
                    ? const Center(
                        child: Text(
                          'No withdrawal history found',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        itemCount: withdrawals.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, index) {
                          final item =
                              withdrawals[index] as Map<String, dynamic>? ?? {};
                          final withdrawalId = (item['withdrawalId'] ?? '-')
                              .toString();
                          final transactionID = (item['transactionID'] ?? '')
                              .toString();
                          final amount =
                              (item['amount'] as num?)?.toDouble() ?? 0.0;
                          final network = (item['network'] ?? '-').toString();
                          final status = (item['status'] ?? 'pending')
                              .toString();
                          final createdAt = (item['createdAt'] ?? '')
                              .toString();
                          final rejectionReason =
                              (item['rejectionReason'] ?? '').toString();
                          final walletAddress = (item['walletAddress'] ?? '-')
                              .toString();
                          final systemFeePercentage =
                              (item['systemFeePercentage'] as num?)
                                  ?.toDouble() ??
                              0.0;
                          final systemFeeAmount =
                              (item['systemFeeAmount'] as num?)?.toDouble() ??
                              0.0;
                          final amountAfterFee =
                              (item['amountAfterFee'] as num?)?.toDouble() ??
                              0.0;

                          return Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundDark,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: AppColors.textSecondary.withOpacity(
                                  0.12,
                                ),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        withdrawalId,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                    ),
                                    _statusBadge(status),
                                  ],
                                ),
                                if (transactionID.isNotEmpty) ...[
                                  const SizedBox(height: 6),
                                  _historyRow('TX ID', transactionID),
                                ],
                                const SizedBox(height: 6),
                                _historyRow(
                                  'Amount',
                                  '\$${amount.toStringAsFixed(2)}',
                                  bold: true,
                                ),
                                if (systemFeeAmount > 0)
                                  _historyRow(
                                    'System Fee (${systemFeePercentage.toStringAsFixed(0)}%)',
                                    '\$${systemFeeAmount.toStringAsFixed(2)}',
                                  ),
                                if (amountAfterFee > 0 && systemFeeAmount > 0)
                                  _historyRow(
                                    'After Fee',
                                    '\$${amountAfterFee.toStringAsFixed(2)}',
                                    bold: true,
                                  ),
                                _historyRow('Network', network),
                                _historyRow(
                                  'Wallet',
                                  walletAddress.length > 20
                                      ? '${walletAddress.substring(0, 20)}…'
                                      : walletAddress,
                                ),
                                _historyRow('Date', _formatDate(createdAt)),
                                if (status.toLowerCase() == 'rejected' &&
                                    rejectionReason.trim().isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Text(
                                      'Reason: $rejectionReason',
                                      style: const TextStyle(
                                        color: Colors.redAccent,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _historyRow(String label, String value, {bool bold = false}) =>
      Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(
          children: [
            SizedBox(
              width: 100,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary.withOpacity(0.7),
                ),
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textPrimary,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      );

  Widget _statusBadge(String status) {
    final normalized = status.toLowerCase();
    final color = normalized == 'completed'
        ? AppColors.success
        : normalized == 'processing'
        ? Colors.orangeAccent
        : normalized == 'rejected'
        ? AppColors.error
        : Colors.greenAccent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        normalized,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  String _formatDate(String value) {
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return '-';
    final l = parsed.toLocal();
    return '${l.year}-${l.month.toString().padLeft(2, '0')}-${l.day.toString().padLeft(2, '0')} ${l.hour.toString().padLeft(2, '0')}:${l.minute.toString().padLeft(2, '0')}';
  }
}

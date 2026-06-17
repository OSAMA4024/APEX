// // import 'dart:ui';

// // import 'package:flutter/material.dart';
// // import 'package:apex_investment_project/core/theme/appcolors.dart';
// // import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
// // import 'package:apex_investment_project/services/api_client.dart';
// // import 'package:apex_investment_project/services/p2p_service.dart';
// // import 'package:apex_investment_project/services/transaction_service.dart';

// // class P2PTransferScreen extends StatefulWidget {
// //   const P2PTransferScreen({super.key});

// //   @override
// //   State<P2PTransferScreen> createState() => _P2PTransferScreenState();
// // }

// // class _P2PTransferScreenState extends State<P2PTransferScreen> {
// //   final _receiverController = TextEditingController();
// //   final _amountController = TextEditingController();
// //   final _noteController = TextEditingController();

// //   double _p2pBalance = 0;
// //   double _transferAmount = 0.0;
// //   String? profilePictureUrl;
// //   bool _isSubmitting = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _fetchUserData();
// //     _amountController.addListener(_updateTransferAmount);
// //   }

// //   void _updateTransferAmount() {
// //     try {
// //       final amount = double.tryParse(_amountController.text) ?? 0.0;
// //       setState(() {
// //         _transferAmount = amount;
// //       });
// //     } catch (e) {
// //       print('Error updating transfer amount: $e');
// //     }
// //   }

// //   Future<void> _fetchUserData() async {
// //     try {
// //       final authData = await Future.wait<String?>([
// //         ApiClient.getToken(),
// //         ApiClient.getUserId(),
// //       ]);
// //       final token = authData[0];
// //       final userId = authData[1];
// //       if (token != null && userId != null) {
// //         final result = await TransactionService.fetchUserDetails(
// //           userId: userId,
// //           token: token,
// //         );
// //         if (result['success'] && mounted) {
// //           final userData = result['data']['user'] ?? result['data'];
// //           final p2pBalance = (userData?['p2pWallet'] ?? 0) as num;
// //           setState(() {
// //             profilePictureUrl = userData?['profilePictureUrl'];
// //             _p2pBalance = p2pBalance.toDouble();
// //           });
// //         }
// //       }
// //     } catch (e) {
// //       print('Error fetching user data: $e');
// //     }
// //   }

// //   @override
// //   void dispose() {
// //     _amountController.removeListener(_updateTransferAmount);
// //     _receiverController.dispose();
// //     _amountController.dispose();
// //     _noteController.dispose();
// //     super.dispose();
// //   }

// //   Future<void> _submitP2PTransfer() async {
// //     if (_isSubmitting) return;

// //     final recipientEmail = _receiverController.text.trim();
// //     final amount = double.tryParse(_amountController.text.trim());
// //     final note = _noteController.text.trim();

// //     if (recipientEmail.isEmpty) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: const Text(
// //             'Please enter recipient email',
// //             style: TextStyle(color: Colors.white),
// //           ),
// //           backgroundColor: const Color(0xFF2862BA),
// //         ),
// //       );
// //       return;
// //     }

// //     if (amount == null || amount <= 0) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: const Text(
// //             'Please enter a valid transfer amount',
// //             style: TextStyle(color: Colors.white),
// //           ),
// //           backgroundColor: const Color(0xFF2862BA),
// //         ),
// //       );
// //       return;
// //     }

// //     if (amount > _p2pBalance) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: const Text(
// //             'Insufficient P2P balance',
// //             style: TextStyle(color: Colors.white),
// //           ),
// //           backgroundColor: const Color(0xFF2862BA),
// //         ),
// //       );
// //       return;
// //     }

// //     setState(() {
// //       _isSubmitting = true;
// //     });

// //     try {
// //       final result = await P2PService.transfer(
// //         recipientEmail: recipientEmail,
// //         amount: amount,
// //         note: note,
// //       );

// //       if (!mounted) return;

// //       final message = (result['message'] ?? 'Something went wrong').toString();

// //       if (result['success'] == true) {
// //         final data = result['data'];
// //         final newP2PBalance = data is Map<String, dynamic>
// //             ? data['newP2PBalance']
// //             : null;

// //         setState(() {
// //           _receiverController.clear();
// //           _amountController.clear();
// //           _noteController.clear();
// //           _transferAmount = 0.0;

// //           if (newP2PBalance is num) {
// //             _p2pBalance = newP2PBalance.toDouble();
// //           }
// //         });

// //         if (newP2PBalance is! num) {
// //           await _fetchUserData();
// //           if (!mounted) return;
// //         }
// //       }

// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text(message, style: const TextStyle(color: Colors.white)),
// //           backgroundColor: const Color(0xFF2862BA),
// //         ),
// //       );
// //     } finally {
// //       if (mounted) {
// //         setState(() {
// //           _isSubmitting = false;
// //         });
// //       }
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: AppColors.backgroundDark,
// //       appBar: Coustomappbar(
// //         profilePictureUrl: profilePictureUrl,
// //         title: 'P2P Transfer',
// //         onNotificationTap: _showP2PHistory,
// //         actionIcon: Icons.history,
// //       ),
// //       body: SafeArea(
// //         child: Column(
// //           children: [
// //             Expanded(
// //               child: SingleChildScrollView(
// //                 padding: const EdgeInsets.all(16),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     const SizedBox(height: 16),
// //                     _balanceSection(),
// //                     const SizedBox(height: 32),
// //                     const Text(
// //                       'Enter Details',
// //                       style: TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.w600,
// //                         color: AppColors.textPrimary,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 16),
// //                     _inputCard(
// //                       title: 'RECIPIENT ID',
// //                       hint: "Enter recipient's ID or email",
// //                       icon: Icons.person,
// //                       controller: _receiverController,
// //                     ),
// //                     const SizedBox(height: 16),
// //                     _inputCard(
// //                       title: 'AMOUNT (P2P TOKENS)',
// //                       hint: "Enter amount to transfer",
// //                       icon: Icons.token,
// //                       controller: _amountController,
// //                       keyboardType: TextInputType.number,
// //                     ),
// //                     const SizedBox(height: 16),
// //                     _noteCard(),
// //                     const SizedBox(height: 32),
// //                     _breakdownSection(),
// //                     const SizedBox(height: 32),
// //                     _securityNote(),
// //                     const SizedBox(height: 32),
// //                     _bottomAction(
// //                       onPressed: _submitP2PTransfer,
// //                       isLoading: _isSubmitting,
// //                     ),
// //                     const SizedBox(height: 32),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Future<void> _showP2PHistory() async {
// //     final result = await P2PService.getHistory();

// //     if (!mounted) return;

// //     if (result['success'] != true) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text(
// //             (result['message'] ?? 'Failed to fetch P2P transfer history')
// //                 .toString(),
// //             style: const TextStyle(color: Colors.white),
// //           ),
// //           backgroundColor: const Color(0xFF2862BA),
// //         ),
// //       );
// //       return;
// //     }

// //     final data = result['data'];
// //     final transfers = data is Map<String, dynamic>
// //         ? (data['transfers'] as List<dynamic>? ?? const <dynamic>[])
// //         : const <dynamic>[];

// //     showModalBottomSheet<void>(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: Colors.transparent,
// //       builder: (sheetContext) {
// //         return SafeArea(
// //           child: Container(
// //             height: MediaQuery.of(sheetContext).size.height * 0.72,
// //             decoration: const BoxDecoration(
// //               gradient: AppColors.surfaceGradient,
// //               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
// //             ),
// //             child: Column(
// //               children: [
// //                 const SizedBox(height: 12),
// //                 Container(
// //                   width: 44,
// //                   height: 4,
// //                   decoration: BoxDecoration(
// //                     color: AppColors.textPrimary.withOpacity(0.4),
// //                     borderRadius: BorderRadius.circular(12),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 12),
// //                 const Padding(
// //                   padding: EdgeInsets.symmetric(horizontal: 16),
// //                   child: Align(
// //                     alignment: Alignment.centerLeft,
// //                     child: Text(
// //                       'P2P Transfer History',
// //                       style: TextStyle(
// //                         fontSize: 18,
// //                         fontWeight: FontWeight.bold,
// //                         color: AppColors.textPrimary,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 12),
// //                 Expanded(
// //                   child: transfers.isEmpty
// //                       ? const Center(
// //                           child: Text(
// //                             'No transfer history found',
// //                             style: TextStyle(color: AppColors.textPrimary),
// //                           ),
// //                         )
// //                       : ListView.separated(
// //                           padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
// //                           itemCount: transfers.length,
// //                           separatorBuilder: (_, __) =>
// //                               const SizedBox(height: 10),
// //                           itemBuilder: (_, index) {
// //                             final item =
// //                                 transfers[index] as Map<String, dynamic>? ??
// //                                 const <String, dynamic>{};

// //                             final transferId = (item['transferId'] ?? '-')
// //                                 .toString();
// //                             final type = (item['type'] ?? '-').toString();
// //                             final amountValue = item['amount'];
// //                             final amount = amountValue is num
// //                                 ? amountValue.toDouble()
// //                                 : 0.0;
// //                             final status = (item['status'] ?? 'completed')
// //                                 .toString();
// //                             final note = (item['note'] ?? '').toString();
// //                             final createdAt = (item['createdAt'] ?? '')
// //                                 .toString();

// //                             final systemFeeValue = item['systemFee'];
// //                             final systemFee = systemFeeValue is num
// //                                 ? systemFeeValue.toDouble()
// //                                 : 0.0;

// //                             final amountAfterFeeValue = item['amountAfterFee'];
// //                             final amountAfterFee = amountAfterFeeValue is num
// //                                 ? amountAfterFeeValue.toDouble()
// //                                 : 0.0;

// //                             final sender = item['sender'];
// //                             final recipient = item['recipient'];
// //                             final senderName = sender is Map<String, dynamic>
// //                                 ? (sender['name'] ?? '-').toString()
// //                                 : '-';
// //                             final recipientName =
// //                                 recipient is Map<String, dynamic>
// //                                 ? (recipient['name'] ?? '-').toString()
// //                                 : '-';

// //                             final isSent = type.toLowerCase() == 'sent';
// //                             final transferIcon = isSent
// //                                 ? Icons.north_east
// //                                 : Icons.south_west;
// //                             final transferIconColor = isSent
// //                                 ? Colors.redAccent
// //                                 : Colors.greenAccent;

// //                             return Container(
// //                               padding: const EdgeInsets.all(14),
// //                               decoration: BoxDecoration(
// //                                 color: AppColors.backgroundDark,
// //                                 borderRadius: BorderRadius.circular(14),
// //                                 border: Border.all(
// //                                   color: Colors.white.withOpacity(0.08),
// //                                 ),
// //                               ),
// //                               child: Column(
// //                                 crossAxisAlignment: CrossAxisAlignment.start,
// //                                 children: [
// //                                   Row(
// //                                     mainAxisAlignment:
// //                                         MainAxisAlignment.spaceBetween,
// //                                     children: [
// //                                       Expanded(
// //                                         child: Row(
// //                                           children: [
// //                                             Container(
// //                                               padding: const EdgeInsets.all(6),
// //                                               decoration: BoxDecoration(
// //                                                 color: transferIconColor
// //                                                     .withOpacity(0.15),
// //                                                 shape: BoxShape.circle,
// //                                               ),
// //                                               child: Icon(
// //                                                 transferIcon,
// //                                                 size: 16,
// //                                                 color: transferIconColor,
// //                                               ),
// //                                             ),
// //                                             const SizedBox(width: 8),
// //                                             Expanded(
// //                                               child: Text(
// //                                                 transferId,
// //                                                 style: const TextStyle(
// //                                                   fontSize: 13,
// //                                                   fontWeight: FontWeight.w600,
// //                                                   color: AppColors.textPrimary,
// //                                                 ),
// //                                               ),
// //                                             ),
// //                                           ],
// //                                         ),
// //                                       ),
// //                                       _historyStatusBadge(status),
// //                                     ],
// //                                   ),
// //                                   const SizedBox(height: 8),
// //                                   Text(
// //                                     'Type: ${type.toUpperCase()}',
// //                                     style: TextStyle(
// //                                       color: transferIconColor,
// //                                       fontSize: 12,
// //                                       fontWeight: FontWeight.w600,
// //                                     ),
// //                                   ),
// //                                   const SizedBox(height: 4),
// //                                   Text(
// //                                     'From: $senderName',
// //                                     style: const TextStyle(
// //                                       color: AppColors.textSecondary,
// //                                       fontSize: 12,
// //                                     ),
// //                                   ),
// //                                   const SizedBox(height: 4),
// //                                   Text(
// //                                     'To: $recipientName',
// //                                     style: const TextStyle(
// //                                       color: AppColors.textSecondary,
// //                                       fontSize: 12,
// //                                     ),
// //                                   ),
// //                                   const SizedBox(height: 8),
// //                                   Text(
// //                                     'Amount: \$${amount.toStringAsFixed(2)}',
// //                                     style: const TextStyle(
// //                                       color: AppColors.textPrimary,
// //                                       fontWeight: FontWeight.w700,
// //                                     ),
// //                                   ),
// //                                   if (systemFee > 0) ...[
// //                                     const SizedBox(height: 4),
// //                                     Text(
// //                                       'System Fee: \$${systemFee.toStringAsFixed(2)}',
// //                                       style: const TextStyle(
// //                                         color: AppColors.textSecondary,
// //                                         fontSize: 12,
// //                                       ),
// //                                     ),
// //                                   ],
// //                                   if (amountAfterFee > 0) ...[
// //                                     const SizedBox(height: 4),
// //                                     Text(
// //                                       'Amount After Fee: \$${amountAfterFee.toStringAsFixed(2)}',
// //                                       style: const TextStyle(
// //                                         color: AppColors.textPrimary,
// //                                         fontWeight: FontWeight.w600,
// //                                         fontSize: 13,
// //                                       ),
// //                                     ),
// //                                   ],
// //                                   const SizedBox(height: 4),
// //                                   Text(
// //                                     'Date: ${_formatHistoryDate(createdAt)}',
// //                                     style: const TextStyle(
// //                                       color: AppColors.textSecondary,
// //                                       fontSize: 12,
// //                                     ),
// //                                   ),
// //                                   if (note.trim().isNotEmpty) ...[
// //                                     const SizedBox(height: 6),
// //                                     Text(
// //                                       'Note: $note',
// //                                       style: const TextStyle(
// //                                         color: AppColors.textSecondary,
// //                                         fontSize: 12,
// //                                       ),
// //                                     ),
// //                                   ],
// //                                 ],
// //                               ),
// //                             );
// //                           },
// //                         ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   Widget _historyStatusBadge(String status) {
// //     final normalized = status.toLowerCase();
// //     Color color;

// //     switch (normalized) {
// //       case 'completed':
// //         color = Colors.greenAccent;
// //         break;
// //       case 'pending':
// //         color = Colors.orangeAccent;
// //         break;
// //       case 'failed':
// //       case 'rejected':
// //         color = Colors.redAccent;
// //         break;
// //       default:
// //         color = AppColors.primary;
// //     }

// //     return Container(
// //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
// //       decoration: BoxDecoration(
// //         color: color.withOpacity(0.16),
// //         borderRadius: BorderRadius.circular(999),
// //       ),
// //       child: Text(
// //         normalized,
// //         style: TextStyle(
// //           color: color,
// //           fontSize: 11,
// //           fontWeight: FontWeight.w700,
// //         ),
// //       ),
// //     );
// //   }

// //   String _formatHistoryDate(String value) {
// //     final parsed = DateTime.tryParse(value);
// //     if (parsed == null) return '-';
// //     final local = parsed.toLocal();
// //     final month = local.month.toString().padLeft(2, '0');
// //     final day = local.day.toString().padLeft(2, '0');
// //     final hour = local.hour.toString().padLeft(2, '0');
// //     final minute = local.minute.toString().padLeft(2, '0');
// //     return '${local.year}-$month-$day $hour:$minute';
// //   }

// //   Widget _balanceSection() {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.center,
// //       children: [
// //         Center(
// //           child: const Text(
// //             'AVAILABLE BALANCE',
// //             style: TextStyle(
// //               fontSize: 12,
// //               fontWeight: FontWeight.w500,
// //               letterSpacing: 1.5,
// //               color: AppColors.mutedText,
// //             ),
// //           ),
// //         ),
// //         const SizedBox(height: 4),
// //         Text(
// //           '\$${_p2pBalance.toStringAsFixed(2)}',
// //           style: const TextStyle(
// //             fontSize: 36,
// //             fontWeight: FontWeight.bold,
// //             color: Colors.white,
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _breakdownSection() {
// //     return Container(
// //       padding: const EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         // color: AppColors.surfaceDark.withOpacity(0.05),
// //         borderRadius: BorderRadius.circular(16),
// //         border: Border.all(color: Color(0xFF2862BA).withOpacity(0.05)),
// //       ),
// //       child: Column(
// //         children: [
// //           _breakdownRow('Network Fee', 'Free (3%)', isPrimary: true),
// //           const SizedBox(height: 14),
// //           _breakdownRow('Processing Time', 'Instant'),
// //           const SizedBox(height: 16),
// //           const Divider(color: Color(0xFF2862BA), height: 1),
// //           const SizedBox(height: 16),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               const Text(
// //                 'Total Deducted',
// //                 style: TextStyle(
// //                   fontSize: 16,
// //                   fontWeight: FontWeight.bold,
// //                   color: AppColors.textPrimary,
// //                 ),
// //               ),
// //               Text(
// //                 '\$${_transferAmount.toStringAsFixed(2)}',
// //                 style: const TextStyle(
// //                   fontSize: 16,
// //                   fontWeight: FontWeight.bold,
// //                   color: Colors.white,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _breakdownRow(String label, String value, {bool isPrimary = false}) {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         Text(
// //           label,
// //           style: const TextStyle(fontSize: 14, color: AppColors.mutedText),
// //         ),
// //         Text(
// //           value,
// //           style: TextStyle(
// //             fontSize: 14,
// //             fontWeight: FontWeight.w600,
// //             color: Colors.white,
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _securityNote() {
// //     return Row(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const Icon(Icons.info, size: 16, color: AppColors.textSecondary),
// //         const SizedBox(width: 8),
// //         Expanded(
// //           child: Text(
// //             'Ensure the recipient ID is correct before sending. P2P transfers are processed instantly and are irreversible.',
// //             style: TextStyle(
// //               fontSize: 12,
// //               fontStyle: FontStyle.italic,
// //               color: AppColors.textSecondary.withOpacity(0.7),
// //               height: 1.4,
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _bottomAction({
// //     required VoidCallback onPressed,
// //     required bool isLoading,
// //   }) {
// //     return SizedBox(
// //       width: double.infinity,
// //       height: 64,
// //       child: Container(
// //         decoration: BoxDecoration(
// //           gradient: const LinearGradient(
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //             colors: [
// //               Color(0xFF2862BA),
// //               Color(0xFF2862BA),
// //               Color(0xFF89C8FB),
// //               Color(0xFF2862BA),
// //               Color(0xFF2862BA),
// //             ],
// //           ),
// //           borderRadius: BorderRadius.circular(999),
// //           boxShadow: [
// //             BoxShadow(
// //               color: AppColors.primary.withOpacity(0.35),
// //               blurRadius: 12,
// //               offset: const Offset(0, 6),
// //             ),
// //           ],
// //         ),
// //         child: ElevatedButton(
// //           style: ElevatedButton.styleFrom(
// //             backgroundColor: Colors.transparent,
// //             shadowColor: Colors.transparent,
// //             shape: RoundedRectangleBorder(
// //               borderRadius: BorderRadius.circular(999),
// //             ),
// //             elevation: 0,
// //           ),
// //           onPressed: isLoading ? null : onPressed,
// //           child: isLoading
// //               ? const SizedBox(
// //                   width: 24,
// //                   height: 24,
// //                   child: CircularProgressIndicator(
// //                     strokeWidth: 2.5,
// //                     color: AppColors.textPrimary,
// //                   ),
// //                 )
// //               : const Text(
// //                   'Confirm Transfer',
// //                   style: TextStyle(
// //                     fontSize: 18,
// //                     fontWeight: FontWeight.bold,
// //                     color: AppColors.textPrimary,
// //                   ),
// //                 ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _noteCard() {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const Padding(
// //           padding: EdgeInsets.only(left: 4, bottom: 8),
// //           child: Text(
// //             'INTERNAL NOTE (OPTIONAL)',
// //             style: TextStyle(
// //               fontSize: 14,
// //               fontWeight: FontWeight.w500,
// //               color: AppColors.textSecondary,
// //             ),
// //           ),
// //         ),
// //         Container(
// //           decoration: BoxDecoration(
// //             gradient: const LinearGradient(
// //               begin: Alignment.topLeft,
// //               end: Alignment.bottomRight,
// //               colors: [
// //                 Color(0xFF2862BA),
// //                 Color(0xFF2862BA),
// //                 Color(0xFF89C8FB),
// //                 Color(0xFF2862BA),
// //                 Color(0xFF2862BA),
// //               ],
// //             ),
// //             borderRadius: BorderRadius.circular(16),
// //             border: Border.all(color: Colors.white.withOpacity(0.06)),
// //           ),
// //           child: Row(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Container(
// //                 width: 56,
// //                 padding: const EdgeInsets.only(top: 18),
// //                 decoration: BoxDecoration(
// //                   border: Border(
// //                     right: BorderSide(color: Colors.white.withOpacity(0.1)),
// //                   ),
// //                 ),
// //                 child: const Icon(
// //                   Icons.sticky_note_2,
// //                   color: AppColors.mutedText,
// //                   size: 20,
// //                 ),
// //               ),
// //               Expanded(
// //                 child: Padding(
// //                   padding: const EdgeInsets.symmetric(
// //                     // horizontal: 16,
// //                     // vertical: 16,
// //                   ),
// //                   child: TextField(
// //                     controller: _noteController,
// //                     maxLines: 2,
// //                     textAlign: TextAlign.center,
// //                     textAlignVertical: TextAlignVertical.center,
// //                     style: const TextStyle(
// //                       fontSize: 16,
// //                       fontWeight: FontWeight.w500,
// //                       color: AppColors.textPrimary,
// //                     ),
// //                     decoration: InputDecoration(
// //                       hintText: 'What is this transfer for?',
// //                       hintStyle: TextStyle(color: AppColors.textSecondary),
// //                       border: InputBorder.none,
// //                       isDense: true,
// //                       contentPadding: const EdgeInsets.symmetric(
// //                         horizontal: 16,
// //                         vertical: 17,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _inputCard({
// //     required String title,
// //     required String hint,
// //     required IconData icon,
// //     required TextEditingController controller,
// //     TextInputType keyboardType = TextInputType.text,
// //   }) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Padding(
// //           padding: const EdgeInsets.only(left: 4, bottom: 8),
// //           child: Text(
// //             title,
// //             style: const TextStyle(
// //               fontSize: 14,
// //               fontWeight: FontWeight.w500,
// //               color: AppColors.textSecondary,
// //             ),
// //           ),
// //         ),
// //         Container(
// //           height: 56,
// //           decoration: BoxDecoration(
// //             gradient: const LinearGradient(
// //               begin: Alignment.topLeft,
// //               end: Alignment.bottomRight,
// //               colors: [
// //                 Color(0xFF2862BA),
// //                 Color(0xFF2862BA),
// //                 Color(0xFF89C8FB),
// //                 Color(0xFF2862BA),
// //                 Color(0xFF2862BA),
// //               ],
// //             ),
// //             borderRadius: BorderRadius.circular(16),
// //             border: Border.all(color: Colors.white.withOpacity(0.06)),
// //           ),
// //           child: Row(
// //             children: [
// //               Container(
// //                 width: 56,
// //                 height: 56,
// //                 decoration: BoxDecoration(
// //                   border: Border(
// //                     right: BorderSide(color: Colors.white.withOpacity(0.1)),
// //                   ),
// //                 ),
// //                 child: Icon(icon, color: AppColors.mutedText, size: 20),
// //               ),
// //               Expanded(
// //                 child: TextField(
// //                   controller: controller,
// //                   keyboardType: keyboardType,
// //                   style: const TextStyle(
// //                     fontSize: 18,
// //                     fontWeight: FontWeight.w500,
// //                     color: AppColors.textPrimary,
// //                   ),
// //                   decoration: InputDecoration(
// //                     hintText: hint,
// //                     hintStyle: const TextStyle(color: AppColors.textSecondary),
// //                     border: InputBorder.none,
// //                     contentPadding: const EdgeInsets.symmetric(horizontal: 16),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // // }
// // import 'package:flutter/material.dart';
// // import 'package:apex_investment_project/core/theme/appcolors.dart';
// // import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
// // import 'package:apex_investment_project/services/api_client.dart';
// // import 'package:apex_investment_project/services/p2p_service.dart';
// // import 'package:apex_investment_project/services/transaction_service.dart';

// // class P2PTransferScreen extends StatefulWidget {
// //   const P2PTransferScreen({super.key});

// //   @override
// //   State<P2PTransferScreen> createState() => _P2PTransferScreenState();
// // }

// // class _P2PTransferScreenState extends State<P2PTransferScreen> {
// //   final _receiverController = TextEditingController();
// //   final _amountController = TextEditingController();
// //   final _noteController = TextEditingController();

// //   double _p2pBalance = 0;
// //   double _transferAmount = 0.0;
// //   String? profilePictureUrl;
// //   bool _isSubmitting = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _fetchUserData();
// //     _amountController.addListener(_updateTransferAmount);
// //   }

// //   void _updateTransferAmount() {
// //     setState(() {
// //       _transferAmount = double.tryParse(_amountController.text) ?? 0.0;
// //     });
// //   }

// //   Future<void> _fetchUserData() async {
// //     try {
// //       final authData = await Future.wait<String?>([
// //         ApiClient.getToken(),
// //         ApiClient.getUserId(),
// //       ]);
// //       final token = authData[0];
// //       final userId = authData[1];
// //       if (token != null && userId != null) {
// //         final result = await TransactionService.fetchUserDetails(
// //           userId: userId,
// //           token: token,
// //         );
// //         if (result['success'] && mounted) {
// //           final userData = result['data']['user'] ?? result['data'];
// //           final p2pBalance = (userData?['p2pWallet'] ?? 0) as num;
// //           setState(() {
// //             profilePictureUrl = userData?['profilePictureUrl'];
// //             _p2pBalance = p2pBalance.toDouble();
// //           });
// //         }
// //       }
// //     } catch (e) {
// //       print('Error fetching user data: $e');
// //     }
// //   }

// //   @override
// //   void dispose() {
// //     _amountController.removeListener(_updateTransferAmount);
// //     _receiverController.dispose();
// //     _amountController.dispose();
// //     _noteController.dispose();
// //     super.dispose();
// //   }

// //   void _showSnack(String message, {bool isError = true}) {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text(message, style: const TextStyle(color: Colors.white)),
// //         backgroundColor: isError ? AppColors.error : AppColors.success,
// //         duration: const Duration(seconds: 3),
// //       ),
// //     );
// //   }

// //   Future<void> _submitP2PTransfer() async {
// //     if (_isSubmitting) return;

// //     final recipientEmail = _receiverController.text.trim();
// //     final amount = double.tryParse(_amountController.text.trim());
// //     final note = _noteController.text.trim();

// //     if (recipientEmail.isEmpty) {
// //       _showSnack('Please enter recipient email');
// //       return;
// //     }
// //     if (amount == null || amount <= 0) {
// //       _showSnack('Please enter a valid transfer amount');
// //       return;
// //     }
// //     if (amount > _p2pBalance) {
// //       _showSnack('Insufficient P2P balance');
// //       return;
// //     }

// //     setState(() => _isSubmitting = true);

// //     try {
// //       final result = await P2PService.transfer(
// //         recipientEmail: recipientEmail,
// //         amount: amount,
// //         note: note,
// //       );

// //       if (!mounted) return;

// //       final message = (result['message'] ?? 'Something went wrong').toString();

// //       if (result['success'] == true) {
// //         final data = result['data'];
// //         final newP2PBalance = data is Map<String, dynamic>
// //             ? data['newP2PBalance']
// //             : null;

// //         setState(() {
// //           _receiverController.clear();
// //           _amountController.clear();
// //           _noteController.clear();
// //           _transferAmount = 0.0;
// //           if (newP2PBalance is num) _p2pBalance = newP2PBalance.toDouble();
// //         });

// //         if (newP2PBalance is! num) {
// //           await _fetchUserData();
// //           if (!mounted) return;
// //         }
// //         _showSnack(message, isError: false);
// //       } else {
// //         _showSnack(message);
// //       }
// //     } finally {
// //       if (mounted) setState(() => _isSubmitting = false);
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: AppColors.backgroundDark,
// //       appBar: Coustomappbar(
// //         profilePictureUrl: profilePictureUrl,
// //         title: 'P2P Transfer',
// //         onNotificationTap: _showP2PHistory,
// //         actionIcon: Icons.history,
// //       ),
// //       body: SafeArea(
// //         child: SingleChildScrollView(
// //           padding: const EdgeInsets.all(20),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const SizedBox(height: 8),
// //               _balanceCard(),
// //               const SizedBox(height: 28),
// //               _sectionLabel('Enter Details'),
// //               const SizedBox(height: 16),
// //               _inputField(
// //                 label: 'RECIPIENT EMAIL / ID',
// //                 hint: "Enter recipient's email or ID",
// //                 icon: Icons.person_outline,
// //                 controller: _receiverController,
// //               ),
// //               const SizedBox(height: 16),
// //               _inputField(
// //                 label: 'AMOUNT (P2P TOKENS)',
// //                 hint: '0.00',
// //                 icon: Icons.toll_outlined,
// //                 controller: _amountController,
// //                 keyboardType: TextInputType.number,
// //               ),
// //               const SizedBox(height: 16),
// //               _noteField(),
// //               const SizedBox(height: 28),
// //               _breakdownCard(),
// //               const SizedBox(height: 20),
// //               _securityNote(),
// //               const SizedBox(height: 28),
// //               _primaryButton(
// //                 label: 'Confirm Transfer',
// //                 onPressed: _submitP2PTransfer,
// //                 isLoading: _isSubmitting,
// //               ),
// //               const SizedBox(height: 32),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   // ── Balance Card ─────────────────────────────────────
// //   Widget _balanceCard() {
// //     return Container(
// //       width: double.infinity,
// //       padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
// //       decoration: BoxDecoration(
// //         gradient: const LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [
// //             AppColors.primaryYellow,
// //             AppColors.lightYellow,
// //             AppColors.primaryYellow,
// //           ],
// //         ),
// //         borderRadius: BorderRadius.circular(24),
// //         boxShadow: [
// //           BoxShadow(
// //             color: AppColors.primaryYellow.withOpacity(0.25),
// //             blurRadius: 16,
// //             offset: const Offset(0, 8),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         children: [
// //           Text(
// //             'P2P WALLET BALANCE',
// //             style: TextStyle(
// //               fontSize: 12,
// //               fontWeight: FontWeight.w700,
// //               letterSpacing: 2,
// //               color: AppColors.black.withOpacity(0.65),
// //             ),
// //           ),
// //           const SizedBox(height: 8),
// //           Text(
// //             '\$${_p2pBalance.toStringAsFixed(2)}',
// //             style: const TextStyle(
// //               fontSize: 42,
// //               fontWeight: FontWeight.w700,
// //               color: AppColors.black,
// //               height: 1.1,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // ── Section label ─────────────────────────────────────
// //   Widget _sectionLabel(String text) => Text(
// //     text,
// //     style: const TextStyle(
// //       fontSize: 18,
// //       fontWeight: FontWeight.w700,
// //       color: AppColors.textPrimary,
// //       letterSpacing: 0.3,
// //     ),
// //   );

// //   // ── Input field ───────────────────────────────────────
// //   Widget _inputField({
// //     required String label,
// //     required String hint,
// //     required IconData icon,
// //     required TextEditingController controller,
// //     TextInputType keyboardType = TextInputType.text,
// //   }) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Padding(
// //           padding: const EdgeInsets.only(left: 2, bottom: 8),
// //           child: Text(
// //             label,
// //             style: TextStyle(
// //               fontSize: 11,
// //               fontWeight: FontWeight.w700,
// //               letterSpacing: 1.5,
// //               color: AppColors.textSecondary.withOpacity(0.8),
// //             ),
// //           ),
// //         ),
// //         Container(
// //           height: 56,
// //           decoration: BoxDecoration(
// //             color: AppColors.surface2,
// //             borderRadius: BorderRadius.circular(16),
// //             border: Border.all(
// //               color: AppColors.textSecondary.withOpacity(0.15),
// //               width: 1.5,
// //             ),
// //           ),
// //           child: Row(
// //             children: [
// //               Container(
// //                 width: 52,
// //                 height: 56,
// //                 decoration: BoxDecoration(
// //                   border: Border(
// //                     right: BorderSide(
// //                       color: AppColors.textSecondary.withOpacity(0.12),
// //                     ),
// //                   ),
// //                 ),
// //                 child: Icon(icon, color: AppColors.primaryYellow, size: 20),
// //               ),
// //               Expanded(
// //                 child: TextField(
// //                   controller: controller,
// //                   keyboardType: keyboardType,
// //                   style: const TextStyle(
// //                     fontSize: 15,
// //                     fontWeight: FontWeight.w500,
// //                     color: AppColors.textPrimary,
// //                   ),
// //                   decoration: InputDecoration(
// //                     hintText: hint,
// //                     hintStyle: TextStyle(
// //                       color: AppColors.textSecondary.withOpacity(0.45),
// //                     ),
// //                     border: InputBorder.none,
// //                     contentPadding: const EdgeInsets.symmetric(horizontal: 14),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   // ── Note field ────────────────────────────────────────
// //   Widget _noteField() {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Padding(
// //           padding: const EdgeInsets.only(left: 2, bottom: 8),
// //           child: Text(
// //             'NOTE (OPTIONAL)',
// //             style: TextStyle(
// //               fontSize: 11,
// //               fontWeight: FontWeight.w700,
// //               letterSpacing: 1.5,
// //               color: AppColors.textSecondary.withOpacity(0.8),
// //             ),
// //           ),
// //         ),
// //         Container(
// //           decoration: BoxDecoration(
// //             color: AppColors.surface2,
// //             borderRadius: BorderRadius.circular(16),
// //             border: Border.all(
// //               color: AppColors.textSecondary.withOpacity(0.15),
// //               width: 1.5,
// //             ),
// //           ),
// //           child: Row(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Container(
// //                 width: 52,
// //                 padding: const EdgeInsets.only(top: 16),
// //                 decoration: BoxDecoration(
// //                   border: Border(
// //                     right: BorderSide(
// //                       color: AppColors.textSecondary.withOpacity(0.12),
// //                     ),
// //                   ),
// //                 ),
// //                 child: const Icon(
// //                   Icons.sticky_note_2_outlined,
// //                   color: AppColors.primaryYellow,
// //                   size: 20,
// //                 ),
// //               ),
// //               Expanded(
// //                 child: TextField(
// //                   controller: _noteController,
// //                   maxLines: 2,
// //                   style: const TextStyle(
// //                     fontSize: 15,
// //                     color: AppColors.textPrimary,
// //                   ),
// //                   decoration: InputDecoration(
// //                     hintText: 'What is this transfer for?',
// //                     hintStyle: TextStyle(
// //                       color: AppColors.textSecondary.withOpacity(0.45),
// //                     ),
// //                     border: InputBorder.none,
// //                     contentPadding: const EdgeInsets.symmetric(
// //                       horizontal: 14,
// //                       vertical: 14,
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   // ── Breakdown card ────────────────────────────────────
// //   Widget _breakdownCard() {
// //     return Container(
// //       padding: const EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         color: AppColors.surface2,
// //         borderRadius: BorderRadius.circular(20),
// //         border: Border.all(
// //           color: AppColors.textSecondary.withOpacity(0.12),
// //           width: 1.5,
// //         ),
// //       ),
// //       child: Column(
// //         children: [
// //           _breakdownRow('Network Fee', '3%'),
// //           const SizedBox(height: 12),
// //           _breakdownRow('Processing Time', 'Instant'),
// //           const SizedBox(height: 16),
// //           Divider(color: AppColors.textSecondary.withOpacity(0.15), height: 1),
// //           const SizedBox(height: 16),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               const Text(
// //                 'Total Deducted',
// //                 style: TextStyle(
// //                   fontSize: 15,
// //                   fontWeight: FontWeight.w700,
// //                   color: AppColors.textPrimary,
// //                 ),
// //               ),
// //               Text(
// //                 '\$${_transferAmount.toStringAsFixed(2)}',
// //                 style: const TextStyle(
// //                   fontSize: 15,
// //                   fontWeight: FontWeight.w700,
// //                   color: AppColors.primaryYellow,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _breakdownRow(String label, String value) {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         Text(
// //           label,
// //           style: TextStyle(
// //             fontSize: 13,
// //             color: AppColors.textSecondary.withOpacity(0.8),
// //           ),
// //         ),
// //         Text(
// //           value,
// //           style: const TextStyle(
// //             fontSize: 13,
// //             fontWeight: FontWeight.w600,
// //             color: AppColors.textPrimary,
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   // ── Security note ─────────────────────────────────────
// //   Widget _securityNote() {
// //     return Row(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Icon(
// //           Icons.info_outline,
// //           size: 16,
// //           color: AppColors.textSecondary.withOpacity(0.6),
// //         ),
// //         const SizedBox(width: 8),
// //         Expanded(
// //           child: Text(
// //             'Ensure the recipient ID is correct before sending. P2P transfers are processed instantly and are irreversible.',
// //             style: TextStyle(
// //               fontSize: 12,
// //               color: AppColors.textSecondary.withOpacity(0.7),
// //               height: 1.5,
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   // ── Primary button ────────────────────────────────────
// //   Widget _primaryButton({
// //     required String label,
// //     required VoidCallback onPressed,
// //     required bool isLoading,
// //   }) {
// //     return GestureDetector(
// //       onTap: isLoading ? null : onPressed,
// //       child: Container(
// //         width: double.infinity,
// //         height: 58,
// //         decoration: BoxDecoration(
// //           gradient: const LinearGradient(
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //             colors: [
// //               AppColors.primaryYellow,
// //               AppColors.lightYellow,
// //               AppColors.primaryYellow,
// //             ],
// //           ),
// //           borderRadius: BorderRadius.circular(16),
// //           boxShadow: [
// //             BoxShadow(
// //               color: AppColors.primaryYellow.withOpacity(0.35),
// //               blurRadius: 16,
// //               offset: const Offset(0, 6),
// //             ),
// //           ],
// //         ),
// //         child: Center(
// //           child: isLoading
// //               ? const SizedBox(
// //                   width: 24,
// //                   height: 24,
// //                   child: CircularProgressIndicator(
// //                     strokeWidth: 2.5,
// //                     valueColor: AlwaysStoppedAnimation<Color>(AppColors.black),
// //                   ),
// //                 )
// //               : Text(
// //                   label,
// //                   style: const TextStyle(
// //                     fontSize: 16,
// //                     fontWeight: FontWeight.w700,
// //                     color: AppColors.black,
// //                     letterSpacing: 0.5,
// //                   ),
// //                 ),
// //         ),
// //       ),
// //     );
// //   }

// //   // ── P2P History bottom sheet ──────────────────────────
// //   Future<void> _showP2PHistory() async {
// //     final result = await P2PService.getHistory();
// //     if (!mounted) return;

// //     if (result['success'] != true) {
// //       _showSnack((result['message'] ?? 'Failed to fetch history').toString());
// //       return;
// //     }

// //     final data = result['data'];
// //     final transfers = data is Map<String, dynamic>
// //         ? (data['transfers'] as List<dynamic>? ?? const <dynamic>[])
// //         : const <dynamic>[];

// //     showModalBottomSheet<void>(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: Colors.transparent,
// //       builder: (sheetContext) {
// //         return Container(
// //           height: MediaQuery.of(sheetContext).size.height * 0.75,
// //           decoration: BoxDecoration(
// //             color: AppColors.surface2,
// //             borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
// //             border: Border.all(
// //               color: AppColors.textSecondary.withOpacity(0.15),
// //             ),
// //           ),
// //           child: Column(
// //             children: [
// //               const SizedBox(height: 12),
// //               Container(
// //                 width: 40,
// //                 height: 4,
// //                 decoration: BoxDecoration(
// //                   color: AppColors.textSecondary.withOpacity(0.3),
// //                   borderRadius: BorderRadius.circular(12),
// //                 ),
// //               ),
// //               const SizedBox(height: 16),
// //               const Padding(
// //                 padding: EdgeInsets.symmetric(horizontal: 20),
// //                 child: Align(
// //                   alignment: Alignment.centerLeft,
// //                   child: Text(
// //                     'P2P Transfer History',
// //                     style: TextStyle(
// //                       fontSize: 18,
// //                       fontWeight: FontWeight.w700,
// //                       color: AppColors.textPrimary,
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(height: 12),
// //               Expanded(
// //                 child: transfers.isEmpty
// //                     ? const Center(
// //                         child: Text(
// //                           'No transfer history found',
// //                           style: TextStyle(color: AppColors.textSecondary),
// //                         ),
// //                       )
// //                     : ListView.separated(
// //                         padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
// //                         itemCount: transfers.length,
// //                         separatorBuilder: (_, __) => const SizedBox(height: 10),
// //                         itemBuilder: (_, index) {
// //                           final item =
// //                               transfers[index] as Map<String, dynamic>? ?? {};
// //                           final type = (item['type'] ?? '-').toString();
// //                           final amount =
// //                               (item['amount'] as num?)?.toDouble() ?? 0.0;
// //                           final status = (item['status'] ?? 'completed')
// //                               .toString();
// //                           final note = (item['note'] ?? '').toString();
// //                           final createdAt = (item['createdAt'] ?? '')
// //                               .toString();
// //                           final systemFee =
// //                               (item['systemFee'] as num?)?.toDouble() ?? 0.0;
// //                           final amountAfterFee =
// //                               (item['amountAfterFee'] as num?)?.toDouble() ??
// //                               0.0;
// //                           final sender = item['sender'];
// //                           final recipient = item['recipient'];
// //                           final senderName = sender is Map
// //                               ? (sender['name'] ?? '-').toString()
// //                               : '-';
// //                           final recipientName = recipient is Map
// //                               ? (recipient['name'] ?? '-').toString()
// //                               : '-';
// //                           final isSent = type.toLowerCase() == 'sent';
// //                           final typeColor = isSent
// //                               ? AppColors.error
// //                               : AppColors.success;

// //                           return Container(
// //                             padding: const EdgeInsets.all(14),
// //                             decoration: BoxDecoration(
// //                               color: AppColors.backgroundDark,
// //                               borderRadius: BorderRadius.circular(16),
// //                               border: Border.all(
// //                                 color: AppColors.textSecondary.withOpacity(
// //                                   0.12,
// //                                 ),
// //                               ),
// //                             ),
// //                             child: Column(
// //                               crossAxisAlignment: CrossAxisAlignment.start,
// //                               children: [
// //                                 Row(
// //                                   mainAxisAlignment:
// //                                       MainAxisAlignment.spaceBetween,
// //                                   children: [
// //                                     Row(
// //                                       children: [
// //                                         Container(
// //                                           padding: const EdgeInsets.all(6),
// //                                           decoration: BoxDecoration(
// //                                             color: typeColor.withOpacity(0.15),
// //                                             shape: BoxShape.circle,
// //                                           ),
// //                                           child: Icon(
// //                                             isSent
// //                                                 ? Icons.north_east
// //                                                 : Icons.south_west,
// //                                             size: 14,
// //                                             color: typeColor,
// //                                           ),
// //                                         ),
// //                                         const SizedBox(width: 8),
// //                                         Text(
// //                                           type.toUpperCase(),
// //                                           style: TextStyle(
// //                                             fontSize: 12,
// //                                             fontWeight: FontWeight.w700,
// //                                             color: typeColor,
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                     _statusBadge(status),
// //                                   ],
// //                                 ),
// //                                 const SizedBox(height: 10),
// //                                 _historyRow('From', senderName),
// //                                 _historyRow('To', recipientName),
// //                                 _historyRow(
// //                                   'Amount',
// //                                   '\$${amount.toStringAsFixed(2)}',
// //                                   bold: true,
// //                                 ),
// //                                 if (systemFee > 0)
// //                                   _historyRow(
// //                                     'System Fee',
// //                                     '\$${systemFee.toStringAsFixed(2)}',
// //                                   ),
// //                                 if (amountAfterFee > 0)
// //                                   _historyRow(
// //                                     'After Fee',
// //                                     '\$${amountAfterFee.toStringAsFixed(2)}',
// //                                     bold: true,
// //                                   ),
// //                                 _historyRow('Date', _formatDate(createdAt)),
// //                                 if (note.trim().isNotEmpty)
// //                                   _historyRow('Note', note),
// //                               ],
// //                             ),
// //                           );
// //                         },
// //                       ),
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   Widget _historyRow(String label, String value, {bool bold = false}) =>
// //       Padding(
// //         padding: const EdgeInsets.only(top: 4),
// //         child: Row(
// //           children: [
// //             SizedBox(
// //               width: 90,
// //               child: Text(
// //                 label,
// //                 style: TextStyle(
// //                   fontSize: 12,
// //                   color: AppColors.textSecondary.withOpacity(0.7),
// //                 ),
// //               ),
// //             ),
// //             Expanded(
// //               child: Text(
// //                 value,
// //                 style: TextStyle(
// //                   fontSize: 12,
// //                   color: AppColors.textPrimary,
// //                   fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       );

// //   Widget _statusBadge(String status) {
// //     final normalized = status.toLowerCase();
// //     final color = normalized == 'completed'
// //         ? AppColors.success
// //         : normalized == 'pending'
// //         ? Colors.orangeAccent
// //         : AppColors.error;
// //     return Container(
// //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
// //       decoration: BoxDecoration(
// //         color: color.withOpacity(0.15),
// //         borderRadius: BorderRadius.circular(999),
// //       ),
// //       child: Text(
// //         normalized,
// //         style: TextStyle(
// //           color: color,
// //           fontSize: 11,
// //           fontWeight: FontWeight.w700,
// //         ),
// //       ),
// //     );
// //   }

// //   String _formatDate(String value) {
// //     final parsed = DateTime.tryParse(value);
// //     if (parsed == null) return '-';
// //     final l = parsed.toLocal();
// //     return '${l.year}-${l.month.toString().padLeft(2, '0')}-${l.day.toString().padLeft(2, '0')} ${l.hour.toString().padLeft(2, '0')}:${l.minute.toString().padLeft(2, '0')}';
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:apex_investment_project/services/p2p_service.dart';
// import 'package:apex_investment_project/services/transaction_service.dart';

// class P2PTransferScreen extends StatefulWidget {
//   const P2PTransferScreen({super.key});

//   @override
//   State<P2PTransferScreen> createState() => _P2PTransferScreenState();
// }

// class _P2PTransferScreenState extends State<P2PTransferScreen> {
//   final _receiverController = TextEditingController();
//   final _amountController = TextEditingController();
//   final _noteController = TextEditingController();

//   double _p2pBalance = 0;
//   double _transferAmount = 0.0;
//   String? profilePictureUrl;
//   bool _isSubmitting = false;

//   @override
//   void initState() {
//     super.initState();
//     _fetchUserData();
//     _amountController.addListener(_updateTransferAmount);
//   }

//   void _updateTransferAmount() {
//     setState(() {
//       _transferAmount = double.tryParse(_amountController.text) ?? 0.0;
//     });
//   }

//   Future<void> _fetchUserData() async {
//     try {
//       final authData = await Future.wait<String?>([
//         ApiClient.getToken(),
//         ApiClient.getUserId(),
//       ]);
//       final token = authData[0];
//       final userId = authData[1];
//       if (token != null && userId != null) {
//         final result = await TransactionService.fetchUserDetails(
//           userId: userId,
//           token: token,
//         );
//         if (result['success'] && mounted) {
//           final userData = result['data']['user'] ?? result['data'];
//           final p2pBalance = (userData?['p2pWallet'] ?? 0) as num;
//           setState(() {
//             profilePictureUrl = userData?['profilePictureUrl'];
//             _p2pBalance = p2pBalance.toDouble();
//           });
//         }
//       }
//     } catch (e) {
//       print('Error fetching user data: $e');
//     }
//   }

//   @override
//   void dispose() {
//     _amountController.removeListener(_updateTransferAmount);
//     _receiverController.dispose();
//     _amountController.dispose();
//     _noteController.dispose();
//     super.dispose();
//   }

//   void _showSnack(String message, {bool isError = true}) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message, style: const TextStyle(color: Colors.white)),
//         backgroundColor: isError ? AppColors.error : AppColors.success,
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }

//   Future<void> _submitP2PTransfer() async {
//     if (_isSubmitting) return;

//     final recipientEmail = _receiverController.text.trim();
//     final amount = double.tryParse(_amountController.text.trim());
//     final note = _noteController.text.trim();

//     if (recipientEmail.isEmpty) {
//       _showSnack('Please enter recipient email');
//       return;
//     }
//     if (amount == null || amount <= 0) {
//       _showSnack('Please enter a valid transfer amount');
//       return;
//     }
//     if (amount > _p2pBalance) {
//       _showSnack('Insufficient P2P balance');
//       return;
//     }

//     setState(() => _isSubmitting = true);

//     try {
//       final result = await P2PService.transfer(
//         recipientEmail: recipientEmail,
//         amount: amount,
//         note: note,
//       );

//       if (!mounted) return;

//       final message = (result['message'] ?? 'Something went wrong').toString();

//       if (result['success'] == true) {
//         final data = result['data'];
//         final newP2PBalance = data is Map<String, dynamic>
//             ? data['newP2PBalance']
//             : null;

//         setState(() {
//           _receiverController.clear();
//           _amountController.clear();
//           _noteController.clear();
//           _transferAmount = 0.0;
//           if (newP2PBalance is num) _p2pBalance = newP2PBalance.toDouble();
//         });

//         if (newP2PBalance is! num) {
//           await _fetchUserData();
//           if (!mounted) return;
//         }
//         _showSnack(message, isError: false);
//       } else {
//         _showSnack(message);
//       }
//     } finally {
//       if (mounted) setState(() => _isSubmitting = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       appBar: Coustomappbar(
//         profilePictureUrl: profilePictureUrl,
//         title: 'P2P Transfer',
//         onNotificationTap: _showP2PHistory,
//         actionIcon: Icons.history,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 8),
//               _balanceCard(),
//               const SizedBox(height: 28),
//               _sectionLabel('Enter Details'),
//               const SizedBox(height: 16),
//               _inputField(
//                 label: 'RECIPIENT EMAIL / ID',
//                 hint: "Enter recipient's email or ID",
//                 icon: Icons.person_outline,
//                 controller: _receiverController,
//               ),
//               const SizedBox(height: 16),
//               _inputField(
//                 label: 'AMOUNT (P2P TOKENS)',
//                 hint: '0.00',
//                 icon: Icons.toll_outlined,
//                 controller: _amountController,
//                 keyboardType: TextInputType.number,
//               ),
//               const SizedBox(height: 16),
//               _noteField(),
//               const SizedBox(height: 28),
//               _breakdownCard(),
//               const SizedBox(height: 20),
//               _securityNote(),
//               const SizedBox(height: 28),
//               _primaryButton(
//                 label: 'Confirm Transfer',
//                 onPressed: _submitP2PTransfer,
//                 isLoading: _isSubmitting,
//               ),
//               const SizedBox(height: 32),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ── Balance Card ─────────────────────────────────────
//   Widget _balanceCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             AppColors.primaryYellow,
//             AppColors.lightYellow,
//             AppColors.primaryYellow,
//           ],
//         ),
//         borderRadius: BorderRadius.circular(24),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primaryYellow.withOpacity(0.25),
//             blurRadius: 16,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Text(
//             'P2P WALLET BALANCE',
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w700,
//               letterSpacing: 2,
//               color: AppColors.black.withOpacity(0.65),
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             '\$${_p2pBalance.toStringAsFixed(2)}',
//             style: const TextStyle(
//               fontSize: 42,
//               fontWeight: FontWeight.w700,
//               color: AppColors.black,
//               height: 1.1,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Section label ─────────────────────────────────────
//   Widget _sectionLabel(String text) => Text(
//     text,
//     style: const TextStyle(
//       fontSize: 18,
//       fontWeight: FontWeight.w700,
//       color: AppColors.textPrimary,
//       letterSpacing: 0.3,
//     ),
//   );

//   // ── Input field ───────────────────────────────────────
//   Widget _inputField({
//     required String label,
//     required String hint,
//     required IconData icon,
//     required TextEditingController controller,
//     TextInputType keyboardType = TextInputType.text,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(left: 2, bottom: 8),
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w700,
//               letterSpacing: 1.5,
//               color: AppColors.textSecondary.withOpacity(0.8),
//             ),
//           ),
//         ),
//         Container(
//           height: 56,
//           decoration: BoxDecoration(
//             color: AppColors.surface2,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: AppColors.textSecondary.withOpacity(0.15),
//               width: 1.5,
//             ),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 52,
//                 height: 56,
//                 decoration: BoxDecoration(
//                   border: Border(
//                     right: BorderSide(
//                       color: AppColors.textSecondary.withOpacity(0.12),
//                     ),
//                   ),
//                 ),
//                 child: Icon(icon, color: AppColors.primaryYellow, size: 20),
//               ),
//               Expanded(
//                 child: TextField(
//                   controller: controller,
//                   keyboardType: keyboardType,
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w500,
//                     color: AppColors.textPrimary,
//                   ),
//                   decoration: InputDecoration(
//                     hintText: hint,
//                     hintStyle: TextStyle(
//                       color: AppColors.textSecondary.withOpacity(0.45),
//                     ),
//                     border: InputBorder.none,
//                     contentPadding: const EdgeInsets.symmetric(horizontal: 14),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   // ── Note field ────────────────────────────────────────
//   Widget _noteField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(left: 2, bottom: 8),
//           child: Text(
//             'NOTE (OPTIONAL)',
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w700,
//               letterSpacing: 1.5,
//               color: AppColors.textSecondary.withOpacity(0.8),
//             ),
//           ),
//         ),
//         Container(
//           decoration: BoxDecoration(
//             color: AppColors.surface2,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: AppColors.textSecondary.withOpacity(0.15),
//               width: 1.5,
//             ),
//           ),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 width: 52,
//                 padding: const EdgeInsets.only(top: 16),
//                 decoration: BoxDecoration(
//                   border: Border(
//                     right: BorderSide(
//                       color: AppColors.textSecondary.withOpacity(0.12),
//                     ),
//                   ),
//                 ),
//                 child: const Icon(
//                   Icons.sticky_note_2_outlined,
//                   color: AppColors.primaryYellow,
//                   size: 20,
//                 ),
//               ),
//               Expanded(
//                 child: TextField(
//                   controller: _noteController,
//                   maxLines: 2,
//                   style: const TextStyle(
//                     fontSize: 15,
//                     color: AppColors.textPrimary,
//                   ),
//                   decoration: InputDecoration(
//                     hintText: 'What is this transfer for?',
//                     hintStyle: TextStyle(
//                       color: AppColors.textSecondary.withOpacity(0.45),
//                     ),
//                     border: InputBorder.none,
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 14,
//                       vertical: 14,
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

//   // ── Breakdown card ────────────────────────────────────
//   Widget _breakdownCard() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.textSecondary.withOpacity(0.12),
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         children: [
//           _breakdownRow('Network Fee', '3%'),
//           const SizedBox(height: 12),
//           _breakdownRow('Processing Time', 'Instant'),
//           const SizedBox(height: 16),
//           Divider(color: AppColors.textSecondary.withOpacity(0.15), height: 1),
//           const SizedBox(height: 16),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Total Deducted',
//                 style: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//               Text(
//                 '\$${_transferAmount.toStringAsFixed(2)}',
//                 style: const TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.primaryYellow,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _breakdownRow(String label, String value) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 13,
//             color: AppColors.textSecondary.withOpacity(0.8),
//           ),
//         ),
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w600,
//             color: AppColors.textPrimary,
//           ),
//         ),
//       ],
//     );
//   }

//   // ── Security note ─────────────────────────────────────
//   Widget _securityNote() {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(
//           Icons.info_outline,
//           size: 16,
//           color: AppColors.textSecondary.withOpacity(0.6),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Text(
//             'Ensure the recipient ID is correct before sending. P2P transfers are processed instantly and are irreversible.',
//             style: TextStyle(
//               fontSize: 12,
//               color: AppColors.textSecondary.withOpacity(0.7),
//               height: 1.5,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // ── Primary button ────────────────────────────────────
//   Widget _primaryButton({
//     required String label,
//     required VoidCallback onPressed,
//     required bool isLoading,
//   }) {
//     return GestureDetector(
//       onTap: isLoading ? null : onPressed,
//       child: Container(
//         width: double.infinity,
//         height: 58,
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               AppColors.primaryYellow,
//               AppColors.lightYellow,
//               AppColors.primaryYellow,
//             ],
//           ),
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.primaryYellow.withOpacity(0.35),
//               blurRadius: 16,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: Center(
//           child: isLoading
//               ? const SizedBox(
//                   width: 24,
//                   height: 24,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2.5,
//                     valueColor: AlwaysStoppedAnimation<Color>(AppColors.black),
//                   ),
//                 )
//               : Text(
//                   label,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.black,
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//         ),
//       ),
//     );
//   }

//   // ── P2P History bottom sheet ──────────────────────────
//   Future<void> _showP2PHistory() async {
//     final result = await P2PService.getHistory();
//     if (!mounted) return;

//     if (result['success'] != true) {
//       _showSnack((result['message'] ?? 'Failed to fetch history').toString());
//       return;
//     }

//     final data = result['data'];
//     final transfers = data is Map<String, dynamic>
//         ? (data['transfers'] as List<dynamic>? ?? const <dynamic>[])
//         : const <dynamic>[];

//     showModalBottomSheet<void>(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (sheetContext) {
//         return Container(
//           height: MediaQuery.of(sheetContext).size.height * 0.75,
//           decoration: BoxDecoration(
//             color: AppColors.surface2,
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
//             border: Border.all(
//               color: AppColors.textSecondary.withOpacity(0.15),
//             ),
//           ),
//           child: Column(
//             children: [
//               const SizedBox(height: 12),
//               Container(
//                 width: 40,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: AppColors.textSecondary.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 20),
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     'P2P Transfer History',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w700,
//                       color: AppColors.textPrimary,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               Expanded(
//                 child: transfers.isEmpty
//                     ? const Center(
//                         child: Text(
//                           'No transfer history found',
//                           style: TextStyle(color: AppColors.textSecondary),
//                         ),
//                       )
//                     : ListView.separated(
//                         padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
//                         itemCount: transfers.length,
//                         separatorBuilder: (_, __) => const SizedBox(height: 10),
//                         itemBuilder: (_, index) {
//                           final item =
//                               transfers[index] as Map<String, dynamic>? ?? {};
//                           final type = (item['type'] ?? '-').toString();
//                           final amount =
//                               (item['amount'] as num?)?.toDouble() ?? 0.0;
//                           final status = (item['status'] ?? 'completed')
//                               .toString();
//                           final note = (item['note'] ?? '').toString();

//                           // ── FIX: try both 'createdAt' and 'transferredAt'
//                           // The history endpoint uses 'createdAt' but the
//                           // transfer response uses 'transferredAt'. Accept
//                           // whichever is present and non-empty.
//                           final rawDate = _firstNonEmpty([
//                             item['createdAt']?.toString(),
//                             item['transferredAt']?.toString(),
//                             item['date']?.toString(),
//                           ]);

//                           final systemFee =
//                               (item['systemFee'] as num?)?.toDouble() ?? 0.0;
//                           final amountAfterFee =
//                               (item['amountAfterFee'] as num?)?.toDouble() ??
//                               0.0;
//                           final sender = item['sender'];
//                           final recipient = item['recipient'];
//                           final senderName = sender is Map
//                               ? (sender['name'] ?? '-').toString()
//                               : '-';
//                           final recipientName = recipient is Map
//                               ? (recipient['name'] ?? '-').toString()
//                               : '-';
//                           final isSent = type.toLowerCase() == 'sent';
//                           final typeColor = isSent
//                               ? AppColors.error
//                               : AppColors.success;

//                           return Container(
//                             padding: const EdgeInsets.all(14),
//                             decoration: BoxDecoration(
//                               color: AppColors.backgroundDark,
//                               borderRadius: BorderRadius.circular(16),
//                               border: Border.all(
//                                 color: AppColors.textSecondary.withOpacity(
//                                   0.12,
//                                 ),
//                               ),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         Container(
//                                           padding: const EdgeInsets.all(6),
//                                           decoration: BoxDecoration(
//                                             color: typeColor.withOpacity(0.15),
//                                             shape: BoxShape.circle,
//                                           ),
//                                           child: Icon(
//                                             isSent
//                                                 ? Icons.north_east
//                                                 : Icons.south_west,
//                                             size: 14,
//                                             color: typeColor,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 8),
//                                         Text(
//                                           type.toUpperCase(),
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w700,
//                                             color: typeColor,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     _statusBadge(status),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 10),
//                                 _historyRow('From', senderName),
//                                 _historyRow('To', recipientName),
//                                 _historyRow(
//                                   'Amount',
//                                   '\$${amount.toStringAsFixed(2)}',
//                                   bold: true,
//                                 ),
//                                 if (systemFee > 0)
//                                   _historyRow(
//                                     'System Fee',
//                                     '\$${systemFee.toStringAsFixed(2)}',
//                                   ),
//                                 if (amountAfterFee > 0)
//                                   _historyRow(
//                                     'After Fee',
//                                     '\$${amountAfterFee.toStringAsFixed(2)}',
//                                     bold: true,
//                                   ),
//                                 // ── FIX: always show Date row; use
//                                 // _formatDate which now handles all ISO
//                                 // variants and never silently hides the row.
//                                 _historyRow('Date', _formatDate(rawDate)),
//                                 if (note.trim().isNotEmpty)
//                                   _historyRow('Note', note),
//                               ],
//                             ),
//                           );
//                         },
//                       ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   /// Returns the first non-null, non-empty string from [candidates].
//   String _firstNonEmpty(List<String?> candidates) {
//     for (final c in candidates) {
//       if (c != null && c.trim().isNotEmpty) return c.trim();
//     }
//     return '';
//   }

//   Widget _historyRow(String label, String value, {bool bold = false}) =>
//       Padding(
//         padding: const EdgeInsets.only(top: 4),
//         child: Row(
//           children: [
//             SizedBox(
//               width: 90,
//               child: Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 12,
//                   color: AppColors.textSecondary.withOpacity(0.7),
//                 ),
//               ),
//             ),
//             Expanded(
//               child: Text(
//                 value,
//                 style: TextStyle(
//                   fontSize: 12,
//                   color: AppColors.textPrimary,
//                   fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );

//   Widget _statusBadge(String status) {
//     final normalized = status.toLowerCase();
//     final color = normalized == 'completed'
//         ? AppColors.success
//         : normalized == 'pending'
//         ? Colors.orangeAccent
//         : AppColors.error;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.15),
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

//   /// Parses an ISO 8601 datetime string robustly.
//   ///
//   /// Handles:
//   ///   • Standard ISO with Z suffix:   "2026-06-10T10:00:00.000Z"
//   ///   • With timezone offset:          "2026-06-10T10:00:00.000+05:00"
//   ///   • Without milliseconds:          "2026-06-10T10:00:00Z"
//   ///   • Space-separated (some DBs):    "2026-06-10 10:00:00"
//   ///   • Epoch milliseconds (number):   1717999200000
//   ///
//   /// Returns a formatted "YYYY-MM-DD HH:mm" string, or the raw value if
//   /// parsing fails (so you can see exactly what the server sent).
//   String _formatDate(String value) {
//     if (value.isEmpty) return 'No date';

//     // Try direct parse first (handles standard ISO 8601 with Z or +offset).
//     DateTime? parsed = DateTime.tryParse(value);

//     // Some servers send space instead of T — replace and retry.
//     if (parsed == null && value.contains(' ') && value.contains('-')) {
//       parsed = DateTime.tryParse(value.replaceFirst(' ', 'T'));
//     }

//     // Some servers send epoch milliseconds as a string.
//     if (parsed == null) {
//       final ms = int.tryParse(value);
//       if (ms != null) {
//         parsed = DateTime.fromMillisecondsSinceEpoch(ms);
//       }
//     }

//     // Still null — return the raw value so it's visible for debugging
//     // instead of silently showing '-'.
//     if (parsed == null) return value;

//     final l = parsed.toLocal();
//     final y = l.year.toString();
//     final mo = l.month.toString().padLeft(2, '0');
//     final d = l.day.toString().padLeft(2, '0');
//     final h = l.hour.toString().padLeft(2, '0');
//     final mi = l.minute.toString().padLeft(2, '0');
//     return '$y-$mo-$d $h:$mi';
//   }
// }
import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/p2p_service.dart';
import 'package:apex_investment_project/services/transaction_service.dart';

class P2PTransferScreen extends StatefulWidget {
  const P2PTransferScreen({super.key});

  @override
  State<P2PTransferScreen> createState() => _P2PTransferScreenState();
}

class _P2PTransferScreenState extends State<P2PTransferScreen> {
  final _receiverController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  double _p2pBalance = 0;
  double _transferAmount = 0.0;
  String? profilePictureUrl;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
    _amountController.addListener(_updateTransferAmount);
  }

  void _updateTransferAmount() {
    setState(() {
      _transferAmount = double.tryParse(_amountController.text) ?? 0.0;
    });
  }

  Future<void> _fetchUserData() async {
    try {
      final authData = await Future.wait<String?>([
        ApiClient.getToken(),
        ApiClient.getUserId(),
      ]);
      final token = authData[0];
      final userId = authData[1];
      if (token != null && userId != null) {
        final result = await TransactionService.fetchUserDetails(
          userId: userId,
          token: token,
        );
        if (result['success'] && mounted) {
          final userData = result['data']['user'] ?? result['data'];
          final p2pBalance = (userData?['p2pWallet'] ?? 0) as num;
          setState(() {
            profilePictureUrl = userData?['profilePictureUrl'];
            _p2pBalance = p2pBalance.toDouble();
          });
        }
      }
    } catch (e) {
      print('Error fetching user data: $e');
    }
  }

  @override
  void dispose() {
    _amountController.removeListener(_updateTransferAmount);
    _receiverController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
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

  Future<void> _submitP2PTransfer() async {
    if (_isSubmitting) return;

    final recipientEmail = _receiverController.text.trim();
    final amount = double.tryParse(_amountController.text.trim());
    final note = _noteController.text.trim();

    if (recipientEmail.isEmpty) {
      _showSnack('Please enter recipient email');
      return;
    }
    if (amount == null || amount <= 0) {
      _showSnack('Please enter a valid transfer amount');
      return;
    }
    if (amount > _p2pBalance) {
      _showSnack('Insufficient P2P balance');
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final result = await P2PService.transfer(
        recipientEmail: recipientEmail,
        amount: amount,
        note: note,
      );

      if (!mounted) return;

      final message = (result['message'] ?? 'Something went wrong').toString();

      if (result['success'] == true) {
        final data = result['data'];
        final newP2PBalance = data is Map<String, dynamic>
            ? data['newP2PBalance']
            : null;

        setState(() {
          _receiverController.clear();
          _amountController.clear();
          _noteController.clear();
          _transferAmount = 0.0;
          if (newP2PBalance is num) _p2pBalance = newP2PBalance.toDouble();
        });

        if (newP2PBalance is! num) {
          await _fetchUserData();
          if (!mounted) return;
        }
        _showSnack(message, isError: false);
      } else {
        _showSnack(message);
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: Coustomappbar(
        profilePictureUrl: profilePictureUrl,
        title: 'P2P Transfer',
        onNotificationTap: _showP2PHistory,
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
              _inputField(
                label: 'RECIPIENT EMAIL / ID',
                hint: "Enter recipient's email or ID",
                icon: Icons.person_outline,
                controller: _receiverController,
              ),
              const SizedBox(height: 16),
              _inputField(
                label: 'AMOUNT (P2P TOKENS)',
                hint: '0.00',
                icon: Icons.toll_outlined,
                controller: _amountController,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              _noteField(),
              const SizedBox(height: 28),
              _breakdownCard(),
              const SizedBox(height: 20),
              _securityNote(),
              const SizedBox(height: 28),
              _primaryButton(
                label: 'Confirm Transfer',
                onPressed: _submitP2PTransfer,
                isLoading: _isSubmitting,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  // ── Balance Card ─────────────────────────────────────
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
            'P2P WALLET BALANCE',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
              color: AppColors.black.withOpacity(0.65),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${_p2pBalance.toStringAsFixed(2)}',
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

  // ── Section label ─────────────────────────────────────
  Widget _sectionLabel(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: 0.3,
    ),
  );

  // ── Input field ───────────────────────────────────────
  Widget _inputField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: AppColors.textSecondary.withOpacity(0.8),
            ),
          ),
        ),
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
                height: 56,
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.12),
                    ),
                  ),
                ),
                child: Icon(icon, color: AppColors.primaryYellow, size: 20),
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: keyboardType,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: TextStyle(
                      color: AppColors.textSecondary.withOpacity(0.45),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Note field ────────────────────────────────────────
  Widget _noteField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 8),
          child: Text(
            'NOTE (OPTIONAL)',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: AppColors.textSecondary.withOpacity(0.8),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.textSecondary.withOpacity(0.15),
              width: 1.5,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                padding: const EdgeInsets.only(top: 16),
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.12),
                    ),
                  ),
                ),
                child: const Icon(
                  Icons.sticky_note_2_outlined,
                  color: AppColors.primaryYellow,
                  size: 20,
                ),
              ),
              Expanded(
                child: TextField(
                  controller: _noteController,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: 'What is this transfer for?',
                    hintStyle: TextStyle(
                      color: AppColors.textSecondary.withOpacity(0.45),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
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

  // ── Breakdown card ────────────────────────────────────
  Widget _breakdownCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.textSecondary.withOpacity(0.12),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          _breakdownRow('Network Fee', '3%'),
          const SizedBox(height: 12),
          _breakdownRow('Processing Time', 'Instant'),
          const SizedBox(height: 16),
          Divider(color: AppColors.textSecondary.withOpacity(0.15), height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Deducted',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '\$${_transferAmount.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryYellow,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _breakdownRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary.withOpacity(0.8),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  // ── Security note ─────────────────────────────────────
  Widget _securityNote() {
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
            'Ensure the recipient ID is correct before sending. P2P transfers are processed instantly and are irreversible.',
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

  // ── Primary button ────────────────────────────────────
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

  // ── P2P History bottom sheet ──────────────────────────
  Future<void> _showP2PHistory() async {
    final result = await P2PService.getHistory();
    if (!mounted) return;

    if (result['success'] != true) {
      _showSnack((result['message'] ?? 'Failed to fetch history').toString());
      return;
    }

    final data = result['data'];
    final transfers = data is Map<String, dynamic>
        ? (data['transfers'] as List<dynamic>? ?? const <dynamic>[])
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
                    'P2P Transfer History',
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
                child: transfers.isEmpty
                    ? const Center(
                        child: Text(
                          'No transfer history found',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        itemCount: transfers.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, index) {
                          final item =
                              transfers[index] as Map<String, dynamic>? ?? {};

                          // DEBUG: print all keys + values so we can see
                          // exactly what the server sends for this item.
                          debugPrint(
                            '[P2P History] item[$index] keys: ${item.keys.toList()}',
                          );
                          debugPrint('[P2P History] item[$index] full: $item');

                          final type = (item['type'] ?? '-').toString();
                          final amount =
                              (item['amount'] as num?)?.toDouble() ?? 0.0;
                          final status = (item['status'] ?? 'completed')
                              .toString();
                          final note = (item['note'] ?? '').toString();

                          // Try every possible date field name the server
                          // might use. The debug print above will tell us
                          // the exact field name if none of these match.
                          final rawDate = _firstNonEmpty([
                            item['createdAt']?.toString(),
                            item['transferredAt']?.toString(),
                            item['created_at']?.toString(),
                            item['date']?.toString(),
                            item['timestamp']?.toString(),
                            item['time']?.toString(),
                          ]);
                          debugPrint(
                            '[P2P History] rawDate for item[$index]: "$rawDate"',
                          );

                          final systemFee =
                              (item['systemFee'] as num?)?.toDouble() ?? 0.0;
                          final amountAfterFee =
                              (item['amountAfterFee'] as num?)?.toDouble() ??
                              0.0;
                          final sender = item['sender'];
                          final recipient = item['recipient'];
                          final senderName = sender is Map
                              ? (sender['name'] ?? '-').toString()
                              : '-';
                          final recipientName = recipient is Map
                              ? (recipient['name'] ?? '-').toString()
                              : '-';
                          final isSent = type.toLowerCase() == 'sent';
                          final typeColor = isSent
                              ? AppColors.error
                              : AppColors.success;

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
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: typeColor.withOpacity(0.15),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            isSent
                                                ? Icons.north_east
                                                : Icons.south_west,
                                            size: 14,
                                            color: typeColor,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          type.toUpperCase(),
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: typeColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                    _statusBadge(status),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                _historyRow('From', senderName),
                                _historyRow('To', recipientName),
                                _historyRow(
                                  'Amount',
                                  '\$${amount.toStringAsFixed(2)}',
                                  bold: true,
                                ),
                                if (systemFee > 0)
                                  _historyRow(
                                    'System Fee',
                                    '\$${systemFee.toStringAsFixed(2)}',
                                  ),
                                if (amountAfterFee > 0)
                                  _historyRow(
                                    'After Fee',
                                    '\$${amountAfterFee.toStringAsFixed(2)}',
                                    bold: true,
                                  ),
                                // ── FIX: always show Date row; use
                                // _formatDate which now handles all ISO
                                // variants and never silently hides the row.
                                //    _historyRow('Date', _formatDate(rawDate)),
                                if (note.trim().isNotEmpty)
                                  _historyRow('Note', note),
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

  /// Returns the first non-null, non-empty string from [candidates].
  String _firstNonEmpty(List<String?> candidates) {
    for (final c in candidates) {
      if (c != null && c.trim().isNotEmpty) return c.trim();
    }
    return '';
  }

  Widget _historyRow(String label, String value, {bool bold = false}) =>
      Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(
          children: [
            SizedBox(
              width: 90,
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
        : normalized == 'pending'
        ? Colors.orangeAccent
        : AppColors.error;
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

  /// Parses an ISO 8601 datetime string robustly.
  ///
  /// Handles:
  ///   • Standard ISO with Z suffix:   "2026-06-10T10:00:00.000Z"
  ///   • With timezone offset:          "2026-06-10T10:00:00.000+05:00"
  ///   • Without milliseconds:          "2026-06-10T10:00:00Z"
  ///   • Space-separated (some DBs):    "2026-06-10 10:00:00"
  ///   • Epoch milliseconds (number):   1717999200000
  ///
  /// Returns a formatted "YYYY-MM-DD HH:mm" string, or the raw value if
  /// parsing fails (so you can see exactly what the server sent).
  String _formatDate(String value) {
    if (value.isEmpty) return 'No date';

    // Try direct parse first (handles standard ISO 8601 with Z or +offset).
    DateTime? parsed = DateTime.tryParse(value);

    // Some servers send space instead of T — replace and retry.
    if (parsed == null && value.contains(' ') && value.contains('-')) {
      parsed = DateTime.tryParse(value.replaceFirst(' ', 'T'));
    }

    // Some servers send epoch milliseconds as a string.
    if (parsed == null) {
      final ms = int.tryParse(value);
      if (ms != null) {
        parsed = DateTime.fromMillisecondsSinceEpoch(ms);
      }
    }

    // Still null — return the raw value so it's visible for debugging
    // instead of silently showing '-'.
    if (parsed == null) return value;

    final l = parsed.toLocal();
    final y = l.year.toString();
    final mo = l.month.toString().padLeft(2, '0');
    final d = l.day.toString().padLeft(2, '0');
    final h = l.hour.toString().padLeft(2, '0');
    final mi = l.minute.toString().padLeft(2, '0');
    return '$y-$mo-$d $h:$mi';
  }
}

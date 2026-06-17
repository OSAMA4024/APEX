// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/services/transaction_service.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:apex_investment_project/utils/snackbar_helper.dart';
// import 'package:flutter/services.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';
// import 'package:apex_investment_project/core/theme/appcolors.dart';

// class TransactionDetailsScreen extends StatefulWidget {
//   final String? transactionId;
//   final String? amount;
//   final String? screenshotUrl;
//   final String? userId;

//   const TransactionDetailsScreen({
//     super.key,
//     this.transactionId,
//     this.amount,
//     this.screenshotUrl,
//     this.userId,
//   });

//   @override
//   State<TransactionDetailsScreen> createState() =>
//       _TransactionDetailsScreenState();
// }

// class _TransactionDetailsScreenState extends State<TransactionDetailsScreen> {
//   bool _isLoading = false;
//   bool _showMessage = false;
//   bool _isFormMode = true;
//   bool _isGatewaySelectionMode = true;
//   String? _transactionId;
//   String? _amount;
//   String? _screenshotUrl;
//   String? _userId;
//   String? _errorMessage;
//   bool _isHistoryLoading = false;
//   String? _historyError;
//   List<Map<String, dynamic>> _transactions = [];
//   final String _status = 'Pending Verification';

//   final _amountController = TextEditingController();
//   final _transactionIdController = TextEditingController();
//   final _depositNameController = TextEditingController();

//   File? _selectedImage;
//   bool _isPickingImage = false;

//   final ImagePicker _imagePicker = ImagePicker();
//   final ScrollController _screenScrollController = ScrollController();
//   List<Map<String, dynamic>> _gateways = [];
//   Map<String, dynamic>? _selectedGateway;

//   @override
//   void initState() {
//     super.initState();
//     _fetchGateways();
//     _fetchTransactionHistory();
//     if (widget.transactionId != null &&
//         widget.amount != null &&
//         widget.screenshotUrl != null) {
//       _transactionId = widget.transactionId;
//       _amount = widget.amount;
//       _screenshotUrl = widget.screenshotUrl;
//       _userId = widget.userId;
//       _isFormMode = false;
//     }
//   }

//   Future<void> _refreshScreen() async {
//     await Future.wait([_fetchGateways(), _fetchTransactionHistory()]);
//   }

//   Future<void> _fetchGateways() async {
//     setState(() {
//       _isLoading = true;
//       _errorMessage = null;
//     });

//     try {
//       final token = await ApiClient.getToken();
//       final result = await TransactionService.getAllGateways(token: token);

//       if (!mounted) return;

//       if (result['success']) {
//         final gateways = result['data']['gateways'] ?? [];
//         setState(() {
//           _gateways = List<Map<String, dynamic>>.from(gateways);
//           _isLoading = false;
//         });
//       } else {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = result['message'];
//         });
//         SnackBarHelper.showError(context, result['message']);
//       }
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'Failed to load gateways';
//       });
//       SnackBarHelper.showError(context, 'Error: $e');
//     }
//   }

//   Future<void> _fetchTransactionHistory() async {
//     setState(() {
//       _isHistoryLoading = true;
//       _historyError = null;
//     });

//     try {
//       final token = await ApiClient.getToken();
//       if (token == null || token.isEmpty) {
//         if (!mounted) return;
//         setState(() {
//           _isHistoryLoading = false;
//           _historyError = 'Authentication required';
//         });
//         return;
//       }

//       final result = await TransactionService.getMyTransactions(token: token);
//       if (!mounted) return;

//       if (result['success']) {
//         final data = result['data'] ?? {};
//         final transactions = data['transactions'] ?? [];
//         setState(() {
//           _transactions = List<Map<String, dynamic>>.from(transactions);
//           _isHistoryLoading = false;
//         });
//       } else {
//         setState(() {
//           _isHistoryLoading = false;
//           _historyError = result['message'] ?? 'Failed to load transactions';
//         });
//       }
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _isHistoryLoading = false;
//         _historyError = 'Failed to load transactions';
//       });
//     }
//   }

//   Future<void> _pickImage() async {
//     if (_isPickingImage) return;

//     _isPickingImage = true;

//     try {
//       final XFile? image = await _imagePicker.pickImage(
//         source: ImageSource.gallery,
//       );
//       if (image != null) {
//         setState(() {
//           _selectedImage = File(image.path);
//         });
//       }
//     } catch (e) {
//       SnackBarHelper.showError(context, 'Failed to pick image: $e');
//     } finally {
//       _isPickingImage = false;
//     }
//   }

//   Future<void> _submitTransaction() async {
//     final depositName = _depositNameController.text.trim();
//     final transactionId = _transactionIdController.text.trim();
//     final amount = _amountController.text.trim();

//     if (depositName.isEmpty) {
//       SnackBarHelper.showError(context, 'Deposit Name is required');
//       return;
//     }

//     if (transactionId.isEmpty) {
//       SnackBarHelper.showError(context, 'Transaction ID is required');
//       return;
//     }

//     if (amount.isEmpty) {
//       SnackBarHelper.showError(context, 'Amount is required');
//       return;
//     }

//     if (_selectedImage == null) {
//       SnackBarHelper.showError(context, 'Please select a screenshot');
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//       _errorMessage = null;
//     });

//     try {
//       final token = await ApiClient.getToken();

//       if (token == null || token.isEmpty) {
//         setState(() {
//           _isLoading = false;
//         });
//         SnackBarHelper.showWarning(
//           context,
//           'Please log in again. Missing token.',
//         );
//         return;
//       }

//       final result = await TransactionService.createTransaction(
//         accountName: depositName,
//         transactionid: transactionId,
//         amount: amount,
//         status: 'pending',
//         screenshot: _selectedImage!.path,
//         token: token,
//       );

//       if (!mounted) return;

//       if (result['success']) {
//         SnackBarHelper.showSuccess(
//           context,
//           'Transaction submitted successfully!',
//         );
//         setState(() {
//           _isLoading = false;
//         });
//         Future.delayed(const Duration(milliseconds: 1000), () {
//           if (mounted) {
//             _clearForm();
//             setState(() {
//               _selectedGateway = null;
//               _isGatewaySelectionMode = true;
//               _isFormMode = true;
//             });
//             _refreshScreen();
//           }
//         });
//       } else {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = result['message'];
//         });
//         SnackBarHelper.showError(context, result['message']);
//       }
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'An error occurred. Please try again.';
//       });
//       SnackBarHelper.showError(context, 'Error: $e');
//     }
//   }

//   void _onContinuePressed() {
//     setState(() {
//       _showMessage = true;
//     });
//   }

//   void _clearForm() {
//     _amountController.clear();
//     _transactionIdController.clear();
//     _depositNameController.clear();
//     _selectedImage = null;
//   }

//   @override
//   void dispose() {
//     _screenScrollController.dispose();
//     _amountController.dispose();
//     _transactionIdController.dispose();
//     _depositNameController.dispose();
//     super.dispose();
//   }

//   Future<void> _openTransactionHistoryFromAppBar() async {
//     if (_transactions.isEmpty && !_isHistoryLoading) {
//       await _fetchTransactionHistory();
//     }

//     if (!mounted || !_screenScrollController.hasClients) return;

//     await _screenScrollController.animateTo(
//       _screenScrollController.position.maxScrollExtent,
//       duration: const Duration(milliseconds: 420),
//       curve: Curves.easeOutCubic,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       appBar: AppBar(
//         backgroundColor: const Color.fromARGB(255, 40, 98, 186),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           'Transaction Details',
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.history, color: Colors.white),
//             tooltip: 'History',
//             onPressed: _openTransactionHistoryFromAppBar,
//           ),
//         ],
//         centerTitle: true,
//       ),

//       body: SafeArea(
//         child: RefreshIndicator(
//           onRefresh: _refreshScreen,
//           color: AppColors.primary,
//           child: SingleChildScrollView(
//             controller: _screenScrollController,
//             physics: const AlwaysScrollableScrollPhysics(),
//             child: Padding(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 15.0,
//                 vertical: 20,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _isGatewaySelectionMode && _selectedGateway == null
//                       ? _buildGatewaySelection()
//                       : _selectedGateway != null
//                       ? _buildGatewayDetails()
//                       : _isFormMode
//                       ? _buildFormMode()
//                       : _buildDetailsMode(),
//                   const SizedBox(height: 24),
//                   _buildHistorySection(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildGatewaySelection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Select Payment Gateway',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           'Choose a payment gateway to deposit funds',
//           style: TextStyle(color: AppColors.mutedText, fontSize: 14),
//         ),
//         const SizedBox(height: 24),
//         if (_isLoading)
//           const Center(
//             child: CircularProgressIndicator(color: AppColors.primary),
//           )
//         else if (_errorMessage != null)
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                   Color(0xFF89C8FB),
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                 ],
//               ),
//               border: Border.all(color: AppColors.primary, width: 1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Text(
//               _errorMessage!,
//               style: const TextStyle(color: AppColors.primary, fontSize: 14),
//             ),
//           )
//         else if (_gateways.isEmpty)
//           Center(
//             child: Text(
//               'No gateways available',
//               style: TextStyle(color: AppColors.mutedText, fontSize: 14),
//             ),
//           )
//         else
//           ListView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemCount: _gateways.length,
//             itemBuilder: (context, index) {
//               final gateway = _gateways[index];
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _selectedGateway = gateway;
//                     _isGatewaySelectionMode = false;
//                   });
//                 },
//                 child: Container(
//                   margin: const EdgeInsets.only(bottom: 16),
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                       colors: [
//                         Color(0xFF2862BA),
//                         Color(0xFF2862BA),
//                         Color(0xFF89C8FB),
//                         Color(0xFF2862BA),
//                         Color(0xFF2862BA),
//                       ],
//                     ),
//                     border: Border.all(color: AppColors.border, width: 1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Row(
//                     children: [
//                       if (gateway['image'] != null)
//                         Container(
//                           width: 60,
//                           height: 60,
//                           decoration: BoxDecoration(
//                             color: AppColors.textPrimary,
//                             shape: BoxShape.circle,
//                           ),
//                           child: ClipOval(
//                             child: Image.network(
//                               gateway['image'],
//                               fit: BoxFit.cover,
//                               errorBuilder: (_, __, ___) => Container(
//                                 alignment: Alignment.center,
//                                 child: const Icon(
//                                   Icons.account_balance,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               gateway['walletName'] ?? 'Unknown Gateway',
//                               style: const TextStyle(
//                                 color: AppColors.textPrimary,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 4),

//                             // Text(
//                             //   gateway['walletAddress'] ?? 'N/A',
//                             //   maxLines: 1,
//                             //   overflow: TextOverflow.ellipsis,
//                             //   style: TextStyle(color: mutedText, fontSize: 12),
//                             // ),
//                           ],
//                         ),
//                       ),
//                       const Icon(Icons.chevron_right, color: Colors.white),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//       ],
//     );
//   }

//   Widget _buildGatewayDetails() {
//     if (_selectedGateway == null) return const SizedBox();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 setState(() {
//                   _selectedGateway = null;
//                   _isGatewaySelectionMode = true;
//                 });
//               },
//               child: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 _selectedGateway?['walletName'] ?? 'Wallet Details',
//                 style: const TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 24),
//         Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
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
//             border: Border.all(color: AppColors.border, width: 1),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               if (_selectedGateway?['image'] != null)
//                 Center(
//                   child: Container(
//                     width: 60,
//                     height: 60,
//                     decoration: BoxDecoration(
//                       color: AppColors.textPrimary,
//                       shape: BoxShape.circle,
//                     ),
//                     child: ClipOval(
//                       child: Image.network(
//                         _selectedGateway!['image'],
//                         fit: BoxFit.contain,
//                         errorBuilder: (_, __, ___) => Container(
//                           alignment: Alignment.center,
//                           child: const Icon(
//                             Icons.account_balance,
//                             color: AppColors.primary,
//                             size: 50,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'NETWORK',
//                           style: TextStyle(
//                             color: AppColors.mutedText,
//                             fontSize: 12,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           _selectedGateway?['walletName']?.toString() ?? 'N/A',
//                           style: const TextStyle(
//                             color: AppColors.textPrimary,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Wallet Address',
//                           style: TextStyle(
//                             color: AppColors.mutedText,
//                             fontSize: 12,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         GestureDetector(
//                           onTap: () {
//                             final address =
//                                 _selectedGateway?['walletAddress']
//                                     ?.toString() ??
//                                 'N/A';
//                             if (address != 'N/A') {
//                               Clipboard.setData(ClipboardData(text: address));
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 SnackBar(
//                                   content: const Text(
//                                     'Wallet address copied!',
//                                     style: TextStyle(
//                                       color: AppColors.textPrimary,
//                                     ),
//                                   ),
//                                   duration: const Duration(seconds: 2),
//                                   backgroundColor: AppColors.info,
//                                 ),
//                               );
//                             }
//                           },
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 child: Text(
//                                   _selectedGateway?['walletAddress']
//                                           ?.toString() ??
//                                       'N/A',
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: const TextStyle(
//                                     color: AppColors.textPrimary,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 4),
//                               const Icon(
//                                 Icons.copy,
//                                 color: AppColors.primary,
//                                 size: 16,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Created At',
//                           style: TextStyle(
//                             color: AppColors.mutedText,
//                             fontSize: 12,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           _selectedGateway?['createdAt'] != null
//                               ? _formatDate(_selectedGateway?['createdAt'])
//                               : 'N/A',
//                           style: const TextStyle(
//                             color: AppColors.textPrimary,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Gateway ID',
//                           style: TextStyle(
//                             color: AppColors.mutedText,
//                             fontSize: 12,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           _selectedGateway?['id']?.toString() ?? 'USDT ',
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: const TextStyle(
//                             color: AppColors.textPrimary,
//                             fontSize: 11,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Status',
//                     style: TextStyle(color: AppColors.mutedText, fontSize: 12),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     'Active',
//                     style: const TextStyle(
//                       color: AppColors.success,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 24),
//         const Text(
//           'Instructions',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 12),
//         Container(
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: AppColors.primary.withOpacity(0.1),
//             border: Border.all(color: AppColors.primary, width: 1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: const Text(
//             '1. Send USDT to the wallet address above\n2. Upload the transaction receipt/screenshot below\n3. Your deposit will be verified within 24 hours',
//             style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
//           ),
//         ),
//         const SizedBox(height: 24),
//         const Text(
//           'Upload Receipt',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 12),
//         GestureDetector(
//           onTap: _pickImage,
//           child: Container(
//             height: 120,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                   Color(0xFF89C8FB),
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                 ],
//               ),
//               border: Border.all(color: AppColors.border, width: 1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: _selectedImage != null
//                 ? Image.file(_selectedImage!, fit: BoxFit.cover)
//                 : Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Icon(Icons.image, color: Colors.white, size: 40),
//                       const SizedBox(height: 8),
//                       Text(
//                         'Tap to select receipt image',
//                         style: TextStyle(
//                           color: AppColors.mutedText,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//           ),
//         ),
//         const SizedBox(height: 20),
//         _label('Your Name'),
//         _inputField(
//           controller: _depositNameController,
//           hint: 'Enter your name',
//           keyboardType: TextInputType.name,
//         ),
//         _label('Transaction ID'),
//         _inputField(
//           controller: _transactionIdController,
//           hint: 'Enter transaction ID ',
//           keyboardType: TextInputType.text,
//         ),
//         _label('Amount '),
//         _inputField(
//           controller: _amountController,
//           hint: 'Enter amount deposited',
//           keyboardType: TextInputType.number,
//         ),
//         const SizedBox(height: 24),
//         Container(
//           width: double.infinity,
//           height: 56,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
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
//           ),
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               //backgroundColor: Color(0xFF89C8FB),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               elevation: 8,
//               shadowColor: AppColors.primary.withOpacity(0.4),
//             ),
//             onPressed: _isLoading ? null : _submitTransaction,
//             child: _isLoading
//                 ? const CircularProgressIndicator(color: AppColors.textPrimary)
//                 : const Text(
//                     'Submit Receipt',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.textPrimary,
//                     ),
//                   ),
//           ),
//         ),
//         const SizedBox(height: 16),
//         SizedBox(
//           width: double.infinity,
//           height: 56,
//           child: OutlinedButton(
//             style: OutlinedButton.styleFrom(
//               side: const BorderSide(color: Color(0xFF89C8FB), width: 1.5),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//             ),
//             onPressed: () {
//               setState(() {
//                 _selectedGateway = null;
//                 _isGatewaySelectionMode = true;
//                 _selectedImage = null;
//                 _depositNameController.clear();
//                 _transactionIdController.clear();
//                 _amountController.clear();
//               });
//             },
//             child: const Text(
//               'Choose Different NETWORK ',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF89C8FB),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _label(String text) => Padding(
//     padding: const EdgeInsets.only(bottom: 6, left: 4),
//     child: Align(
//       alignment: Alignment.centerLeft,
//       child: Text(
//         text,
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 14,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     ),
//   );

//   Widget _inputField({
//     required TextEditingController controller,
//     required String hint,
//     TextInputType? keyboardType,
//   }) => Container(
//     margin: const EdgeInsets.only(bottom: 18),
//     child: TextField(
//       controller: controller,
//       keyboardType: keyboardType,
//       style: const TextStyle(color: AppColors.textPrimary),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: TextStyle(color: AppColors.mutedText.withOpacity(0.5)),
//         filled: true,
//         //fillColor: AppColors.inputBackground,
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 16,
//           vertical: 18,
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: const BorderSide(color: AppColors.border),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: const BorderSide(color: AppColors.primary),
//         ),
//       ),
//     ),
//   );

//   Widget _buildFormMode() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Create Transaction',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 20),
//         _label('Deposit Name'),
//         _inputField(
//           controller: _depositNameController,
//           hint: 'Enter Deposit Name',
//           keyboardType: TextInputType.name,
//         ),
//         _label('Transaction ID'),
//         _inputField(
//           controller: _transactionIdController,
//           hint: 'Enter Transaction ID',
//           keyboardType: TextInputType.number,
//         ),
//         _label('Amount '),
//         _inputField(
//           controller: _amountController,
//           hint: 'Enter amount',
//           keyboardType: TextInputType.number,
//         ),
//         const SizedBox(height: 20),
//         _label('Upload Screenshot'),
//         GestureDetector(
//           onTap: _pickImage,
//           child: Container(
//             height: 120,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                   Color(0xFF89C8FB),
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                 ],
//               ),
//               border: Border.all(color: AppColors.border, width: 1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: _selectedImage != null
//                 ? Image.file(_selectedImage!, fit: BoxFit.cover)
//                 : Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Icon(
//                         Icons.image,
//                         color: AppColors.primary,
//                         size: 40,
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         'Tap to select image',
//                         style: TextStyle(
//                           color: AppColors.mutedText,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//           ),
//         ),
//         const SizedBox(height: 30),
//         SizedBox(
//           width: double.infinity,
//           height: 56,
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.primary,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               elevation: 8,
//               shadowColor: AppColors.primary.withOpacity(0.4),
//             ),
//             onPressed: _isLoading ? null : _submitTransaction,
//             child: _isLoading
//                 ? const CircularProgressIndicator(color: AppColors.textPrimary)
//                 : const Text(
//                     'Submit Transaction',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.textPrimary,
//                     ),
//                   ),
//           ),
//         ),
//         if (_errorMessage != null) ...[
//           const SizedBox(height: 20),
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withOpacity(0.1),
//               border: Border.all(color: AppColors.primary, width: 1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Text(
//               _errorMessage!,
//               style: const TextStyle(color: AppColors.primary, fontSize: 14),
//             ),
//           ),
//         ],
//       ],
//     );
//   }

//   Widget _buildDetailsMode() {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           decoration: BoxDecoration(
//             color: AppColors.primary.withOpacity(0.15),
//             border: Border.all(color: AppColors.primary, width: 1.5),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 12,
//                 height: 12,
//                 decoration: const BoxDecoration(
//                   color: AppColors.primary,
//                   shape: BoxShape.circle,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Text(
//                 _status,
//                 style: const TextStyle(
//                   color: AppColors.primary,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 30),
//         Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: AppColors.inputBackground,
//             border: Border.all(color: AppColors.border, width: 1),
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildDetailRow('Transaction ID', _transactionId ?? 'N/A'),
//               const SizedBox(height: 16),
//               _buildDetailRow('User ID', _userId ?? 'N/A'),
//               const SizedBox(height: 16),
//               _buildDetailRow('Amount', 'USDT ${_amount ?? '0'}', isBold: true),
//               const SizedBox(height: 16),
//               _buildDetailRow('Screenshot', _screenshotUrl ?? 'N/A'),
//             ],
//           ),
//         ),
//         const SizedBox(height: 30),
//         SizedBox(
//           width: double.infinity,
//           height: 56,
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.primary,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               elevation: 8,
//               shadowColor: AppColors.primary.withOpacity(0.4),
//             ),
//             onPressed: _onContinuePressed,
//             child: const Text(
//               'Continue',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 20),
//         if (_showMessage)
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: AppColors.success.withOpacity(0.1),
//               border: Border.all(color: AppColors.success, width: 1.5),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   width: 24,
//                   height: 24,
//                   decoration: const BoxDecoration(
//                     color: AppColors.success,
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.check,
//                     color: AppColors.textPrimary,
//                     size: 16,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Transaction Submitted',
//                         style: TextStyle(
//                           color: AppColors.success,
//                           fontSize: 14,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 6),
//                       Text(
//                         'Admin will verify your transaction. Please wait for approval.',
//                         style: TextStyle(
//                           color: AppColors.mutedText,
//                           fontSize: 13,
//                           height: 1.5,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         const SizedBox(height: 20),
//       ],
//     );
//   }

//   Widget _buildDetailRow(String label, String value, {bool isBold = false}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(
//             color: AppColors.mutedText,
//             fontSize: 12,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         const SizedBox(height: 6),
//         Text(
//           value,
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: isBold ? 18 : 16,
//             fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildHistorySection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Transaction History',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 12),
//         if (_isHistoryLoading)
//           const Center(
//             child: CircularProgressIndicator(color: AppColors.primary),
//           )
//         else if (_historyError != null)
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                   Color(0xFF89C8FB),
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                 ],
//               ),
//               border: Border.all(color: AppColors.primary, width: 1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Text(
//               _historyError!,
//               style: const TextStyle(color: AppColors.primary, fontSize: 14),
//             ),
//           )
//         else if (_transactions.isEmpty)
//           Text(
//             'No transactions found',
//             style: TextStyle(color: AppColors.mutedText, fontSize: 14),
//           )
//         else
//           ListView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemCount: _transactions.length,
//             itemBuilder: (context, index) {
//               final tx = _transactions[index];
//               return _historyCard(tx);
//             },
//           ),
//       ],
//     );
//   }

//   Widget _historyCard(Map<String, dynamic> tx) {
//     final status = (tx['status'] ?? 'pending').toString();
//     final screenshotUrl = tx['screenshotUrl']?.toString() ?? '';

//     return Container(
//       margin: const EdgeInsets.only(bottom: 14),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFF2862BA),
//             Color(0xFF2862BA),
//             Color(0xFF89C8FB),
//             Color(0xFF2862BA),
//             Color(0xFF2862BA),
//           ],
//         ),
//         border: Border.all(color: AppColors.border, width: 1),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 56,
//             height: 56,
//             decoration: BoxDecoration(
//               color: AppColors.textPrimary,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: screenshotUrl.isNotEmpty
//                 ? ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: Image.network(
//                       screenshotUrl,
//                       fit: BoxFit.cover,
//                       errorBuilder: (_, __, ___) => const Icon(
//                         Icons.receipt_long,
//                         color: AppColors.primary,
//                       ),
//                     ),
//                   )
//                 : const Icon(Icons.receipt_long, color: AppColors.primary),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   tx['bankName']?.toString() ?? 'Bank',
//                   style: const TextStyle(
//                     color: AppColors.textPrimary,
//                     fontSize: 14,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'Account: ${tx['bankAccountNumber'] ?? 'N/A'}',
//                   style: TextStyle(color: AppColors.mutedText, fontSize: 12),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'ID: ${tx['transactionId'] ?? 'N/A'}',
//                   style: TextStyle(color: AppColors.mutedText, fontSize: 12),
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'USDT ${tx['amount'] ?? '0'}',
//                       style: const TextStyle(
//                         color: AppColors.textPrimary,
//                         fontSize: 14,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 10,
//                         vertical: 4,
//                       ),
//                       decoration: BoxDecoration(
//                         color: _statusColor(status).withOpacity(0.15),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(color: _statusColor(status)),
//                       ),
//                       child: Text(
//                         status.toUpperCase(),
//                         style: TextStyle(
//                           color: _statusColor(status),
//                           fontSize: 11,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   '${tx['date'] ?? ''} ${tx['time'] ?? ''}',
//                   style: TextStyle(color: AppColors.mutedText, fontSize: 11),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _statusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'approved':
//       case 'success':
//         return AppColors.success;
//       case 'rejected':
//       case 'failed':
//         return AppColors.primary;
//       default:
//         return AppColors.highlight;
//     }
//   }

//   String _formatDate(dynamic date) {
//     if (date == null) return 'N/A';
//     try {
//       final parsed = DateTime.parse(date.toString());
//       return '${parsed.day}/${parsed.month}/${parsed.year}';
//     } catch (_) {
//       return 'N/A';
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:apex_investment_project/services/transaction_service.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/utils/snackbar_helper.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:apex_investment_project/core/theme/appcolors.dart';

class TransactionDetailsScreen extends StatefulWidget {
  final String? transactionId;
  final String? amount;
  final String? screenshotUrl;
  final String? userId;

  const TransactionDetailsScreen({
    super.key,
    this.transactionId,
    this.amount,
    this.screenshotUrl,
    this.userId,
  });

  @override
  State<TransactionDetailsScreen> createState() =>
      _TransactionDetailsScreenState();
}

class _TransactionDetailsScreenState extends State<TransactionDetailsScreen> {
  bool _isLoading = false;
  bool _showMessage = false;
  bool _isFormMode = true;
  bool _isGatewaySelectionMode = true;
  String? _transactionId;
  String? _amount;
  String? _screenshotUrl;
  String? _userId;
  String? _errorMessage;
  bool _isHistoryLoading = false;
  String? _historyError;
  List<Map<String, dynamic>> _transactions = [];
  final String _status = 'Pending Verification';

  final _amountController = TextEditingController();
  final _transactionIdController = TextEditingController();
  final _depositNameController = TextEditingController();

  File? _selectedImage;
  bool _isPickingImage = false;
  final ImagePicker _picker = ImagePicker();
  final ScrollController _screenScrollController = ScrollController();
  List<Map<String, dynamic>> _gateways = [];
  Map<String, dynamic>? _selectedGateway;

  @override
  void initState() {
    super.initState();
    _fetchGateways();
    _fetchTransactionHistory();
    if (widget.transactionId != null &&
        widget.amount != null &&
        widget.screenshotUrl != null) {
      _transactionId = widget.transactionId;
      _amount = widget.amount;
      _screenshotUrl = widget.screenshotUrl;
      _userId = widget.userId;
      _isFormMode = false;
    }
  }

  Future<void> _refreshScreen() async {
    await Future.wait([_fetchGateways(), _fetchTransactionHistory()]);
  }

  Future<void> _fetchGateways() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final token = await ApiClient.getToken();
      final result = await TransactionService.getAllGateways(token: token);
      if (!mounted) return;
      if (result['success']) {
        setState(() {
          _gateways = List<Map<String, dynamic>>.from(
            result['data']['gateways'] ?? [],
          );
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = result['message'];
        });
        SnackBarHelper.showError(context, result['message']);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Failed to load gateways';
      });
      SnackBarHelper.showError(context, 'Error: $e');
    }
  }

  Future<void> _fetchTransactionHistory() async {
    setState(() {
      _isHistoryLoading = true;
      _historyError = null;
    });
    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() {
          _isHistoryLoading = false;
          _historyError = 'Authentication required';
        });
        return;
      }
      final result = await TransactionService.getMyTransactions(token: token);
      if (!mounted) return;
      if (result['success']) {
        final data = result['data'] ?? {};
        setState(() {
          _transactions = List<Map<String, dynamic>>.from(
            data['transactions'] ?? [],
          );
          _isHistoryLoading = false;
        });
      } else {
        setState(() {
          _isHistoryLoading = false;
          _historyError = result['message'] ?? 'Failed to load transactions';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isHistoryLoading = false;
        _historyError = 'Failed to load transactions';
      });
    }
  }

  Future<void> _pickImage() async {
    if (_isPickingImage) return;
    _isPickingImage = true;
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) setState(() => _selectedImage = File(image.path));
    } catch (e) {
      SnackBarHelper.showError(context, 'Failed to pick image: $e');
    } finally {
      _isPickingImage = false;
    }
  }

  Future<void> _submitTransaction() async {
    final depositName = _depositNameController.text.trim();
    final transactionId = _transactionIdController.text.trim();
    final amount = _amountController.text.trim();

    if (depositName.isEmpty) {
      SnackBarHelper.showError(context, 'Your name is required');
      return;
    }
    if (transactionId.isEmpty) {
      SnackBarHelper.showError(context, 'Transaction ID is required');
      return;
    }
    if (amount.isEmpty) {
      SnackBarHelper.showError(context, 'Amount is required');
      return;
    }
    if (_selectedImage == null) {
      SnackBarHelper.showError(context, 'Please select a screenshot');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        setState(() => _isLoading = false);
        SnackBarHelper.showWarning(
          context,
          'Please log in again. Missing token.',
        );
        return;
      }

      final result = await TransactionService.createTransaction(
        accountName: depositName,
        transactionid: transactionId,
        amount: amount,
        status: 'pending',
        screenshot: _selectedImage!.path,
        token: token,
      );

      if (!mounted) return;

      if (result['success']) {
        SnackBarHelper.showSuccess(
          context,
          'Transaction submitted successfully!',
        );
        setState(() => _isLoading = false);
        Future.delayed(const Duration(milliseconds: 1000), () {
          if (mounted) {
            _clearForm();
            setState(() {
              _selectedGateway = null;
              _isGatewaySelectionMode = true;
              _isFormMode = true;
            });
            _refreshScreen();
          }
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = result['message'];
        });
        SnackBarHelper.showError(context, result['message']);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred. Please try again.';
      });
      SnackBarHelper.showError(context, 'Error: $e');
    }
  }

  void _clearForm() {
    _amountController.clear();
    _transactionIdController.clear();
    _depositNameController.clear();
    _selectedImage = null;
  }

  @override
  void dispose() {
    _screenScrollController.dispose();
    _amountController.dispose();
    _transactionIdController.dispose();
    _depositNameController.dispose();
    super.dispose();
  }

  Future<void> _openTransactionHistoryFromAppBar() async {
    if (_transactions.isEmpty && !_isHistoryLoading)
      await _fetchTransactionHistory();
    if (!mounted || !_screenScrollController.hasClients) return;
    await _screenScrollController.animateTo(
      _screenScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Deposit',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: AppColors.primaryYellow),
            tooltip: 'History',
            onPressed: _openTransactionHistoryFromAppBar,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.textSecondary.withOpacity(0.1),
          ),
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refreshScreen,
          color: AppColors.primaryYellow,
          child: SingleChildScrollView(
            controller: _screenScrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _isGatewaySelectionMode && _selectedGateway == null
                    ? _buildGatewaySelection()
                    : _selectedGateway != null
                    ? _buildGatewayDetails()
                    : _isFormMode
                    ? _buildFormMode()
                    : _buildDetailsMode(),
                const SizedBox(height: 28),
                _buildHistorySection(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Shared helpers ────────────────────────────────────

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
        letterSpacing: 1.2,
        color: AppColors.textSecondary.withOpacity(0.8),
      ),
    ),
  );

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    IconData? icon,
  }) => Container(
    margin: const EdgeInsets.only(bottom: 16),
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
        if (icon != null)
          Container(
            width: 52,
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
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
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
  );

  Widget _primaryButton({
    required String label,
    required VoidCallback? onPressed,
    bool isLoading = false,
  }) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: double.infinity,
        height: 56,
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
                  width: 22,
                  height: 22,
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

  Widget _outlineButton({
    required String label,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primaryYellow.withOpacity(0.6),
            width: 1.5,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryYellow.withOpacity(0.9),
            ),
          ),
        ),
      ),
    );
  }

  // ── Gateway Selection ─────────────────────────────────
  Widget _buildGatewaySelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel('Select Payment Gateway'),
        const SizedBox(height: 6),
        Text(
          'Choose a gateway to deposit funds',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 24),
        if (_isLoading)
          const Center(
            child: CircularProgressIndicator(color: AppColors.primaryYellow),
          )
        else if (_errorMessage != null)
          _infoBox(_errorMessage!, isError: true)
        else if (_gateways.isEmpty)
          Text(
            'No gateways available',
            style: TextStyle(color: AppColors.textSecondary.withOpacity(0.6)),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _gateways.length,
            itemBuilder: (context, index) {
              final gateway = _gateways[index];
              return GestureDetector(
                onTap: () => setState(() {
                  _selectedGateway = gateway;
                  _isGatewaySelectionMode = false;
                }),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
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
                        height: 52,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.backgroundDark,
                        ),
                        child: gateway['image'] != null
                            ? ClipOval(
                                child: Image.network(
                                  gateway['image'],
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.account_balance,
                                    color: AppColors.primaryYellow,
                                  ),
                                ),
                              )
                            : const Icon(
                                Icons.account_balance,
                                color: AppColors.primaryYellow,
                              ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          gateway['walletName'] ?? 'Unknown Gateway',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: AppColors.primaryYellow,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  // ── Gateway Details ───────────────────────────────────
  Widget _buildGatewayDetails() {
    if (_selectedGateway == null) return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Back + title
        GestureDetector(
          onTap: () => setState(() {
            _selectedGateway = null;
            _isGatewaySelectionMode = true;
          }),
          child: Row(
            children: [
              const Icon(Icons.arrow_back, color: AppColors.primaryYellow),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _selectedGateway?['walletName'] ?? 'Wallet Details',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Gateway info card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.textSecondary.withOpacity(0.15),
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_selectedGateway?['image'] != null)
                Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.backgroundDark,
                    ),
                    child: ClipOval(
                      child: Image.network(
                        _selectedGateway!['image'],
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.account_balance,
                          color: AppColors.primaryYellow,
                          size: 32,
                        ),
                      ),
                    ),
                  ),
                ),
              _detailRow(
                'Network',
                _selectedGateway?['walletName']?.toString() ?? 'N/A',
              ),
              const SizedBox(height: 12),
              // Wallet address with copy
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Wallet Address',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary.withOpacity(0.7),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () {
                      final address =
                          _selectedGateway?['walletAddress']?.toString() ?? '';
                      if (address.isNotEmpty) {
                        Clipboard.setData(ClipboardData(text: address));
                        SnackBarHelper.showSuccess(
                          context,
                          'Wallet address copied!',
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.backgroundDark,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.primaryYellow.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _selectedGateway?['walletAddress']?.toString() ??
                                  'N/A',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.copy_outlined,
                            color: AppColors.primaryYellow,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _detailRow('Status', 'Active', valueColor: AppColors.success),
              const SizedBox(height: 12),
              _detailRow(
                'Gateway ID',
                _selectedGateway?['id']?.toString() ?? 'USDT',
              ),
              if (_selectedGateway?['createdAt'] != null) ...[
                const SizedBox(height: 12),
                _detailRow(
                  'Created',
                  _formatDate(_selectedGateway?['createdAt']),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Instructions
        _infoBox(
          '1. Send USDT to the wallet address above\n2. Upload the transaction receipt/screenshot below\n3. Your deposit will be verified within 24 hours',
        ),
        const SizedBox(height: 20),

        // Receipt upload
        _sectionLabel('Upload Receipt'),
        const SizedBox(height: 12),
        _imagePickerWidget(),
        const SizedBox(height: 20),

        _fieldLabel('YOUR NAME'),
        _inputField(
          controller: _depositNameController,
          hint: 'Enter your name',
          keyboardType: TextInputType.name,
          icon: Icons.person_outline,
        ),
        _fieldLabel('TRANSACTION ID'),
        _inputField(
          controller: _transactionIdController,
          hint: 'Enter transaction ID',
          icon: Icons.tag,
        ),
        _fieldLabel('AMOUNT'),
        _inputField(
          controller: _amountController,
          hint: 'Enter amount deposited',
          keyboardType: TextInputType.number,
          icon: Icons.attach_money,
        ),

        const SizedBox(height: 8),
        _primaryButton(
          label: 'Submit Receipt',
          onPressed: _submitTransaction,
          isLoading: _isLoading,
        ),
        const SizedBox(height: 12),
        _outlineButton(
          label: 'Choose Different Network',
          onPressed: () {
            setState(() {
              _selectedGateway = null;
              _isGatewaySelectionMode = true;
              _selectedImage = null;
              _depositNameController.clear();
              _transactionIdController.clear();
              _amountController.clear();
            });
          },
        ),
      ],
    );
  }

  Widget _detailRow(String label, String value, {Color? valueColor}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary.withOpacity(0.7),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _infoBox(String text, {bool isError = false}) {
    final color = isError ? AppColors.error : AppColors.primaryYellow;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        border: Border.all(color: color.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.textSecondary.withOpacity(0.9),
          fontSize: 13,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _imagePickerWidget() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 120,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _selectedImage != null
                ? AppColors.primaryYellow.withOpacity(0.6)
                : AppColors.textSecondary.withOpacity(0.15),
            width: 1.5,
          ),
        ),
        child: _selectedImage != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.file(_selectedImage!, fit: BoxFit.cover),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.add_photo_alternate_outlined,
                    color: AppColors.primaryYellow,
                    size: 36,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap to select receipt image',
                    style: TextStyle(
                      color: AppColors.textSecondary.withOpacity(0.6),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  // ── Form mode (fallback) ──────────────────────────────
  Widget _buildFormMode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel('Create Transaction'),
        const SizedBox(height: 20),
        _fieldLabel('DEPOSIT NAME'),
        _inputField(
          controller: _depositNameController,
          hint: 'Enter deposit name',
          keyboardType: TextInputType.name,
          icon: Icons.person_outline,
        ),
        _fieldLabel('TRANSACTION ID'),
        _inputField(
          controller: _transactionIdController,
          hint: 'Enter transaction ID',
          icon: Icons.tag,
        ),
        _fieldLabel('AMOUNT'),
        _inputField(
          controller: _amountController,
          hint: 'Enter amount',
          keyboardType: TextInputType.number,
          icon: Icons.attach_money,
        ),
        const SizedBox(height: 4),
        _fieldLabel('UPLOAD SCREENSHOT'),
        _imagePickerWidget(),
        _primaryButton(
          label: 'Submit Transaction',
          onPressed: _submitTransaction,
          isLoading: _isLoading,
        ),
        if (_errorMessage != null) ...[
          const SizedBox(height: 16),
          _infoBox(_errorMessage!, isError: true),
        ],
      ],
    );
  }

  // ── Details mode ──────────────────────────────────────
  Widget _buildDetailsMode() {
    return Column(
      children: [
        // Status badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.primaryYellow.withOpacity(0.1),
            border: Border.all(color: AppColors.primaryYellow.withOpacity(0.5)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: AppColors.primaryYellow,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                _status,
                style: const TextStyle(
                  color: AppColors.primaryYellow,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface2,
            border: Border.all(
              color: AppColors.textSecondary.withOpacity(0.15),
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _detailRow('Transaction ID', _transactionId ?? 'N/A'),
              const SizedBox(height: 14),
              _detailRow('User ID', _userId ?? 'N/A'),
              const SizedBox(height: 14),
              _detailRow('Amount', 'USDT ${_amount ?? '0'}'),
              const SizedBox(height: 14),
              _detailRow('Screenshot', _screenshotUrl ?? 'N/A'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _primaryButton(
          label: 'Continue',
          onPressed: () => setState(() => _showMessage = true),
        ),
        if (_showMessage) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.1),
              border: Border.all(color: AppColors.success.withOpacity(0.5)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 14),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Transaction Submitted',
                        style: TextStyle(
                          color: AppColors.success,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Admin will verify your transaction. Please wait for approval.',
                        style: TextStyle(
                          color: AppColors.textSecondary.withOpacity(0.8),
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ── Transaction History section ───────────────────────
  Widget _buildHistorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 22,
              decoration: BoxDecoration(
                color: AppColors.primaryYellow,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Transaction History',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (_isHistoryLoading)
          const Center(
            child: CircularProgressIndicator(color: AppColors.primaryYellow),
          )
        else if (_historyError != null)
          _infoBox(_historyError!, isError: true)
        else if (_transactions.isEmpty)
          Text(
            'No transactions found',
            style: TextStyle(color: AppColors.textSecondary.withOpacity(0.6)),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _transactions.length,
            itemBuilder: (_, index) => _historyCard(_transactions[index]),
          ),
      ],
    );
  }

  Widget _historyCard(Map<String, dynamic> tx) {
    final status = (tx['status'] ?? 'pending').toString();
    final screenshotUrl = tx['screenshotUrl']?.toString() ?? '';
    final itemColor = _statusColor(status);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        border: Border.all(color: itemColor.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.backgroundDark,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.textSecondary.withOpacity(0.12),
              ),
            ),
            child: screenshotUrl.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: Image.network(
                      screenshotUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.receipt_long,
                        color: AppColors.primaryYellow,
                      ),
                    ),
                  )
                : const Icon(
                    Icons.receipt_long,
                    color: AppColors.primaryYellow,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx['bankName']?.toString() ?? 'Bank',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Account: ${tx['bankAccountNumber'] ?? 'N/A'}',
                  style: TextStyle(
                    color: AppColors.textSecondary.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
                Text(
                  'ID: ${tx['transactionId'] ?? 'N/A'}',
                  style: TextStyle(
                    color: AppColors.textSecondary.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'USDT ${tx['amount'] ?? '0'}',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: itemColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        status.toUpperCase(),
                        style: TextStyle(
                          color: itemColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${tx['date'] ?? ''} ${tx['time'] ?? ''}',
                  style: TextStyle(
                    color: AppColors.textSecondary.withOpacity(0.5),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
      case 'success':
        return AppColors.success;
      case 'rejected':
      case 'failed':
        return AppColors.error;
      default:
        return AppColors.primaryYellow;
    }
  }

  String _formatDate(dynamic date) {
    if (date == null) return 'N/A';
    try {
      final parsed = DateTime.parse(date.toString());
      return '${parsed.day}/${parsed.month}/${parsed.year}';
    } catch (_) {
      return 'N/A';
    }
  }
}

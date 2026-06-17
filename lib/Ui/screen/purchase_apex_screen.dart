// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
// import 'package:apex_investment_project/viewmodels/purchase_apex_view_model.dart';

// class PurchaseApexScreen extends StatefulWidget {
//   const PurchaseApexScreen({super.key});

//   @override
//   State<PurchaseApexScreen> createState() => _PurchaseApexScreenState();
// }

// class _PurchaseApexScreenState extends State<PurchaseApexScreen> {
//   final TextEditingController _amountController = TextEditingController();
//   final RegExp _decimalInputPattern = RegExp(r'^\d*\.?\d{0,8}$');
//   late final PurchaseApexViewModel _viewModel;
//   String _selectedPaymentSource = 'accountBalance';

//   @override
//   void initState() {
//     super.initState();
//     _viewModel = PurchaseApexViewModel();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _viewModel.fetchProfile();
//     });
//   }

//   @override
//   void dispose() {
//     _amountController.dispose();
//     _viewModel.dispose();
//     super.dispose();
//   }

//   num _parseAmount() {
//     return num.tryParse(_amountController.text.trim()) ?? 0;
//   }

//   String _formatAmount(num value) {
//     return value.toStringAsFixed(3);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider.value(
//       value: _viewModel,
//       child: Builder(
//         builder: (context) {
//           final viewModel = context.watch<PurchaseApexViewModel>();

//           if (viewModel.isProfileLoading) {
//             return Scaffold(
//               backgroundColor: AppColors.backgroundDark,
//               appBar: const Coustomappbar(title: 'Purchase Apex'),
//               body: const Center(
//                 child: CircularProgressIndicator(color: AppColors.primary),
//               ),
//             );
//           }

//           final amount = _parseAmount();
//           final selectedBalance = _selectedPaymentSource == 'p2pWallet'
//               ? viewModel.p2pWalletBalance
//               : viewModel.accountBalance;
//           final hasSufficientBalance = amount <= selectedBalance;
//           final isAmountValid = amount > 0;
//           final canPurchase =
//               isAmountValid && hasSufficientBalance && !viewModel.isLoading;

//           return SafeArea(
//             child: Scaffold(
//               backgroundColor: AppColors.backgroundDark,
//               appBar: const Coustomappbar(title: 'Purchase Apex'),
//               body: Column(
//                 children: [
//                   Expanded(
//                     child: SingleChildScrollView(
//                       padding: const EdgeInsets.all(16),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _balanceCard(viewModel),
//                           const SizedBox(height: 20),
//                           _paymentSourceSelector(viewModel),
//                           const SizedBox(height: 20),
//                           _amountField(),
//                           const SizedBox(height: 8),
//                           Text(
//                             '1 Apex Token = \$${_formatAmount(viewModel.apexCoinToDollarRate)}',
//                             style: const TextStyle(
//                               color: AppColors.mutedText,
//                               fontSize: 12,
//                               fontStyle: FontStyle.italic,
//                             ),
//                           ),
//                           const SizedBox(height: 12),
//                           if (!isAmountValid)
//                             _validationText('Enter a valid Apex Token amount.'),
//                           if (isAmountValid && !hasSufficientBalance)
//                             _validationText(
//                               'Insufficient ${_selectedPaymentSource == 'p2pWallet' ? 'P2P Wallet' : 'Account Balance'} for this purchase.',
//                             ),
//                           if (viewModel.errorMessage != null)
//                             _validationText(viewModel.errorMessage!),
//                         ],
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: SizedBox(
//                       width: double.infinity,
//                       height: 52,
//                       child: Container(
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                             colors: [
//                               Color(0xFF2862BA),
//                               Color(0xFF2862BA),
//                               Color(0xFF89C8FB),
//                               Color(0xFF2862BA),
//                               Color(0xFF2862BA),
//                             ],
//                           ),
//                           borderRadius: BorderRadius.circular(14),
//                         ),
//                         child: ElevatedButton(
//                           onPressed: canPurchase
//                               ? () async {
//                                   final result = await viewModel.purchaseApex(
//                                     amount,
//                                     paymentSource: _selectedPaymentSource,
//                                   );
//                                   if (!mounted) return;

//                                   final message =
//                                       result['message']?.toString() ??
//                                       'Purchase failed';

//                                   if (result['success'] == true) {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       SnackBar(
//                                         content: Text(
//                                           message,
//                                           style: const TextStyle(
//                                             color: Colors.white,
//                                           ),
//                                         ),
//                                         backgroundColor: AppColors.success,
//                                       ),
//                                     );
//                                     Navigator.of(
//                                       context,
//                                     ).pushNamedAndRemoveUntil(
//                                       '/bottomNavBar',
//                                       (route) => false,
//                                     );
//                                   } else {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       SnackBar(
//                                         content: Text(
//                                           viewModel.errorMessage ?? message,
//                                           style: const TextStyle(
//                                             color: Colors.white,
//                                           ),
//                                         ),
//                                         backgroundColor: AppColors.error,
//                                       ),
//                                     );
//                                   }
//                                 }
//                               : null,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.transparent,
//                             shadowColor: Colors.transparent,
//                             disabledBackgroundColor: Colors.transparent,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(14),
//                             ),
//                             elevation: 0,
//                           ),
//                           child: viewModel.isLoading
//                               ? const SizedBox(
//                                   width: 22,
//                                   height: 22,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2.5,
//                                     color: AppColors.textPrimary,
//                                   ),
//                                 )
//                               : const Text(
//                                   'Purchase Apex Token',
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     color: AppColors.textPrimary,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _balanceCard(PurchaseApexViewModel viewModel) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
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
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.border.withOpacity(0.4)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Account Balance',
//             style: TextStyle(color: AppColors.mutedText, fontSize: 12),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             '\$${_formatAmount(viewModel.accountBalance)}',
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             'P2P Wallet',
//             style: TextStyle(color: AppColors.mutedText, fontSize: 12),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             '\$${_formatAmount(viewModel.p2pWalletBalance)}',
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 10),
//           const Divider(height: 1, color: AppColors.border),
//           const SizedBox(height: 10),
//           const Text(
//             'Apex Tokens',
//             style: TextStyle(color: AppColors.mutedText, fontSize: 12),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             viewModel.apexCoins.toString(),
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: AppColors.textPrimary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _paymentSourceSelector(PurchaseApexViewModel viewModel) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Payment Source',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: AppColors.textSecondary,
//           ),
//         ),
//         const SizedBox(height: 10),
//         _paymentOption(
//           label: 'Account Balance',
//           value: 'accountBalance',
//           amount: viewModel.accountBalance,
//         ),
//         const SizedBox(height: 10),
//         _paymentOption(
//           label: 'P2P Wallet',
//           value: 'p2pWallet',
//           amount: viewModel.p2pWalletBalance,
//         ),
//       ],
//     );
//   }

//   Widget _paymentOption({
//     required String label,
//     required String value,
//     required num amount,
//   }) {
//     final isSelected = _selectedPaymentSource == value;

//     return InkWell(
//       borderRadius: BorderRadius.circular(14),
//       onTap: () {
//         setState(() {
//           _selectedPaymentSource = value;
//         });
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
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
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: isSelected
//                 ? AppColors.primary
//                 : Colors.white.withOpacity(0.18),
//             width: isSelected ? 1.8 : 1,
//           ),
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 20,
//               height: 20,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(
//                   color: isSelected
//                       ? AppColors.primary
//                       : AppColors.textSecondary,
//                   width: 2,
//                 ),
//               ),
//               child: isSelected
//                   ? const Center(
//                       child: SizedBox(
//                         width: 10,
//                         height: 10,
//                         child: DecoratedBox(
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: AppColors.primary,
//                           ),
//                         ),
//                       ),
//                     )
//                   : null,
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//             ),
//             Text(
//               '\$${_formatAmount(amount)}',
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _amountField() {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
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
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: TextField(
//         controller: _amountController,
//         keyboardType: const TextInputType.numberWithOptions(decimal: true),
//         inputFormatters: [
//           FilteringTextInputFormatter.allow(_decimalInputPattern),
//         ],
//         style: const TextStyle(color: AppColors.textPrimary),
//         decoration: InputDecoration(
//           labelText: 'Apex Token Amount',
//           labelStyle: const TextStyle(color: AppColors.textPrimary),
//           hintText: 'Enter apex token amount',
//           hintStyle: TextStyle(color: AppColors.textPrimary.withOpacity(0.7)),
//           filled: true,
//           fillColor: Colors.black.withOpacity(0.35),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: const BorderSide(color: AppColors.border),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: const BorderSide(color: AppColors.primary),
//           ),
//         ),
//         onChanged: (_) => setState(() {}),
//       ),
//     );
//   }

//   Widget _validationText(String message) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 6),
//       child: Text(
//         message,
//         style: TextStyle(
//           color: AppColors.primary.withOpacity(0.8),
//           fontSize: 12,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
import 'package:apex_investment_project/viewmodels/purchase_apex_view_model.dart';

class PurchaseApexScreen extends StatefulWidget {
  const PurchaseApexScreen({super.key});

  @override
  State<PurchaseApexScreen> createState() => _PurchaseApexScreenState();
}

class _PurchaseApexScreenState extends State<PurchaseApexScreen> {
  final TextEditingController _amountController = TextEditingController();
  final RegExp _decimalInputPattern = RegExp(r'^\d*\.?\d{0,8}$');
  late final PurchaseApexViewModel _viewModel;
  String _selectedPaymentSource = 'accountBalance';

  @override
  void initState() {
    super.initState();
    _viewModel = PurchaseApexViewModel();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel.fetchProfile();
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  num _parseAmount() {
    return num.tryParse(_amountController.text.trim()) ?? 0;
  }

  String _formatAmount(num value) {
    return value.toStringAsFixed(3);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _viewModel,
      child: Builder(
        builder: (context) {
          final viewModel = context.watch<PurchaseApexViewModel>();

          if (viewModel.isProfileLoading) {
            return Scaffold(
              backgroundColor: AppColors.backgroundDark,
              appBar: const Coustomappbar(title: 'Purchase Apex'),
              body: const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            );
          }

          final amount = _parseAmount();
          final selectedBalance = _selectedPaymentSource == 'p2pWallet'
              ? viewModel.p2pWalletBalance
              : viewModel.accountBalance;
          final hasSufficientBalance = amount <= selectedBalance;
          final isAmountValid = amount > 0;
          final canPurchase =
              isAmountValid && hasSufficientBalance && !viewModel.isLoading;

          return SafeArea(
            child: Scaffold(
              backgroundColor: AppColors.backgroundDark,
              appBar: const Coustomappbar(title: 'Purchase Apex'),
              body: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _balanceCard(viewModel),
                          const SizedBox(height: 20),
                          _paymentSourceSelector(viewModel),
                          const SizedBox(height: 20),
                          _amountField(),
                          const SizedBox(height: 8),
                          Text(
                            '1 Apex Token = \$${_formatAmount(viewModel.apexCoinToDollarRate)}',
                            style: const TextStyle(
                              color: AppColors.mutedText,
                              fontSize: 12,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (!isAmountValid)
                            _validationText('Enter a valid Apex Token amount.'),
                          if (isAmountValid && !hasSufficientBalance)
                            _validationText(
                              'Insufficient ${_selectedPaymentSource == 'p2pWallet' ? 'P2P Wallet' : 'Account Balance'} for this purchase.',
                            ),
                          if (viewModel.errorMessage != null)
                            _validationText(viewModel.errorMessage!),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: canPurchase
                            ? () async {
                                final result = await viewModel.purchaseApex(
                                  amount,
                                  paymentSource: _selectedPaymentSource,
                                );
                                if (!mounted) return;

                                final message =
                                    result['message']?.toString() ??
                                    'Purchase failed';

                                if (result['success'] == true) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        message,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      backgroundColor: AppColors.success,
                                    ),
                                  );
                                  Navigator.of(context).pushNamedAndRemoveUntil(
                                    '/bottomNavBar',
                                    (route) => false,
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        viewModel.errorMessage ?? message,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      backgroundColor: AppColors.error,
                                    ),
                                  );
                                }
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryYellow,
                          foregroundColor: AppColors.black,
                          shadowColor: AppColors.primaryYellow.withOpacity(0.3),
                          disabledBackgroundColor: AppColors.primaryYellow
                              .withOpacity(0.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: viewModel.isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: AppColors.black,
                                ),
                              )
                            : const Text(
                                'Purchase Apex Token',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _balanceCard(PurchaseApexViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Account Balance',
            style: TextStyle(color: AppColors.mutedText, fontSize: 12),
          ),
          const SizedBox(height: 6),
          Text(
            '\$${_formatAmount(viewModel.accountBalance)}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'P2P Wallet',
            style: TextStyle(color: AppColors.mutedText, fontSize: 12),
          ),
          const SizedBox(height: 6),
          Text(
            '\$${_formatAmount(viewModel.p2pWalletBalance)}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 10),
          const Text(
            'Apex Tokens',
            style: TextStyle(color: AppColors.mutedText, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            viewModel.apexCoins.toString(),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentSourceSelector(PurchaseApexViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Payment Source',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 10),
        _paymentOption(
          label: 'Account Balance',
          value: 'accountBalance',
          amount: viewModel.accountBalance,
        ),
        const SizedBox(height: 10),
        _paymentOption(
          label: 'P2P Wallet',
          value: 'p2pWallet',
          amount: viewModel.p2pWalletBalance,
        ),
      ],
    );
  }

  Widget _paymentOption({
    required String label,
    required String value,
    required num amount,
  }) {
    final isSelected = _selectedPaymentSource == value;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        setState(() {
          _selectedPaymentSource = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.surface1 : AppColors.surface2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primaryYellow : AppColors.borderSoft,
            width: isSelected ? 1.8 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.textSecondary,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Center(
                      child: SizedBox(
                        width: 10,
                        height: 10,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Text(
              '\$${_formatAmount(amount)}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _amountField() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        controller: _amountController,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(_decimalInputPattern),
        ],
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          labelText: 'Apex Token Amount',
          labelStyle: const TextStyle(color: AppColors.textSecondary),
          hintText: 'Enter apex token amount',
          hintStyle: TextStyle(color: AppColors.textSecondary.withOpacity(0.7)),
          filled: true,
          fillColor: AppColors.surface2,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.borderSoft),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.primaryYellow),
          ),
        ),
        onChanged: (_) => setState(() {}),
      ),
    );
  }

  Widget _validationText(String message) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        message,
        style: TextStyle(
          color: AppColors.primary.withOpacity(0.8),
          fontSize: 12,
        ),
      ),
    );
  }
}

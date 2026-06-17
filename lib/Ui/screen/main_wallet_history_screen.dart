import 'package:apex_investment_project/Ui/screen/wallet_history_screen.dart';
import 'package:flutter/material.dart';

class MainWalletHistoryScreen extends StatelessWidget {
  const MainWalletHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WalletHistoryScreen(
      initialType: WalletHistoryType.main,
      enableTypeSwitch: false,
    );
  }
}

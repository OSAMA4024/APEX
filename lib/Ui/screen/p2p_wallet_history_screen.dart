import 'package:apex_investment_project/Ui/screen/wallet_history_screen.dart';
import 'package:flutter/material.dart';

class P2PWalletHistoryScreen extends StatelessWidget {
  const P2PWalletHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WalletHistoryScreen(
      initialType: WalletHistoryType.p2p,
      enableTypeSwitch: false,
    );
  }
}

// // import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
// // import 'package:apex_investment_project/Ui/screen/University.dart';
// // import 'package:apex_investment_project/Ui/screen/auth/login_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/auth/otp_verification_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/auth/signup_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/auth/splash_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/mining_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/transaction/transaction_details_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/withdraw_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/p2p_transfer_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/purchase_apex_screen.dart';
// // import 'package:apex_investment_project/core/theme/apptheme.dart';
// // import 'package:apex_investment_project/viewmodels/auth_view_model.dart';
// // import 'package:apex_investment_project/viewmodels/home_view_model.dart';
// // import 'package:apex_investment_project/viewmodels/profile_view_model.dart';
// // import 'package:apex_investment_project/viewmodels/rank_view_model.dart';
// // import 'package:apex_investment_project/viewmodels/mining_view_model.dart';
// // import 'package:apex_investment_project/viewmodels/transaction_view_model.dart';
// // import 'package:apex_investment_project/viewmodels/transaction_status_view_model.dart';
// // import 'package:flutter/material.dart';
// // import 'package:google_mobile_ads/google_mobile_ads.dart';
// // import 'package:provider/provider.dart';

// // Future<void> main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   await MobileAds.instance.initialize();

// //   runApp(
// //     MultiProvider(
// //       providers: [
// //         ChangeNotifierProvider(create: (_) => AuthViewModel()),
// //         ChangeNotifierProvider(create: (_) => HomeViewModel()),
// //         ChangeNotifierProvider(create: (_) => ProfileViewModel()),
// //         ChangeNotifierProvider(create: (_) => RankViewModel()),
// //         ChangeNotifierProvider(create: (_) => MiningViewModel()),
// //         ChangeNotifierProvider(create: (_) => TransactionViewModel()),
// //         ChangeNotifierProvider(create: (_) => TransactionStatusViewModel()),
// //       ],
// //       child: const MyApp(),
// //     ),
// //   );
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       title: 'Apex',
// //       theme: ApexTheme.darkTheme,
// //       home: const SplashScreen(),
// //       routes: {
// //         '/login': (context) => const LoginScreen(),
// //         '/signup': (context) => const SignupScreen(),
// //         '/otp-verification': (context) => OtpVerificationScreen(
// //           email: ModalRoute.of(context)?.settings.arguments as String? ?? '',
// //         ),
// //         '/TransactionDetailsScreen': (context) =>
// //             const TransactionDetailsScreen(),
// //         '/withdraw': (context) => const WithdrawScreen(),
// //         '/p2p': (context) => const P2PTransferScreen(),
// //         '/purchaseApex': (context) => const PurchaseApexScreen(),
// //         '/mining': (context) => const MiningScreen(),
// //         '/bottomNavBar': (context) => const BottomNav(),
// //       },
// //     );
// //   }
// // }
import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
import 'package:apex_investment_project/Ui/screen/University.dart';
import 'package:apex_investment_project/Ui/screen/auth/login_screen.dart';
import 'package:apex_investment_project/Ui/screen/auth/otp_verification_screen.dart';
import 'package:apex_investment_project/Ui/screen/auth/signup_screen.dart';
import 'package:apex_investment_project/Ui/screen/auth/splash_screen.dart';
import 'package:apex_investment_project/Ui/screen/mining_screen.dart';
import 'package:apex_investment_project/Ui/screen/transaction/transaction_details_screen.dart';
import 'package:apex_investment_project/Ui/screen/withdraw_screen.dart';
import 'package:apex_investment_project/Ui/screen/p2p_transfer_screen.dart';
import 'package:apex_investment_project/Ui/screen/purchase_apex_screen.dart';
import 'package:apex_investment_project/core/theme/apptheme.dart';
import 'package:apex_investment_project/viewmodels/auth_view_model.dart';
import 'package:apex_investment_project/viewmodels/home_view_model.dart';
import 'package:apex_investment_project/viewmodels/profile_view_model.dart';
import 'package:apex_investment_project/viewmodels/rank_view_model.dart';
import 'package:apex_investment_project/viewmodels/mining_view_model.dart';
import 'package:apex_investment_project/viewmodels/transaction_view_model.dart';
import 'package:apex_investment_project/viewmodels/transaction_status_view_model.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Clear test device list so AdMob serves real production ads.
  // This must be called BEFORE initialize().
  MobileAds.instance.updateRequestConfiguration(
    RequestConfiguration(
      testDeviceIds: [], // empty = no test devices, all devices get real ads
    ),
  );

  await MobileAds.instance.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => ProfileViewModel()),
        ChangeNotifierProvider(create: (_) => RankViewModel()),
        ChangeNotifierProvider(create: (_) => MiningViewModel()),
        ChangeNotifierProvider(create: (_) => TransactionViewModel()),
        ChangeNotifierProvider(create: (_) => TransactionStatusViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apex',
      theme: ApexTheme.darkTheme,
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/otp-verification': (context) => OtpVerificationScreen(
          email: ModalRoute.of(context)?.settings.arguments as String? ?? '',
        ),
        '/TransactionDetailsScreen': (context) =>
            const TransactionDetailsScreen(),
            
        '/withdraw': (context) => const WithdrawScreen(),
        '/p2p': (context) => const P2PTransferScreen(),
        '/purchaseApex': (context) => const PurchaseApexScreen(),
        '/mining': (context) => const MiningScreen(),
        '/bottomNavBar': (context) => const BottomNav(),
      },
    );
  }
}

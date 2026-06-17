// // // import 'package:flutter/material.dart';

// // // class HomeScreen extends StatelessWidget {
// // //   const HomeScreen({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     int selectedIndex = 0;
// // // final List<String> _titles = [
// // //   "Main Wallet",
// // //   "ROI Wallet",
// // //   "Bonus Wallet",
// // //   "Profit Share",
// // // ];

// // // final List<String> _amounts = [
// // //   "\$24,560.00",
// // //   "\$1,200.50",
// // //   "\$450.00",
// // //   "\$890.20",
// // // ];

// // // final List<String> _subtitles = [
// // //   "Total Available Balance",
// // //   "Monthly Earnings",
// // //   "Referral Rewards",
// // //   "Pool Dividends",
// // // ];

// // //     return Scaffold(
// // //       backgroundColor: Color(0xFF181111),
// // //       appBar: _appBar(),
// // //       body: SingleChildScrollView(
// // //         child: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //             _walletCarousel(),
// // //             _actions(),
// // //             _sectionHeader(),
// // //             _activityList(),
// // //             const SizedBox(height: 100),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   AppBar _appBar() {
// // //     return AppBar(
// // //       backgroundColor: Color(0xFF181111),
// // //       elevation: 0,
// // //       title: Column(
// // //         children: const [
// // //           Text(
// // //             "APEX INVESTMENTS",
// // //             style: TextStyle(
// // //               fontSize: 14,
// // //               fontWeight: FontWeight.bold,
// // //               color: Colors.white,
// // //             ),
// // //           ),
// // //           SizedBox(height: 2),
// // //           Text(
// // //             "WALLET OVERVIEW",
// // //             style: TextStyle(fontSize: 10, letterSpacing: 2, color: Colors.red),
// // //           ),
// // //         ],
// // //       ),
// // //       centerTitle: true,
// // //       leading: Padding(
// // //         padding: const EdgeInsets.all(8),
// // //         child: CircleAvatar(
// // //           backgroundColor: Colors.red,
// // //           child: CircleAvatar(
// // //             radius: 18,
// // //             backgroundImage: NetworkImage(
// // //               "https://lh3.googleusercontent.com/aida-public/AB6AXuBgu0-bub5N381WMWgEn-rz-TFLY9oxDdd3BBENxaI0Yyn8SdDwJRyBshCeJDgOwiRPASDfiY0GPZnGvU9AKFlV3tjTTQvwTcarvTa0wopHsKV4sKR_eIAuHA7bzaZ7R5tplO_QVqfSJ7wURws6UtNO2Hz2Zv36Nw5E_Do0gMUMbIN5Svlr9jPc3P7MUgNvap1R0sH-Lrt001HBjFa7hla9qtc2SPBL0I6VKW0EMH2LK441vILvmbTre4VCZstY6ZWdeMJoZkBAEJJ3",
// // //             ),
// // //           ),
// // //         ),
// // //       ),
// // //       actions: const [Icon(Icons.notifications_none), SizedBox(width: 12)],
// // //     );
// // //   }

// // //   Widget _walletCarousel() {
// // //     return SizedBox(
// // //       height: 220,
// // //       child: ListView(
// // //         scrollDirection: Axis.horizontal,
// // //         padding: const EdgeInsets.all(16),
// // //         children: [
// // //           _walletCard(
// // //             title: "Main Wallet",
// // //             amount: "\$24,560.00",
// // //             subtitle: "Total Available Balance",
// // //             gradient: true,
// // //           ),
// // //           _walletCard(
// // //             title: "ROI Wallet",
// // //             amount: "\$1,200.50",
// // //             subtitle: "Monthly Earnings",
// // //           ),
// // //           _walletCard(
// // //             title: "Bonus Wallet",
// // //             amount: "\$450.00",
// // //             subtitle: "Referral Rewards",
// // //           ),
// // //           _walletCard(
// // //             title: "Profit Share",
// // //             amount: "\$890.20",
// // //             subtitle: "Pool Dividends",
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _walletCard({
// // //     required String title,
// // //     required String amount,
// // //     required String subtitle,
// // //     bool gradient = false,
// // //   }) {
// // //     return Container(
// // //       width: 300,
// // //       margin: const EdgeInsets.only(right: 16),
// // //       padding: const EdgeInsets.all(20),
// // //       decoration: BoxDecoration(
// // //         gradient: gradient
// // //             ? const LinearGradient(colors: [Colors.red, Colors.redAccent])
// // //             : null,
// // //         color: gradient ? null : Colors.grey.shade900,
// // //         borderRadius: BorderRadius.circular(20),
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment: CrossAxisAlignment.start,
// // //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //         children: [
// // //           Text(
// // //             title,
// // //             style: const TextStyle(
// // //               fontSize: 12,
// // //               fontWeight: FontWeight.bold,
// // //               letterSpacing: 2,
// // //               color: Colors.white,
// // //             ),
// // //           ),
// // //           Column(
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [
// // //               Text(
// // //                 amount,
// // //                 style: const TextStyle(
// // //                   fontSize: 32,
// // //                   fontWeight: FontWeight.bold,
// // //                   color: Colors.white,
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 6),
// // //               Text(
// // //                 subtitle,
// // //                 style: TextStyle(
// // //                   fontSize: 12,
// // //                   color: Colors.white.withOpacity(0.7),
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _actions() {
// // //     return Padding(
// // //       padding: const EdgeInsets.symmetric(horizontal: 16),
// // //       child: Row(
// // //         mainAxisAlignment: MainAxisAlignment.spaceAround,
// // //         children: const [
// // //           _ActionItem(icon: Icons.arrow_downward, label: "Deposit"),
// // //           _ActionItem(icon: Icons.arrow_upward, label: "Withdraw"),
// // //           _ActionItem(icon: Icons.sync_alt, label: "Transfer"),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _ActionItem extends StatelessWidget {
// // //   final IconData icon;
// // //   final String label;

// // //   const _ActionItem({required this.icon, required this.label});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Column(
// // //       children: [
// // //         CircleAvatar(
// // //           radius: 26,
// // //           backgroundColor: Colors.white10,
// // //           child: Icon(icon, color: Colors.red),
// // //         ),
// // //         const SizedBox(height: 6),
// // //         Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
// // //       ],
// // //     );
// // //   }
// // // }

// // // Widget _sectionHeader() {
// // //   return Padding(
// // //     padding: const EdgeInsets.all(16),
// // //     child: Row(
// // //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //       children: const [
// // //         Text(
// // //           "Recent Activity",
// // //           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// // //         ),
// // //         Text(
// // //           "SEE ALL",
// // //           style: TextStyle(
// // //             color: Colors.red,
// // //             fontSize: 12,
// // //             fontWeight: FontWeight.bold,
// // //           ),
// // //         ),
// // //       ],
// // //     ),
// // //   );
// // // }

// // // Widget _activityList() {
// // //   return Column(
// // //     children: [
// // //       _activityItem("ROI Distribution", "+\$120.00", true),
// // //       _activityItem("External Withdrawal", "-\$500.00", false),
// // //       _activityItem("Affiliate Bonus", "+\$45.00", true),
// // //     ],
// // //   );
// // // }

// // // Widget _activityItem(String title, String amount, bool credit) {
// // //   return ListTile(
// // //     leading: CircleAvatar(
// // //       backgroundColor: credit ? Colors.red.withOpacity(.1) : Colors.white10,
// // //       child: Icon(
// // //         credit ? Icons.add : Icons.remove,
// // //         color: credit ? Colors.red : Colors.white,
// // //       ),
// // //     ),
// // //     title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
// // //     trailing: Text(
// // //       amount,
// // //       style: TextStyle(
// // //         color: credit ? Colors.red : Colors.white,
// // //         fontWeight: FontWeight.bold,
// // //       ),
// // //     ),
// // //   );
// // // }
// // // Widget _walletCarousel() {
// // //   return SizedBox(
// // //     height: 240,
// // //     child: PageView.builder(
// // //       controller: PageController(viewportFraction: 0.85),
// // //       itemCount: 4,
// // //       onPageChanged: (index) {
// // //         setState(() {
// // //           selectedIndex = index;
// // //         });
// // //       },
// // //       itemBuilder: (context, index) {
// // //         return _walletCard(
// // //           title: _titles[index],
// // //           amount: _amounts[index],
// // //           subtitle: _subtitles[index],
// // //           isSelected: selectedIndex == index,
// // //         );
// // //       },
// // //     ),
// // //   );
// // // }
// // // Widget _walletCard({
// // //   required String title,
// // //   required String amount,
// // //   required String subtitle,
// // //   required bool isSelected,
// // // }) {
// // //   return AnimatedContainer(
// // //     duration: const Duration(milliseconds: 350),
// // //     curve: Curves.easeInOut,
// // //     margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
// // //     padding: const EdgeInsets.all(20),
// // //     decoration: BoxDecoration(
// // //       gradient: isSelected
// // //           ? const LinearGradient(
// // //               colors: [Colors.red, Colors.redAccent],
// // //               begin: Alignment.topLeft,
// // //               end: Alignment.bottomRight,
// // //             )
// // //           : null,
// // //       color: isSelected ? null : Colors.grey.shade900,
// // //       borderRadius: BorderRadius.circular(22),
// // //       boxShadow: isSelected
// // //           ? [
// // //               BoxShadow(
// // //                 color: Colors.red.withOpacity(0.4),
// // //                 blurRadius: 20,
// // //                 offset: const Offset(0, 10),
// // //               )
// // //             ]
// // //           : [],
// // //     ),
// // //     transform: Matrix4.identity()
// // //       ..scale(isSelected ? 1.05 : 0.95),
// // //     child: Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //       children: [
// // //         Text(
// // //           title.toUpperCase(),
// // //           style: const TextStyle(
// // //             fontSize: 12,
// // //             fontWeight: FontWeight.bold,
// // //             letterSpacing: 2,
// // //             color: Colors.white,
// // //           ),
// // //         ),
// // //         Column(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //             AnimatedDefaultTextStyle(
// // //               duration: const Duration(milliseconds: 300),
// // //               style: TextStyle(
// // //                 fontSize: isSelected ? 34 : 30,
// // //                 fontWeight: FontWeight.bold,
// // //                 color: Colors.white,
// // //               ),
// // //               child: Text(amount),
// // //             ),
// // //             const SizedBox(height: 6),
// // //             Text(
// // //               subtitle,
// // //               style: TextStyle(
// // //                 fontSize: 12,
// // //                 color: Colors.white.withOpacity(0.75),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ],
// // //     ),
// // //   );
// // // }

// // import 'dart:ui';
// // import 'package:apex_investment_project/Ui/screen/bonus_history_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/transaction/transaction_details_screen.dart';

// // import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
// // import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
// // import 'package:apex_investment_project/Ui/screen/main_wallet_history_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/p2p_wallet_history_screen.dart';
// // import 'package:apex_investment_project/Ui/screen/profit_share_screen.dart';
// // import 'package:flutter/material.dart';
// // import 'package:apex_investment_project/services/transaction_service.dart';
// // import 'package:apex_investment_project/services/api_client.dart';
// // import 'package:apex_investment_project/models/roi_data.dart';
// // import 'package:apex_investment_project/core/theme/appcolors.dart';

// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }
// // // Add these state variables at the top of _HomeScreenState
// // List<Map<String, dynamic>> _recentActivities = [];
// // bool _isActivitiesLoading = false;

// // class _HomeScreenState extends State<HomeScreen> {
// //   int selectedIndex = 0;
// //   double roiRate = 0.0;
// //   bool roiIsActive = false;
// //   bool isLoading = true;
// //   String? errorMessage;
// //   num apexCoins = 0;
// //   num accountBalance = 0;
// //   String? profilePictureUrl;
// //   num totalBonusEarned = 0;
// //   num totalProfitShareEarned = 0;
// //   num totalUnclaimedBonus = 0;
// //   int unclaimedBonusCount = 0;
// //   num totalUnclaimedProfitShare = 0;
// //   int unclaimedProfitShareCount = 0;
// //   num p2pWalletBalance = 0;

// //   final List<String> _titles = [
// //     "Main Wallet",

// //     "ROI Wallet",
// //     "Bonus Wallet",
// //     "P2P Wallet",
// //     "Profit Share",
// //   ];

// //   late List<String> _amounts;

// //   late List<String> _subtitles;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeSubtitles();
// //     _initializeAmounts();
// //     _fetchUserData();
// //   }

// //   void _initializeSubtitles() {
// //     _subtitles = [
// //       "Total Available Balance",
// //       "Daily Earnings",
// //       "Referral Rewards",
// //       "Peer-to-Peer Balance",
// //       "Passive Income",
// //     ];
// //   }

// //   void _initializeAmounts() {
// //     _amounts = ["\$0", "\$0", "\$0", _formatP2PAmount(0), "\$0"];
// //   }
// // Future<void> _fetchRecentActivities(String token) async {
// //   try {
// //     final result = await TransactionService.fetchRecentTransactions(
// //       token: token,
// //     ).timeout(
// //       const Duration(seconds: 10),
// //       onTimeout: () => {'success': false, 'data': null},
// //     );

// //     if (result['success'] == true && result['data'] != null) {
// //       final data = result['data'];

// //       // Collect all transaction types into one list
// //       final List<Map<String, dynamic>> activities = [];

// //       // ROI claims
// //       final roiClaims = (data['roiClaims'] as List?) ?? [];
// //       for (var item in roiClaims) {
// //         activities.add({
// //           'title': 'ROI Claimed',
// //           'amount': item['amount'] ?? item['claimedAmount'] ?? 0,
// //           'credit': true,
// //           'date': item['createdAt'] ?? item['claimedAt'] ?? '',
// //           'type': 'roi',
// //         });
// //       }

// //       // Withdrawals
// //       final withdrawals = (data['withdrawals'] as List?) ?? [];
// //       for (var item in withdrawals) {
// //         activities.add({
// //           'title': 'External Withdrawal',
// //           'amount': item['amount'] ?? 0,
// //           'credit': false,
// //           'date': item['createdAt'] ?? '',
// //           'type': 'withdrawal',
// //         });
// //       }

// //       // Deposits
// //       final deposits = (data['deposits'] as List?) ?? [];
// //       for (var item in deposits) {
// //         activities.add({
// //           'title': 'Deposit',
// //           'amount': item['amount'] ?? 0,
// //           'credit': true,
// //           'date': item['createdAt'] ?? '',
// //           'type': 'deposit',
// //         });
// //       }

// //       // Bonuses
// //       final bonuses = (data['bonuses'] as List?) ?? [];
// //       for (var item in bonuses) {
// //         activities.add({
// //           'title': 'Affiliate Bonus',
// //           'amount': item['amount'] ?? item['bonusAmount'] ?? 0,
// //           'credit': true,
// //           'date': item['createdAt'] ?? '',
// //           'type': 'bonus',
// //         });
// //       }

// //       // P2P transfers sent
// //       final p2pSent = (data['p2pSent'] as List?) ?? [];
// //       for (var item in p2pSent) {
// //         activities.add({
// //           'title': 'P2P Transfer Sent',
// //           'amount': item['amount'] ?? 0,
// //           'credit': false,
// //           'date': item['createdAt'] ?? '',
// //           'type': 'p2p_sent',
// //         });
// //       }

// //       // P2P transfers received
// //       final p2pReceived = (data['p2pReceived'] as List?) ?? [];
// //       for (var item in p2pReceived) {
// //         activities.add({
// //           'title': 'P2P Transfer Received',
// //           'amount': item['amount'] ?? 0,
// //           'credit': true,
// //           'date': item['createdAt'] ?? '',
// //           'type': 'p2p_received',
// //         });
// //       }

// //       // Profit shares
// //       final profitShares = (data['profitShares'] as List?) ?? [];
// //       for (var item in profitShares) {
// //         activities.add({
// //           'title': 'Profit Share',
// //           'amount': item['amount'] ?? item['shareAmount'] ?? 0,
// //           'credit': true,
// //           'date': item['createdAt'] ?? '',
// //           'type': 'profit_share',
// //         });
// //       }

// //       // Sort by date descending, take latest 10
// //       activities.sort((a, b) {
// //         final dateA = DateTime.tryParse(a['date'].toString()) ?? DateTime(0);
// //         final dateB = DateTime.tryParse(b['date'].toString()) ?? DateTime(0);
// //         return dateB.compareTo(dateA);
// //       });

// //       if (mounted) {
// //         setState(() {
// //           _recentActivities = activities.take(10).toList();
// //         });
// //       }
// //     }
// //   } catch (e) {
// //     print('Error fetching recent activities: $e');
// //     // Keep empty list — UI shows placeholder
// //   }
// // }
// //   Future<void> _fetchUserData() async {
// //     try {
// //       final token = await ApiClient.getToken();
// //       final userId = await ApiClient.getUserId();

// //       if (token == null || userId == null) {
// //         if (mounted) {
// //           setState(() {
// //             isLoading = false;
// //             errorMessage = 'Authentication required';
// //           });
// //         }
// //         return;
// //       }

// //       final result = await TransactionService.fetchUserDetails(
// //         userId: userId,
// //         token: token,
// //       );

// //       if (!mounted) return;

// //       if (result['success']) {
// //         final data = result['data'] is Map<String, dynamic>
// //             ? result['data'] as Map<String, dynamic>
// //             : <String, dynamic>{};
// //         final user = data['user'] is Map<String, dynamic>
// //             ? data['user'] as Map<String, dynamic>
// //             : data;
// //         final coins = user['apexCoins'] ?? user['wallet'] ?? 0;
// //         final balance = user['accountBalance'] ?? user['mainWallet'] ?? 0;
// //         final p2pBalance = user['p2pWallet'] ?? user['p2pWalletBalance'] ?? 0;
// //         final profileUrl =
// //             user['profilePictureUrl'] ?? user['profileImage'] ?? user['avatar'];

// //         // Extract totals directly from user API
// //         final totalBonus = RoiData.parseDouble(
// //           user['totalBonusEarned'] ?? user['bonusEarned'],
// //         );
// //         final totalProfitShare = RoiData.parseDouble(
// //           user['totalProfitShareEarned'] ?? user['profitShareEarned'],
// //         );

// //         final roiDataMap = user['roiData'] is Map<String, dynamic>
// //             ? user['roiData'] as Map<String, dynamic>
// //             : user['roi'] is Map<String, dynamic>
// //             ? user['roi'] as Map<String, dynamic>
// //             : null;
// //         final roiData = roiDataMap != null
// //             ? RoiData.fromJson(roiDataMap)
// //             : null;
// //         final currentRate =
// //             roiData?.currentRoiRate ??
// //             RoiData.parseDouble(user['currentRoiRate'] ?? user['roiRate']);
// //         final totalClaimable =
// //             roiData?.totalClaimableAmount ??
// //             RoiData.parseDouble(
// //               user['totalClaimableAmount'] ?? user['claimableRoiAmount'],
// //             );

// //         // Fetch unclaimed bonus and profit share counts (with timeout)
// //         try {
// //           await _fetchUnclaimedCounts(token).timeout(
// //             const Duration(seconds: 15),
// //             onTimeout: () {
// //               print('Unclaimed counts fetch timed out');
// //             },
// //           );
// //         } catch (e) {
// //           print('Error fetching unclaimed counts: $e');
// //         }

// //         if (!mounted) return;

// //         setState(() {
// //           apexCoins = coins;
// //           accountBalance = balance;
// //           p2pWalletBalance = p2pBalance;
// //           profilePictureUrl = profileUrl;
// //           totalBonusEarned = totalBonus;
// //           totalProfitShareEarned = totalProfitShare;
// //           _amounts[0] =
// //               '\$${balance is double ? balance.toStringAsFixed(2) : balance.toString()}';
// //           _amounts[1] = '\$${totalClaimable.toStringAsFixed(2)}';
// //           _amounts[2] = '\$${totalUnclaimedBonus.toStringAsFixed(2)}';
// //           _amounts[3] = _formatP2PAmount(p2pWalletBalance);
// //           _amounts[4] = '\$${totalUnclaimedProfitShare.toStringAsFixed(2)}';
// //           roiIsActive = currentRate > 0;
// //           roiRate = currentRate;
// //           // Update ROI subtitle with claimable amount
// //           if (totalClaimable > 0) {
// //             _subtitles[1] = 'Claimable: \$${totalClaimable.toStringAsFixed(2)}';
// //           } else {
// //             _subtitles[1] = 'No claimable ROI';
// //           }
// //           // Update subtitles with claimable amounts and counts
// //           // _subtitles[2] = unclaimedBonusCount > 0
// //           //     ? 'Claimable: \$${totalUnclaimedBonus.toStringAsFixed(2)} ($unclaimedBonusCount bonuses)'
// //           //     : 'No unclaimed bonuses';
// //           // _subtitles[4] = unclaimedProfitShareCount > 0
// //           //     ? 'Claimable: \$${totalUnclaimedProfitShare.toStringAsFixed(2)} ($unclaimedProfitShareCount shares)'
// //           //     : 'No unclaimed Staking shares';
// //         });
// //       } else {
// //         if (!mounted) return;
// //         setState(() {
// //           errorMessage = result['message'] ?? 'Failed to load wallet';
// //         });
// //         _showErrorSnackBar(errorMessage ?? 'Failed to load wallet');
// //       }
// //     } catch (e) {
// //       print('Error fetching user data: $e');
// //       if (mounted) {
// //         setState(() {
// //           errorMessage = 'Network error occurred';
// //         });
// //         _showErrorSnackBar('Failed to load wallet data: ${e.toString()}');
// //       }
// //     } finally {
// //       if (mounted) {
// //         setState(() {
// //           isLoading = false;
// //         });
// //       }
// //     }
// //   }

// //   Future<void> _fetchUnclaimedCounts(String token) async {
// //     try {
// //       // Fetch unclaimed bonuses with timeout
// //       final unclaimedResult =
// //           await TransactionService.fetchUnclaimedBonuses(token: token).timeout(
// //             const Duration(seconds: 8),
// //             onTimeout: () => {'success': false, 'data': null},
// //           );
// //       if (unclaimedResult['success'] && unclaimedResult['data'] != null) {
// //         final unclaimed = unclaimedResult['data'];
// //         totalUnclaimedBonus =
// //             num.tryParse((unclaimed['totalUnclaimedAmount'] ?? 0).toString()) ??
// //             0;
// //         unclaimedBonusCount =
// //             int.tryParse((unclaimed['unclaimedCount'] ?? 0).toString()) ?? 0;
// //       }

// //       // Fetch available downchain profit shares with timeout
// //       final unclaimedProfitResult =
// //           await TransactionService.fetchAvailableDownchainProfitShares(
// //             token: token,
// //           ).timeout(
// //             const Duration(seconds: 8),
// //             onTimeout: () => {'success': false, 'data': null},
// //           );
// //       if (unclaimedProfitResult['success'] &&
// //           unclaimedProfitResult['data'] != null) {
// //         final unclaimedProfit = unclaimedProfitResult['data'];
// //         totalUnclaimedProfitShare =
// //             num.tryParse((unclaimedProfit['totalClaimable'] ?? 0).toString()) ??
// //             0;
// //         unclaimedProfitShareCount =
// //             int.tryParse(
// //               (unclaimedProfit['downchainUsersCount'] ?? 0).toString(),
// //             ) ??
// //             0;
// //       }
// //     } catch (e) {
// //       print('Error fetching unclaimed counts: $e');
// //       // Continue with 0 values if fetch fails
// //       totalUnclaimedBonus = 0;
// //       unclaimedBonusCount = 0;
// //       totalUnclaimedProfitShare = 0;
// //       unclaimedProfitShareCount = 0;
// //     }
// //   }

// //   String _formatP2PAmount(num value) {
// //     final formatted = value is double
// //         ? value.toStringAsFixed(2)
// //         : num.tryParse(value.toString())?.toStringAsFixed(2) ?? '0.00';
// //     return '$formatted ';
// //   }

// //   void _showErrorSnackBar(String message) {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text(message),
// //         backgroundColor: AppColors.error,
// //         duration: const Duration(seconds: 3),
// //       ),
// //     );
// //   }

// //   void _showInfoSnackBar(String message) {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text(message),
// //         backgroundColor: AppColors.success,
// //         duration: const Duration(seconds: 3),
// //       ),
// //     );
// //   }

// //   Future<void> _handleClaimTap() async {
// //     try {
// //       final token = await ApiClient.getToken();

// //       if (token == null) {
// //         _showErrorSnackBar('Authentication required');
// //         return;
// //       }

// //       // Show loading indicator
// //       if (mounted) {
// //         setState(() {
// //           isLoading = true;
// //         });
// //       }

// //       final result = await TransactionService.claimDailyProfits(token: token);

// //       if (!mounted) return;

// //       if (result['success']) {
// //         final data = result['data'] ?? {};
// //         final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;

// //         // Refresh all data to get updated values
// //         await _fetchUserData();

// //         if (!mounted) return;

// //         _showInfoSnackBar(
// //           'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
// //         );
// //       } else {
// //         setState(() {
// //           isLoading = false;
// //         });
// //         _showErrorSnackBar(result['message'] ?? 'Failed to claim profits');
// //       }
// //     } catch (e) {
// //       if (mounted) {
// //         setState(() {
// //           isLoading = false;
// //         });
// //         _showErrorSnackBar('Failed to claim profits');
// //       }
// //     }
// //   }

// //   Future<void> _handleClaimBonusTap() async {
// //     try {
// //       final token = await ApiClient.getToken();

// //       if (token == null) {
// //         _showErrorSnackBar('Authentication required');
// //         return;
// //       }

// //       if (unclaimedBonusCount == 0) {
// //         _showInfoSnackBar('No unclaimed bonuses to claim');
// //         return;
// //       }

// //       if (mounted) {
// //         setState(() {
// //           isLoading = true;
// //         });
// //       }

// //       final result = await TransactionService.claimBonuses(token: token);

// //       if (!mounted) return;

// //       if (result['success']) {
// //         final data = result['data'] ?? {};
// //         final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;
// //         final newP2PWallet = data['newP2PWallet'] ?? p2pWalletBalance;
// //         final newAccountBalance = data['newAccountBalance'] ?? accountBalance;

// //         setState(() {
// //           p2pWalletBalance = newP2PWallet;
// //           accountBalance = newAccountBalance;
// //           _amounts[0] =
// //               '\$${newAccountBalance is double ? newAccountBalance.toStringAsFixed(2) : newAccountBalance.toString()}';
// //           _amounts[2] = '\$0.00';
// //           _amounts[3] = _formatP2PAmount(p2pWalletBalance);
// //           totalUnclaimedBonus = 0;
// //           unclaimedBonusCount = 0;
// //           _subtitles[2] = 'No unclaimed bonuses';
// //           isLoading = false;
// //         });

// //         _showInfoSnackBar(
// //           'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
// //         );
// //       } else {
// //         setState(() {
// //           isLoading = false;
// //         });
// //         _showErrorSnackBar(result['message'] ?? 'Failed to claim bonuses');
// //       }
// //     } catch (e) {
// //       if (mounted) {
// //         setState(() {
// //           isLoading = false;
// //         });
// //         _showErrorSnackBar('Failed to claim bonuses');
// //       }
// //     }
// //   }

// //   Future<void> _handleClaimProfitShareTap() async {
// //     try {
// //       final token = await ApiClient.getToken();

// //       if (token == null) {
// //         _showErrorSnackBar('Authentication required');
// //         return;
// //       }

// //       if (unclaimedProfitShareCount == 0) {
// //         _showInfoSnackBar('No unclaimed Staking shares to claim');
// //         return;
// //       }

// //       if (mounted) {
// //         setState(() {
// //           isLoading = true;
// //         });
// //       }

// //       final result = await TransactionService.claimProfitShares(token: token);

// //       if (!mounted) return;

// //       if (result['success']) {
// //         final data = result['data'] ?? {};
// //         final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;
// //         final newP2PWallet = data['newP2PWallet'] ?? p2pWalletBalance;
// //         final newAccountBalance = data['newAccountBalance'] ?? accountBalance;

// //         setState(() {
// //           p2pWalletBalance = newP2PWallet;
// //           accountBalance = newAccountBalance;
// //           _amounts[0] =
// //               '\$${newAccountBalance is double ? newAccountBalance.toStringAsFixed(2) : newAccountBalance.toString()}';
// //           _amounts[4] = '\$0.00';
// //           _amounts[3] = _formatP2PAmount(p2pWalletBalance);
// //           totalUnclaimedProfitShare = 0;
// //           unclaimedProfitShareCount = 0;
// //           _subtitles[4] = 'No unclaimed Staking shares';
// //           isLoading = false;
// //         });

// //         _showInfoSnackBar(
// //           'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
// //         );
// //       } else {
// //         setState(() {
// //           isLoading = false;
// //         });
// //         _showErrorSnackBar(
// //           result['message'] ?? 'Failed to claim Staking shares',
// //         );
// //       }
// //     } catch (e) {
// //       if (mounted) {
// //         setState(() {
// //           isLoading = false;
// //         });
// //         _showErrorSnackBar('Failed to claim Staking shares');
// //       }
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     if (isLoading) {
// //       return Scaffold(
// //         backgroundColor: AppColors.backgroundDark,
// //         appBar: Coustomappbar(profilePictureUrl: profilePictureUrl),
// //         body: const Center(
// //           child: CircularProgressIndicator(
// //             valueColor: AlwaysStoppedAnimation<Color>(AppColors.highlight),
// //           ),
// //         ),
// //       );
// //     }

// //     return Scaffold(
// //       backgroundColor: AppColors.backgroundDark,
// //       appBar: Coustomappbar(
// //         profilePictureUrl: profilePictureUrl,
// //         title: 'Home Screen',
// //       ),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             _walletCarousel(),
// //             const SizedBox(height: 12),
// //             _actions(),
// //             const SizedBox(height: 20),
// //             _sectionHeader(),
// //             _activityList(),
// //             const SizedBox(height: 100),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ================= WALLET CAROUSEL =================

// //   Widget _walletCarousel() {
// //     return SizedBox(
// //       height: 200,
// //       child: PageView.builder(
// //         controller: PageController(viewportFraction: 0.85),
// //         itemCount: _titles.length,
// //         onPageChanged: (index) {
// //           setState(() => selectedIndex = index);
// //         },
// //         itemBuilder: (context, index) {
// //           final showClaim = index == 1 || index == 2 || index == 4;
// //           final claimTap = index == 1
// //               ? _handleClaimTap
// //               : index == 2
// //               ? _handleClaimBonusTap
// //               : index == 4
// //               ? _handleClaimProfitShareTap
// //               : null;

// //           return _walletCard(
// //             title: _titles[index],
// //             amount: _amounts[index],
// //             subtitle: _subtitles[index],
// //             isSelected: selectedIndex == index,
// //             showClaimButton: showClaim,
// //             onClaimTap: claimTap,
// //             onCardTap: index == 2
// //                 ? () => Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                       builder: (_) => const BonusHistoryScreen(),
// //                     ),
// //                   )
// //                 : index == 4
// //                 ? () => Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                       builder: (_) => const ProfitShareScreen(),
// //                     ),
// //                   )
// //                 : index == 0
// //                 ? () => Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                       builder: (_) => const MainWalletHistoryScreen(),
// //                     ),
// //                   )
// //                 : index == 3
// //                 ? () => Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                       builder: (_) => const P2PWalletHistoryScreen(),
// //                     ),
// //                   )
// //                 : null,
// //           );
// //         },
// //       ),
// //     );
// //   }

// //   Widget _glassClaimButton(VoidCallback? onClaimTap) {
// //     return GestureDetector(
// //       onTap: onClaimTap,
// //       child: Container(
// //         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// //         decoration: BoxDecoration(
// //           color: AppColors.primaryYellow,
// //           borderRadius: BorderRadius.circular(10),
// //           boxShadow: [
// //             BoxShadow(
// //               color: AppColors.primaryYellow.withOpacity(0.3),
// //               blurRadius: 8,
// //               offset: const Offset(0, 2),
// //             ),
// //           ],
// //         ),
// //         child: const Text(
// //           'Claim',
// //           style: TextStyle(
// //             fontSize: 11,
// //             fontWeight: FontWeight.w700,
// //             color: AppColors.black,
// //             letterSpacing: 0.5,
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _walletCard({
// //     required String title,
// //     required String amount,
// //     required String subtitle,
// //     required bool isSelected,
// //     bool showClaimButton = false,
// //     VoidCallback? onClaimTap,
// //     VoidCallback? onCardTap,
// //   }) {
// //     return GestureDetector(
// //       onTap: onCardTap,
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 350),
// //         curve: Curves.easeInOutCubicEmphasized,
// //         margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
// //         transform: Matrix4.identity()..scale(isSelected ? 1.03 : 0.97),
// //         height: 180,
// //         child: Stack(
// //           children: [
// //             /// BASE CARD
// //             Container(
// //               decoration: BoxDecoration(
// //                 borderRadius: BorderRadius.circular(24),
// //                 color: isSelected ? null : AppColors.surface2,
// //                 gradient: isSelected
// //                     ? const LinearGradient(
// //                         begin: Alignment.topLeft,
// //                         end: Alignment.bottomRight,
// //                         colors: [
// //                           AppColors.primaryYellow,
// //                           AppColors.lightYellow,
// //                           AppColors.primaryYellow,
// //                         ],
// //                       )
// //                     : null,
// //                 border: Border.all(
// //                   color: isSelected
// //                       ? AppColors.primaryYellow.withOpacity(0.5)
// //                       : AppColors.textSecondary.withOpacity(0.15),
// //                   width: 1.5,
// //                 ),
// //                 boxShadow: isSelected
// //                     ? [
// //                         BoxShadow(
// //                           color: AppColors.primaryYellow.withOpacity(0.25),
// //                           blurRadius: 16,
// //                           spreadRadius: 0,
// //                           offset: const Offset(0, 8),
// //                         ),
// //                       ]
// //                     : [],
// //               ),
// //             ),

// //             /// LIGHT REFLECTION
// //             if (isSelected)
// //               Positioned.fill(
// //                 child: ClipRRect(
// //                   borderRadius: BorderRadius.circular(24),
// //                   child: Container(
// //                     decoration: BoxDecoration(
// //                       gradient: RadialGradient(
// //                         center: const Alignment(-0.9, -0.95),
// //                         radius: 0.9,
// //                         colors: [
// //                           Colors.white.withOpacity(0.25),
// //                           Colors.white.withOpacity(0.12),
// //                           Colors.white.withOpacity(0.04),
// //                           Colors.transparent,
// //                         ],
// //                         stops: const [0.0, 0.25, 0.55, 1.0],
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ),

// //             /// CONTENT
// //             Padding(
// //               padding: const EdgeInsets.all(22),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   /// TITLE
// //                   Text(
// //                     title.toUpperCase(),
// //                     style: TextStyle(
// //                       fontSize: 13,
// //                       fontWeight: FontWeight.w700,
// //                       letterSpacing: 2.2,
// //                       color: isSelected ? AppColors.black : Colors.white,
// //                     ),
// //                   ),

// //                   const SizedBox(height: 12),

// //                   /// AMOUNT (CENTER FOCUS)
// //                   Text(
// //                     amount,
// //                     style: TextStyle(
// //                       fontSize: 42,
// //                       fontWeight: FontWeight.w700,
// //                       height: 1.1,
// //                       color: isSelected ? AppColors.black : Colors.white,
// //                     ),
// //                   ),

// //                   const Spacer(),

// //                   /// BOTTOM ROW (subtitle + claim button aligned)
// //                   Row(
// //                     crossAxisAlignment: CrossAxisAlignment.center,
// //                     children: [
// //                       Expanded(
// //                         child: Text(
// //                           subtitle,
// //                           style: TextStyle(
// //                             fontSize: 14,
// //                             color: isSelected
// //                                 ? AppColors.black.withOpacity(0.75)
// //                                 : Colors.white.withOpacity(0.90),
// //                           ),
// //                         ),
// //                       ),

// //                       if (showClaimButton) _glassClaimButton(onClaimTap),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ================= ACTIONS =================

// //   Widget _actions() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceAround,
// //         children: [
// //           _ActionItem(
// //             icon: Icons.arrow_downward,
// //             label: "Deposit",
// //             onTap: () => Navigator.push(
// //               context,
// //               MaterialPageRoute(
// //                 builder: (_) => const TransactionDetailsScreen(),
// //               ),
// //             ),
// //           ),
// //           _ActionItem(
// //             icon: Icons.arrow_upward,
// //             label: "Withdraw",
// //             onTap: () => Navigator.pushNamed(context, '/withdraw'),
// //           ),
// //           _ActionItem(
// //             icon: Icons.sync_alt,
// //             label: "Transfer",
// //             onTap: () => Navigator.pushNamed(context, '/p2p'),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // ================= RECENT ACTIVITY =================

// //   Widget _sectionHeader() {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           Row(
// //             children: [
// //               Container(
// //                 width: 4,
// //                 height: 24,
// //                 decoration: BoxDecoration(
// //                   color: AppColors.primaryYellow,
// //                   borderRadius: BorderRadius.circular(2),
// //                 ),
// //               ),
// //               const SizedBox(width: 10),
// //               const Text(
// //                 "Recent Activity",
// //                 style: TextStyle(
// //                   fontSize: 18,
// //                   fontWeight: FontWeight.w700,
// //                   color: AppColors.textPrimary,
// //                   letterSpacing: 0.5,
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const Text(
// //             "SEE ALL",
// //             style: TextStyle(
// //               color: AppColors.primaryYellow,
// //               fontSize: 12,
// //               fontWeight: FontWeight.bold,
// //               letterSpacing: 1,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _activityList() {
// //     return Column(
// //       children: [
// //         _activityItem("ROI Distribution", "+\$0", true),
// //         const SizedBox(height: 12),
// //         _activityItem("External Withdrawal", "-\$0", false),
// //         const SizedBox(height: 12),
// //         _activityItem("Affiliate Bonus", "+\$0", true),
// //       ],
// //     );
// //   }

// //   Widget _activityItem(String title, String amount, bool credit) {
// //     final itemColor = credit ? AppColors.success : AppColors.error;
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16),
// //       child: Container(
// //         padding: const EdgeInsets.all(14),
// //         decoration: BoxDecoration(
// //           color: AppColors.surface2,
// //           borderRadius: BorderRadius.circular(14),
// //           border: Border.all(color: itemColor.withOpacity(0.15), width: 1),
// //         ),
// //         child: Row(
// //           children: [
// //             Container(
// //               width: 44,
// //               height: 44,
// //               decoration: BoxDecoration(
// //                 shape: BoxShape.circle,
// //                 color: itemColor.withOpacity(0.15),
// //                 border: Border.all(
// //                   color: itemColor.withOpacity(0.25),
// //                   width: 0.5,
// //                 ),
// //               ),
// //               child: Center(
// //                 child: Icon(
// //                   credit ? Icons.add : Icons.remove,
// //                   color: itemColor,
// //                   size: 20,
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(width: 12),
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     title,
// //                     style: const TextStyle(
// //                       fontWeight: FontWeight.w700,
// //                       color: AppColors.textPrimary,
// //                       fontSize: 13,
// //                       letterSpacing: 0.2,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 2),
// //                   Text(
// //                     DateTime.now().toString().split(' ')[0],
// //                     style: const TextStyle(
// //                       fontSize: 11,
// //                       color: AppColors.textSecondary,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Text(
// //               amount,
// //               style: TextStyle(
// //                 color: itemColor,
// //                 fontWeight: FontWeight.w800,
// //                 fontSize: 13,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ================= ACTION ITEM =================

// // class _ActionItem extends StatelessWidget {
// //   final IconData icon;
// //   final String label;
// //   final VoidCallback? onTap;

// //   const _ActionItem({required this.icon, required this.label, this.onTap});

// //   @override
// //   Widget build(BuildContext context) {
// //     return GestureDetector(
// //       onTap: onTap,
// //       child: Column(
// //         children: [
// //           Container(
// //             width: 52,
// //             height: 52,
// //             decoration: BoxDecoration(
// //               shape: BoxShape.circle,
// //               color: AppColors.primaryYellow.withOpacity(0.15),
// //               border: Border.all(
// //                 color: AppColors.primaryYellow.withOpacity(0.3),
// //                 width: 1,
// //               ),
// //             ),
// //             child: Center(child: Icon(icon, color: AppColors.primaryYellow)),
// //           ),
// //           const SizedBox(height: 6),
// //           Text(
// //             label,
// //             style: const TextStyle(
// //               fontSize: 12,
// //               color: AppColors.textSecondary,
// //               fontWeight: FontWeight.w500,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// // // ================= RECENT ACTIVITY =================

// // Widget _activityList() {
// //   if (_recentActivities.isEmpty) {
// //     // Fallback placeholder while loading or no data
// //     return Column(
// //       children: [
// //         _activityItem("ROI Distribution", "+\$0", true),
// //         const SizedBox(height: 12),
// //         _activityItem("External Withdrawal", "-\$0", false),
// //         const SizedBox(height: 12),
// //         _activityItem("Affiliate Bonus", "+\$0", true),
// //       ],
// //     );
// //   }

// //   return Column(
// //     children: _recentActivities.asMap().entries.map((entry) {
// //       final i = entry.key;
// //       final activity = entry.value;

// //       final bool credit = activity['credit'] as bool? ?? true;
// //       final num rawAmount = activity['amount'] is num
// //           ? activity['amount'] as num
// //           : num.tryParse(activity['amount'].toString()) ?? 0;
// //       final String formattedAmount =
// //           '${credit ? '+' : '-'}\$${rawAmount.toStringAsFixed(2)}';
// //       final String title = activity['title'] as String? ?? 'Transaction';
// //       final String rawDate = activity['date'].toString();
// //       final String displayDate = _formatActivityDate(rawDate);
// //       final String type = activity['type'] as String? ?? '';

// //       return Column(
// //         children: [
// //           _activityItem(
// //             title,
// //             formattedAmount,
// //             credit,
// //             date: displayDate,
// //             type: type,
// //           ),
// //           if (i < _recentActivities.length - 1) const SizedBox(height: 12),
// //         ],
// //       );
// //     }).toList(),
// //   );
// // }

// // String _formatActivityDate(String raw) {
// //   if (raw.isEmpty) return DateTime.now().toString().split(' ')[0];
// //   final parsed = DateTime.tryParse(raw);
// //   if (parsed == null) return raw;
// //   final now = DateTime.now();
// //   final diff = now.difference(parsed);
// //   if (diff.inMinutes < 1) return 'Just now';
// //   if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
// //   if (diff.inHours < 24) return '${diff.inHours}h ago';
// //   if (diff.inDays == 1) return 'Yesterday';
// //   return parsed.toString().split(' ')[0];
// // }

// // IconData _iconForType(String type) {
// //   switch (type) {
// //     case 'roi': return Icons.trending_up;
// //     case 'withdrawal': return Icons.arrow_upward;
// //     case 'deposit': return Icons.arrow_downward;
// //     case 'bonus': return Icons.card_giftcard_outlined;
// //     case 'p2p_sent': return Icons.send_outlined;
// //     case 'p2p_received': return Icons.call_received_outlined;
// //     case 'profit_share': return Icons.pie_chart_outline;
// //     default: return Icons.swap_horiz;
// //   }
// // }

// // Widget _activityItem(
// //   String title,
// //   String amount,
// //   bool credit, {
// //   String? date,
// //   String type = '',
// // }) {
// //   final itemColor = credit ? AppColors.success : AppColors.error;
// //   final displayDate = date ?? DateTime.now().toString().split(' ')[0];

// //   return Padding(
// //     padding: const EdgeInsets.symmetric(horizontal: 16),
// //     child: Container(
// //       padding: const EdgeInsets.all(14),
// //       decoration: BoxDecoration(
// //         color: AppColors.surface2,
// //         borderRadius: BorderRadius.circular(14),
// //         border: Border.all(color: itemColor.withOpacity(0.15), width: 1),
// //       ),
// //       child: Row(
// //         children: [
// //           Container(
// //             width: 44,
// //             height: 44,
// //             decoration: BoxDecoration(
// //               shape: BoxShape.circle,
// //               color: itemColor.withOpacity(0.15),
// //               border: Border.all(
// //                 color: itemColor.withOpacity(0.25),
// //                 width: 0.5,
// //               ),
// //             ),
// //             child: Center(
// //               child: Icon(
// //                 // Use type-specific icon when available, else +/-
// //                 type.isNotEmpty ? _iconForType(type) : (credit ? Icons.add : Icons.remove),
// //                 color: itemColor,
// //                 size: 20,
// //               ),
// //             ),
// //           ),
// //           const SizedBox(width: 12),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   title,
// //                   style: const TextStyle(
// //                     fontWeight: FontWeight.w700,
// //                     color: AppColors.textPrimary,
// //                     fontSize: 13,
// //                     letterSpacing: 0.2,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 2),
// //                 Text(
// //                   displayDate,
// //                   style: const TextStyle(
// //                     fontSize: 11,
// //                     color: AppColors.textSecondary,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           Text(
// //             amount,
// //             style: TextStyle(
// //               color: itemColor,
// //               fontWeight: FontWeight.w800,
// //               fontSize: 13,
// //             ),
// //           ),
// //         ],
// //       ),
// //     ),
// //   );
// // }
// import 'dart:ui';
// import 'package:apex_investment_project/Ui/screen/bonus_history_screen.dart';
// import 'package:apex_investment_project/Ui/screen/transaction/transaction_details_screen.dart';
// import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
// import 'package:apex_investment_project/Ui/screen/main_wallet_history_screen.dart';
// import 'package:apex_investment_project/Ui/screen/p2p_wallet_history_screen.dart';
// import 'package:apex_investment_project/Ui/screen/profit_share_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/services/transaction_service.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:apex_investment_project/models/roi_data.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   // ── wallet state ──────────────────────────────────────────────────────────────
//   int selectedIndex = 0;
//   double roiRate = 0.0;
//   bool roiIsActive = false;
//   bool isLoading = true;
//   String? errorMessage;
//   num apexCoins = 0;
//   num accountBalance = 0;
//   String? profilePictureUrl;
//   num totalBonusEarned = 0;
//   num totalProfitShareEarned = 0;
//   num totalUnclaimedBonus = 0;
//   int unclaimedBonusCount = 0;
//   num totalUnclaimedProfitShare = 0;
//   int unclaimedProfitShareCount = 0;
//   num p2pWalletBalance = 0;

//   // ── activity state ────────────────────────────────────────────────────────────
//   List<Map<String, dynamic>> _recentActivities = [];

//   final List<String> _titles = [
//     "Main Wallet",
//     "ROI Wallet",
//     "Bonus Wallet",
//     "P2P Wallet",
//     "Profit Share",
//   ];

//   late List<String> _amounts;
//   late List<String> _subtitles;

//   // ── lifecycle ─────────────────────────────────────────────────────────────────

//   @override
//   void initState() {
//     super.initState();
//     _initializeSubtitles();
//     _initializeAmounts();
//     _fetchUserData();
//   }

//   void _initializeSubtitles() {
//     _subtitles = [
//       "Total Available Balance",
//       "Daily Earnings",
//       "Referral Rewards",
//       "Peer-to-Peer Balance",
//       "Passive Income",
//     ];
//   }

//   void _initializeAmounts() {
//     _amounts = ["\$0", "\$0", "\$0", _formatP2PAmount(0), "\$0"];
//   }

//   // ── data fetching ─────────────────────────────────────────────────────────────

//   Future<void> _fetchUserData() async {
//     try {
//       final token = await ApiClient.getToken();
//       final userId = await ApiClient.getUserId();

//       if (token == null || userId == null) {
//         if (mounted) {
//           setState(() {
//             isLoading = false;
//             errorMessage = 'Authentication required';
//           });
//         }
//         return;
//       }

//       final result = await TransactionService.fetchUserDetails(
//         userId: userId,
//         token: token,
//       );

//       if (!mounted) return;

//       if (result['success']) {
//         final data = result['data'] is Map<String, dynamic>
//             ? result['data'] as Map<String, dynamic>
//             : <String, dynamic>{};
//         final user = data['user'] is Map<String, dynamic>
//             ? data['user'] as Map<String, dynamic>
//             : data;
//         final coins = user['apexCoins'] ?? user['wallet'] ?? 0;
//         final balance = user['accountBalance'] ?? user['mainWallet'] ?? 0;
//         final p2pBalance = user['p2pWallet'] ?? user['p2pWalletBalance'] ?? 0;
//         final profileUrl =
//             user['profilePictureUrl'] ?? user['profileImage'] ?? user['avatar'];

//         final totalBonus = RoiData.parseDouble(
//           user['totalBonusEarned'] ?? user['bonusEarned'],
//         );
//         final totalProfitShare = RoiData.parseDouble(
//           user['totalProfitShareEarned'] ?? user['profitShareEarned'],
//         );

//         final roiDataMap = user['roiData'] is Map<String, dynamic>
//             ? user['roiData'] as Map<String, dynamic>
//             : user['roi'] is Map<String, dynamic>
//             ? user['roi'] as Map<String, dynamic>
//             : null;
//         final roiData = roiDataMap != null
//             ? RoiData.fromJson(roiDataMap)
//             : null;
//         final currentRate =
//             roiData?.currentRoiRate ??
//             RoiData.parseDouble(user['currentRoiRate'] ?? user['roiRate']);
//         final totalClaimable =
//             roiData?.totalClaimableAmount ??
//             RoiData.parseDouble(
//               user['totalClaimableAmount'] ?? user['claimableRoiAmount'],
//             );

//         try {
//           await _fetchUnclaimedCounts(token).timeout(
//             const Duration(seconds: 15),
//             onTimeout: () {
//               print('Unclaimed counts fetch timed out');
//             },
//           );
//         } catch (e) {
//           print('Error fetching unclaimed counts: $e');
//         }

//         // Fetch recent activities
//         try {
//           await _fetchRecentActivities(
//             token,
//           ).timeout(const Duration(seconds: 10), onTimeout: () {});
//         } catch (e) {
//           print('Error fetching activities: $e');
//         }

//         if (!mounted) return;

//         setState(() {
//           apexCoins = coins;
//           accountBalance = balance;
//           p2pWalletBalance = p2pBalance;
//           profilePictureUrl = profileUrl;
//           totalBonusEarned = totalBonus;
//           totalProfitShareEarned = totalProfitShare;
//           _amounts[0] =
//               '\$${balance is double ? balance.toStringAsFixed(2) : balance.toString()}';
//           _amounts[1] = '\$${totalClaimable.toStringAsFixed(2)}';
//           _amounts[2] = '\$${totalUnclaimedBonus.toStringAsFixed(2)}';
//           _amounts[3] = _formatP2PAmount(p2pWalletBalance);
//           _amounts[4] = '\$${totalUnclaimedProfitShare.toStringAsFixed(2)}';
//           roiIsActive = currentRate > 0;
//           roiRate = currentRate;
//           if (totalClaimable > 0) {
//             _subtitles[1] = 'Claimable: \$${totalClaimable.toStringAsFixed(2)}';
//           } else {
//             _subtitles[1] = 'No claimable ROI';
//           }
//         });
//       } else {
//         if (!mounted) return;
//         setState(() {
//           errorMessage = result['message'] ?? 'Failed to load wallet';
//         });
//         _showErrorSnackBar(errorMessage ?? 'Failed to load wallet');
//       }
//     } catch (e) {
//       print('Error fetching user data: $e');
//       if (mounted) {
//         setState(() {
//           errorMessage = 'Network error occurred';
//         });
//         _showErrorSnackBar('Failed to load wallet data: ${e.toString()}');
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           isLoading = false;
//         });
//       }
//     }
//   }

//   Future<void> _fetchUnclaimedCounts(String token) async {
//     try {
//       final unclaimedResult =
//           await TransactionService.fetchUnclaimedBonuses(token: token).timeout(
//             const Duration(seconds: 8),
//             onTimeout: () => {'success': false, 'data': null},
//           );
//       if (unclaimedResult['success'] && unclaimedResult['data'] != null) {
//         final unclaimed = unclaimedResult['data'];
//         totalUnclaimedBonus =
//             num.tryParse((unclaimed['totalUnclaimedAmount'] ?? 0).toString()) ??
//             0;
//         unclaimedBonusCount =
//             int.tryParse((unclaimed['unclaimedCount'] ?? 0).toString()) ?? 0;
//       }

//       final unclaimedProfitResult =
//           await TransactionService.fetchAvailableDownchainProfitShares(
//             token: token,
//           ).timeout(
//             const Duration(seconds: 8),
//             onTimeout: () => {'success': false, 'data': null},
//           );
//       if (unclaimedProfitResult['success'] &&
//           unclaimedProfitResult['data'] != null) {
//         final unclaimedProfit = unclaimedProfitResult['data'];
//         totalUnclaimedProfitShare =
//             num.tryParse((unclaimedProfit['totalClaimable'] ?? 0).toString()) ??
//             0;
//         unclaimedProfitShareCount =
//             int.tryParse(
//               (unclaimedProfit['downchainUsersCount'] ?? 0).toString(),
//             ) ??
//             0;
//       }
//     } catch (e) {
//       print('Error fetching unclaimed counts: $e');
//       totalUnclaimedBonus = 0;
//       unclaimedBonusCount = 0;
//       totalUnclaimedProfitShare = 0;
//       unclaimedProfitShareCount = 0;
//     }
//   }

//   Future<void> _fetchRecentActivities(String token) async {
//     try {
//       final result =
//           await TransactionService.fetchRecentTransactions(
//             token: token,
//           ).timeout(
//             const Duration(seconds: 10),
//             onTimeout: () => {'success': false, 'data': null},
//           );

//       if (result['success'] == true && result['data'] != null) {
//         final data = result['data'];
//         final List<Map<String, dynamic>> activities = [];

//         void addItems(
//           String key,
//           String title,
//           bool credit,
//           String type, {
//           String? amountKey2,
//         }) {
//           final list = (data[key] as List?) ?? [];
//           for (var item in list) {
//             activities.add({
//               'title': title,
//               'amount':
//                   item['amount'] ??
//                   (amountKey2 != null ? item[amountKey2] : null) ??
//                   0,
//               'credit': credit,
//               'date': item['createdAt'] ?? item['claimedAt'] ?? '',
//               'type': type,
//             });
//           }
//         }

//         addItems(
//           'roiClaims',
//           'ROI Claimed',
//           true,
//           'roi',
//           amountKey2: 'claimedAmount',
//         );
//         addItems('withdrawals', 'External Withdrawal', false, 'withdrawal');
//         addItems('deposits', 'Deposit', true, 'deposit');
//         addItems(
//           'bonuses',
//           'Affiliate Bonus',
//           true,
//           'bonus',
//           amountKey2: 'bonusAmount',
//         );
//         addItems('p2pSent', 'P2P Transfer Sent', false, 'p2p_sent');
//         addItems('p2pReceived', 'P2P Transfer Received', true, 'p2p_received');
//         addItems(
//           'profitShares',
//           'Profit Share',
//           true,
//           'profit_share',
//           amountKey2: 'shareAmount',
//         );

//         activities.sort((a, b) {
//           final dateA = DateTime.tryParse(a['date'].toString()) ?? DateTime(0);
//           final dateB = DateTime.tryParse(b['date'].toString()) ?? DateTime(0);
//           return dateB.compareTo(dateA);
//         });

//         if (mounted) {
//           setState(() {
//             _recentActivities = activities.take(10).toList();
//           });
//         }
//       }
//     } catch (e) {
//       print('Error fetching recent activities: $e');
//     }
//   }

//   // ── helpers ───────────────────────────────────────────────────────────────────

//   String _formatP2PAmount(num value) {
//     final formatted = value is double
//         ? value.toStringAsFixed(2)
//         : num.tryParse(value.toString())?.toStringAsFixed(2) ?? '0.00';
//     return '$formatted ';
//   }

//   String _formatActivityDate(String raw) {
//     if (raw.isEmpty) return DateTime.now().toString().split(' ')[0];
//     final parsed = DateTime.tryParse(raw);
//     if (parsed == null) return raw;
//     final diff = DateTime.now().difference(parsed);
//     if (diff.inMinutes < 1) return 'Just now';
//     if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
//     if (diff.inHours < 24) return '${diff.inHours}h ago';
//     if (diff.inDays == 1) return 'Yesterday';
//     return parsed.toString().split(' ')[0];
//   }

//   IconData _iconForType(String type) {
//     switch (type) {
//       case 'roi':
//         return Icons.trending_up;
//       case 'withdrawal':
//         return Icons.arrow_upward;
//       case 'deposit':
//         return Icons.arrow_downward;
//       case 'bonus':
//         return Icons.card_giftcard_outlined;
//       case 'p2p_sent':
//         return Icons.send_outlined;
//       case 'p2p_received':
//         return Icons.call_received_outlined;
//       case 'profit_share':
//         return Icons.pie_chart_outline;
//       default:
//         return Icons.swap_horiz;
//     }
//   }

//   void _showErrorSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: AppColors.error,
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }

//   void _showInfoSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: AppColors.success,
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }

//   // ── claim handlers ────────────────────────────────────────────────────────────

//   Future<void> _handleClaimTap() async {
//     try {
//       final token = await ApiClient.getToken();
//       if (token == null) {
//         _showErrorSnackBar('Authentication required');
//         return;
//       }
//       if (mounted) setState(() => isLoading = true);

//       final result = await TransactionService.claimDailyProfits(token: token);
//       if (!mounted) return;

//       if (result['success']) {
//         final data = result['data'] ?? {};
//         final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;
//         await _fetchUserData();
//         if (!mounted) return;
//         _showInfoSnackBar(
//           'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
//         );
//       } else {
//         setState(() => isLoading = false);
//         _showErrorSnackBar(result['message'] ?? 'Failed to claim profits');
//       }
//     } catch (e) {
//       if (mounted) {
//         setState(() => isLoading = false);
//         _showErrorSnackBar('Failed to claim profits');
//       }
//     }
//   }

//   Future<void> _handleClaimBonusTap() async {
//     try {
//       final token = await ApiClient.getToken();
//       if (token == null) {
//         _showErrorSnackBar('Authentication required');
//         return;
//       }
//       if (unclaimedBonusCount == 0) {
//         _showInfoSnackBar('No unclaimed bonuses to claim');
//         return;
//       }
//       if (mounted) setState(() => isLoading = true);

//       final result = await TransactionService.claimBonuses(token: token);
//       if (!mounted) return;

//       if (result['success']) {
//         final data = result['data'] ?? {};
//         final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;
//         final newP2PWallet = data['newP2PWallet'] ?? p2pWalletBalance;
//         final newAccountBalance = data['newAccountBalance'] ?? accountBalance;
//         setState(() {
//           p2pWalletBalance = newP2PWallet;
//           accountBalance = newAccountBalance;
//           _amounts[0] =
//               '\$${newAccountBalance is double ? newAccountBalance.toStringAsFixed(2) : newAccountBalance.toString()}';
//           _amounts[2] = '\$0.00';
//           _amounts[3] = _formatP2PAmount(p2pWalletBalance);
//           totalUnclaimedBonus = 0;
//           unclaimedBonusCount = 0;
//           _subtitles[2] = 'No unclaimed bonuses';
//           isLoading = false;
//         });
//         _showInfoSnackBar(
//           'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
//         );
//       } else {
//         setState(() => isLoading = false);
//         _showErrorSnackBar(result['message'] ?? 'Failed to claim bonuses');
//       }
//     } catch (e) {
//       if (mounted) {
//         setState(() => isLoading = false);
//         _showErrorSnackBar('Failed to claim bonuses');
//       }
//     }
//   }

//   Future<void> _handleClaimProfitShareTap() async {
//     try {
//       final token = await ApiClient.getToken();
//       if (token == null) {
//         _showErrorSnackBar('Authentication required');
//         return;
//       }
//       if (unclaimedProfitShareCount == 0) {
//         _showInfoSnackBar('No unclaimed Staking shares to claim');
//         return;
//       }
//       if (mounted) setState(() => isLoading = true);

//       final result = await TransactionService.claimProfitShares(token: token);
//       if (!mounted) return;

//       if (result['success']) {
//         final data = result['data'] ?? {};
//         final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;
//         final newP2PWallet = data['newP2PWallet'] ?? p2pWalletBalance;
//         final newAccountBalance = data['newAccountBalance'] ?? accountBalance;
//         setState(() {
//           p2pWalletBalance = newP2PWallet;
//           accountBalance = newAccountBalance;
//           _amounts[0] =
//               '\$${newAccountBalance is double ? newAccountBalance.toStringAsFixed(2) : newAccountBalance.toString()}';
//           _amounts[4] = '\$0.00';
//           _amounts[3] = _formatP2PAmount(p2pWalletBalance);
//           totalUnclaimedProfitShare = 0;
//           unclaimedProfitShareCount = 0;
//           _subtitles[4] = 'No unclaimed Staking shares';
//           isLoading = false;
//         });
//         _showInfoSnackBar(
//           'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
//         );
//       } else {
//         setState(() => isLoading = false);
//         _showErrorSnackBar(
//           result['message'] ?? 'Failed to claim Staking shares',
//         );
//       }
//     } catch (e) {
//       if (mounted) {
//         setState(() => isLoading = false);
//         _showErrorSnackBar('Failed to claim Staking shares');
//       }
//     }
//   }

//   // ── build ─────────────────────────────────────────────────────────────────────

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return Scaffold(
//         backgroundColor: AppColors.backgroundDark,
//         appBar: Coustomappbar(profilePictureUrl: profilePictureUrl),
//         body: const Center(
//           child: CircularProgressIndicator(
//             valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       appBar: Coustomappbar(
//         profilePictureUrl: profilePictureUrl,
//         title: 'Home Screen',
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _walletCarousel(),
//             const SizedBox(height: 12),
//             _actions(),
//             const SizedBox(height: 20),
//             _sectionHeader(),
//             _activityList(),
//             const SizedBox(height: 100),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── wallet carousel ───────────────────────────────────────────────────────────

//   Widget _walletCarousel() {
//     return SizedBox(
//       height: 200,
//       child: PageView.builder(
//         controller: PageController(viewportFraction: 0.85),
//         itemCount: _titles.length,
//         onPageChanged: (index) => setState(() => selectedIndex = index),
//         itemBuilder: (context, index) {
//           final showClaim = index == 1 || index == 2 || index == 4;
//           final claimTap = index == 1
//               ? _handleClaimTap
//               : index == 2
//               ? _handleClaimBonusTap
//               : index == 4
//               ? _handleClaimProfitShareTap
//               : null;

//           return _walletCard(
//             title: _titles[index],
//             amount: _amounts[index],
//             subtitle: _subtitles[index],
//             isSelected: selectedIndex == index,
//             showClaimButton: showClaim,
//             onClaimTap: claimTap,
//             onCardTap: index == 2
//                 ? () => Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const BonusHistoryScreen(),
//                     ),
//                   )
//                 : index == 4
//                 ? () => Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const ProfitShareScreen(),
//                     ),
//                   )
//                 : index == 0
//                 ? () => Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const MainWalletHistoryScreen(),
//                     ),
//                   )
//                 : index == 3
//                 ? () => Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const P2PWalletHistoryScreen(),
//                     ),
//                   )
//                 : null,
//           );
//         },
//       ),
//     );
//   }

//   Widget _glassClaimButton(VoidCallback? onClaimTap) {
//     return GestureDetector(
//       onTap: onClaimTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(
//           color: AppColors.primaryYellow,
//           borderRadius: BorderRadius.circular(10),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.primaryYellow.withOpacity(0.3),
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: const Text(
//           'Claim',
//           style: TextStyle(
//             fontSize: 11,
//             fontWeight: FontWeight.w700,
//             color: AppColors.black,
//             letterSpacing: 0.5,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _walletCard({
//     required String title,
//     required String amount,
//     required String subtitle,
//     required bool isSelected,
//     bool showClaimButton = false,
//     VoidCallback? onClaimTap,
//     VoidCallback? onCardTap,
//   }) {
//     return GestureDetector(
//       onTap: onCardTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 350),
//         curve: Curves.easeInOutCubicEmphasized,
//         margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//         transform: Matrix4.identity()..scale(isSelected ? 1.03 : 0.97),
//         height: 180,
//         child: Stack(
//           children: [
//             Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(24),
//                 color: isSelected ? null : AppColors.surface2,
//                 gradient: isSelected
//                     ? const LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [
//                           AppColors.primaryYellow,
//                           AppColors.lightYellow,
//                           AppColors.primaryYellow,
//                         ],
//                       )
//                     : null,
//                 border: Border.all(
//                   color: isSelected
//                       ? AppColors.primaryYellow.withOpacity(0.5)
//                       : AppColors.textSecondary.withOpacity(0.15),
//                   width: 1.5,
//                 ),
//                 boxShadow: isSelected
//                     ? [
//                         BoxShadow(
//                           color: AppColors.primaryYellow.withOpacity(0.25),
//                           blurRadius: 16,
//                           spreadRadius: 0,
//                           offset: const Offset(0, 8),
//                         ),
//                       ]
//                     : [],
//               ),
//             ),
//             if (isSelected)
//               Positioned.fill(
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(24),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       gradient: RadialGradient(
//                         center: const Alignment(-0.9, -0.95),
//                         radius: 0.9,
//                         colors: [
//                           Colors.white.withOpacity(0.25),
//                           Colors.white.withOpacity(0.12),
//                           Colors.white.withOpacity(0.04),
//                           Colors.transparent,
//                         ],
//                         stops: const [0.0, 0.25, 0.55, 1.0],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             Padding(
//               padding: const EdgeInsets.all(22),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title.toUpperCase(),
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 2.2,
//                       color: isSelected ? AppColors.black : Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   Text(
//                     amount,
//                     style: TextStyle(
//                       fontSize: 42,
//                       fontWeight: FontWeight.w700,
//                       height: 1.1,
//                       color: isSelected ? AppColors.black : Colors.white,
//                     ),
//                   ),
//                   const Spacer(),
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Expanded(
//                         child: Text(
//                           subtitle,
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: isSelected
//                                 ? AppColors.black.withOpacity(0.75)
//                                 : Colors.white.withOpacity(0.90),
//                           ),
//                         ),
//                       ),
//                       if (showClaimButton) _glassClaimButton(onClaimTap),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── actions row ───────────────────────────────────────────────────────────────

//   Widget _actions() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _ActionItem(
//             icon: Icons.arrow_downward,
//             label: "Deposit",
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) => const TransactionDetailsScreen(),
//               ),
//             ),
//           ),
//           _ActionItem(
//             icon: Icons.arrow_upward,
//             label: "Withdraw",
//             onTap: () => Navigator.pushNamed(context, '/withdraw'),
//           ),
//           _ActionItem(
//             icon: Icons.sync_alt,
//             label: "Transfer",
//             onTap: () => Navigator.pushNamed(context, '/p2p'),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── recent activity ───────────────────────────────────────────────────────────

//   Widget _sectionHeader() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 4,
//                 height: 24,
//                 decoration: BoxDecoration(
//                   color: AppColors.primaryYellow,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               const Text(
//                 "Recent Activity",
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//             ],
//           ),
//           const Text(
//             "SEE ALL",
//             style: TextStyle(
//               color: AppColors.primaryYellow,
//               fontSize: 12,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 1,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _activityList() {
//     if (_recentActivities.isEmpty) {
//       // Placeholder while loading or no data yet
//       return Column(
//         children: [
//           _activityItem("ROI Distribution", "+\$0", true),
//           const SizedBox(height: 12),
//           _activityItem("External Withdrawal", "-\$0", false),
//           const SizedBox(height: 12),
//           _activityItem("Affiliate Bonus", "+\$0", true),
//         ],
//       );
//     }

//     return Column(
//       children: _recentActivities.asMap().entries.map((entry) {
//         final i = entry.key;
//         final activity = entry.value;

//         final bool credit = activity['credit'] as bool? ?? true;
//         final num rawAmount = activity['amount'] is num
//             ? activity['amount'] as num
//             : num.tryParse(activity['amount'].toString()) ?? 0;
//         final String formattedAmount =
//             '${credit ? '+' : '-'}\$${rawAmount.toStringAsFixed(2)}';
//         final String title = activity['title'] as String? ?? 'Transaction';
//         final String displayDate = _formatActivityDate(
//           activity['date'].toString(),
//         );
//         final String type = activity['type'] as String? ?? '';

//         return Column(
//           children: [
//             _activityItem(
//               title,
//               formattedAmount,
//               credit,
//               date: displayDate,
//               type: type,
//             ),
//             if (i < _recentActivities.length - 1) const SizedBox(height: 12),
//           ],
//         );
//       }).toList(),
//     );
//   }

//   Widget _activityItem(
//     String title,
//     String amount,
//     bool credit, {
//     String? date,
//     String type = '',
//   }) {
//     final itemColor = credit ? AppColors.success : AppColors.error;
//     final displayDate = date ?? DateTime.now().toString().split(' ')[0];

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Container(
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: AppColors.surface2,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: itemColor.withOpacity(0.15), width: 1),
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 44,
//               height: 44,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: itemColor.withOpacity(0.15),
//                 border: Border.all(
//                   color: itemColor.withOpacity(0.25),
//                   width: 0.5,
//                 ),
//               ),
//               child: Center(
//                 child: Icon(
//                   type.isNotEmpty
//                       ? _iconForType(type)
//                       : (credit ? Icons.add : Icons.remove),
//                   color: itemColor,
//                   size: 20,
//                 ),
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.w700,
//                       color: AppColors.textPrimary,
//                       fontSize: 13,
//                       letterSpacing: 0.2,
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     displayDate,
//                     style: const TextStyle(
//                       fontSize: 11,
//                       color: AppColors.textSecondary,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Text(
//               amount,
//               style: TextStyle(
//                 color: itemColor,
//                 fontWeight: FontWeight.w800,
//                 fontSize: 13,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ── action item widget ────────────────────────────────────────────────────────

// class _ActionItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final VoidCallback? onTap;

//   const _ActionItem({required this.icon, required this.label, this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Container(
//             width: 52,
//             height: 52,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: AppColors.primaryYellow.withOpacity(0.15),
//               border: Border.all(
//                 color: AppColors.primaryYellow.withOpacity(0.3),
//                 width: 1,
//               ),
//             ),
//             child: Center(child: Icon(icon, color: AppColors.primaryYellow)),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 12,
//               color: AppColors.textSecondary,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'dart:ui';
import 'package:apex_investment_project/Ui/screen/bonus_history_screen.dart';
import 'package:apex_investment_project/Ui/screen/transaction/transaction_details_screen.dart';
import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';

import 'package:apex_investment_project/Ui/screen/main_wallet_history_screen.dart';
import 'package:apex_investment_project/Ui/screen/p2p_wallet_history_screen.dart';
import 'package:apex_investment_project/Ui/screen/profit_share_screen.dart';
import 'package:flutter/material.dart';
import 'package:apex_investment_project/services/transaction_service.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/models/roi_data.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ── wallet state ──────────────────────────────────────────────────────────────
  int selectedIndex = 0;
  double roiRate = 0.0;
  bool roiIsActive = false;
  bool isLoading = true;
  String? errorMessage;
  num apexCoins = 0;
  num accountBalance = 0;
  String? profilePictureUrl;
  num totalBonusEarned = 0;
  num totalProfitShareEarned = 0;
  num totalUnclaimedBonus = 0;
  int unclaimedBonusCount = 0;
  num totalUnclaimedProfitShare = 0;
  int unclaimedProfitShareCount = 0;
  num p2pWalletBalance = 0;

  // ── activity state ────────────────────────────────────────────────────────────
  List<Map<String, dynamic>> _recentActivities = [];

  final List<String> _titles = [
    "Main Wallet",
    "ROI Wallet",
    "Bonus Wallet",
    "P2P Wallet",
    "Profit Share",
  ];

  late List<String> _amounts;
  late List<String> _subtitles;

  // ── lifecycle ─────────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _initializeSubtitles();
    _initializeAmounts();
    _fetchUserData();
  }

  void _initializeSubtitles() {
    _subtitles = [
      "Total Available Balance",
      "Daily Earnings",
      "Referral Rewards",
      "Peer-to-Peer Balance",
      "Passive Income",
    ];
  }

  void _initializeAmounts() {
    _amounts = ["\$0", "\$0", "\$0", _formatP2PAmount(0), "\$0"];
  }

  Future<void> _fetchRecentActivities(String token) async {
    try {
      final result =
          await TransactionService.fetchRecentTransactions(
            token: token,
          ).timeout(
            const Duration(seconds: 10),
            onTimeout: () => {'success': false, 'data': null},
          );

      if (result['success'] != true || result['data'] == null) return;

      final data = result['data'] as Map<String, dynamic>;
      final List<Map<String, dynamic>> activities = [];
      // ── DEPOSITS (from wallet history) ────────────────────────────────────────
      final deposits = (data['deposits'] as List?) ?? [];
      for (var item in deposits) {
        if (item is! Map<String, dynamic>) continue;
        final desc = (item['description'] ?? 'Deposit').toString();
        final date = (item['happenedAt'] ?? item['createdAt'] ?? '').toString();
        final amount = item['amount'] ?? 0;
        activities.add({
          'title': desc.isNotEmpty ? desc : 'Deposit',
          'amount': amount,
          'credit': true,
          'date': date,
          'type': 'deposit',
        });
      }

      // ── WITHDRAWALS (from wallet history) ─────────────────────────────────────
      final withdrawals = (data['withdrawals'] as List?) ?? [];
      for (var item in withdrawals) {
        if (item is! Map<String, dynamic>) continue;
        final desc = (item['description'] ?? 'Withdrawal').toString();
        final date = (item['happenedAt'] ?? item['createdAt'] ?? '').toString();
        final amount = item['amount'] ?? 0;
        activities.add({
          'title': desc.isNotEmpty ? desc : 'Withdrawal',
          'amount': amount,
          'credit': false,
          'date': date,
          'type': 'withdrawal',
        });
      }

      // ── P2P SENT (from wallet history) ────────────────────────────────────────
      final p2pSent = (data['p2pSent'] as List?) ?? [];
      for (var item in p2pSent) {
        if (item is! Map<String, dynamic>) continue;
        final desc = (item['description'] ?? 'P2P Transfer Sent').toString();
        final date = (item['happenedAt'] ?? item['createdAt'] ?? '').toString();
        activities.add({
          'title': desc.isNotEmpty ? desc : 'P2P Transfer Sent',
          'amount': item['amount'] ?? 0,
          'credit': false,
          'date': date,
          'type': 'p2p_sent',
        });
      }

      // ── P2P RECEIVED (from wallet history) ────────────────────────────────────
      final p2pReceived = (data['p2pReceived'] as List?) ?? [];
      for (var item in p2pReceived) {
        if (item is! Map<String, dynamic>) continue;
        final desc = (item['description'] ?? 'P2P Transfer Received')
            .toString();
        final date = (item['happenedAt'] ?? item['createdAt'] ?? '').toString();
        activities.add({
          'title': desc.isNotEmpty ? desc : 'P2P Transfer Received',
          'amount': item['amount'] ?? 0,
          'credit': true,
          'date': date,
          'type': 'p2p_received',
        });
      }
      // ── BONUSES: each item = one referral user, transactions nested inside ──
      final bonuses = (data['bonuses'] as List?) ?? [];
      for (var group in bonuses) {
        if (group is! Map<String, dynamic>) continue;

        final fromUser = group['fromUserId'];
        final fromName = (fromUser is Map)
            ? (fromUser['fullName'] ?? 'Team Member').toString()
            : 'Team Member';

        final txList = (group['transactions'] as List?) ?? [];
        for (var tx in txList) {
          if (tx is! Map<String, dynamic>) continue;
          final level = tx['level'] ?? 1;
          final bonusAmount = tx['bonusAmount'] ?? tx['amount'] ?? 0;
          final claimedAt = tx['claimedAt'] ?? tx['createdAt'] ?? '';

          activities.add({
            'title': 'Bonus • Lv$level • $fromName',
            'amount': bonusAmount,
            'credit': true,
            'date': claimedAt.toString(),
            'type': 'bonus',
          });
        }
      }

      // ── PROFIT SHARES: same nested structure ─────────────────────────────────
      final profitShares = (data['profitShares'] as List?) ?? [];
      for (var group in profitShares) {
        if (group is! Map<String, dynamic>) continue;

        final fromUser = group['fromUserId'];
        final fromName = (fromUser is Map)
            ? (fromUser['fullName'] ?? 'Team Member').toString()
            : 'Team Member';

        final txList = (group['transactions'] as List?) ?? [];
        for (var tx in txList) {
          if (tx is! Map<String, dynamic>) continue;
          final level = tx['level'] ?? 1;
          final shareAmount = tx['shareAmount'] ?? tx['amount'] ?? 0;
          final claimedAt =
              tx['claimedAt'] ?? tx['claimDate'] ?? tx['createdAt'] ?? '';

          activities.add({
            'title': 'Profit Share • Lv$level • $fromName',
            'amount': shareAmount,
            'credit': true,
            'date': claimedAt.toString(),
            'type': 'profit_share',
          });
        }
      }

      // ── DEPOSITS ──────────────────────────────────────────────────────────────
      // final deposits = (data['deposits'] as List?) ?? [];
      // for (var item in deposits) {
      //   if (item is! Map<String, dynamic>) continue;
      //   activities.add({
      //     'title': 'Deposit',
      //     'amount': item['amount'] ?? 0,
      //     'credit': true,
      //     'date': (item['createdAt'] ?? '').toString(),
      //     'type': 'deposit',
      //   });
      // }

      // // ── WITHDRAWALS ───────────────────────────────────────────────────────────
      // final withdrawals = (data['withdrawals'] as List?) ?? [];
      // for (var item in withdrawals) {
      //   if (item is! Map<String, dynamic>) continue;
      //   activities.add({
      //     'title': 'Withdrawal',
      //     'amount': item['amount'] ?? 0,
      //     'credit': false,
      //     'date': (item['createdAt'] ?? '').toString(),
      //     'type': 'withdrawal',
      //   });
      // }

      // // ── P2P SENT ──────────────────────────────────────────────────────────────
      // final p2pSent = (data['p2pSent'] as List?) ?? [];
      // for (var item in p2pSent) {
      //   if (item is! Map<String, dynamic>) continue;
      //   activities.add({
      //     'title': 'P2P Transfer Sent',
      //     'amount': item['amount'] ?? 0,
      //     'credit': false,
      //     'date': (item['createdAt'] ?? '').toString(),
      //     'type': 'p2p_sent',
      //   });
      // }

      // // ── P2P RECEIVED ──────────────────────────────────────────────────────────
      // final p2pReceived = (data['p2pReceived'] as List?) ?? [];
      // for (var item in p2pReceived) {
      //   if (item is! Map<String, dynamic>) continue;
      //   activities.add({
      //     'title': 'P2P Transfer Received',
      //     'amount': item['amount'] ?? 0,
      //     'credit': true,
      //     'date': (item['createdAt'] ?? '').toString(),
      //     'type': 'p2p_received',
      //   });
      // }

      // ── ROI CLAIMS ────────────────────────────────────────────────────────────
      final roiClaims = (data['roiClaims'] as List?) ?? [];
      for (var item in roiClaims) {
        if (item is! Map<String, dynamic>) continue;
        activities.add({
          'title': 'ROI Claimed',
          'amount': item['amount'] ?? item['claimedAmount'] ?? 0,
          'credit': true,
          'date': (item['createdAt'] ?? item['claimedAt'] ?? '').toString(),
          'type': 'roi',
        });
      }

      // ── Sort by date descending, take 10 ─────────────────────────────────────
      activities.sort((a, b) {
        final dateA = DateTime.tryParse(a['date']) ?? DateTime(0);
        final dateB = DateTime.tryParse(b['date']) ?? DateTime(0);
        return dateB.compareTo(dateA);
      });

      if (mounted) {
        setState(() {
          _recentActivities = activities.take(10).toList();
        });
      }
    } catch (e) {
      print('Error fetching recent activities: $e');
    }
  }
  // ── data fetching ─────────────────────────────────────────────────────────────

  Future<void> _fetchUserData() async {
    try {
      final token = await ApiClient.getToken();
      final userId = await ApiClient.getUserId();

      if (token == null || userId == null) {
        if (mounted) {
          setState(() {
            isLoading = false;
            errorMessage = 'Authentication required';
          });
        }
        return;
      }

      final result = await TransactionService.fetchUserDetails(
        userId: userId,
        token: token,
      );

      if (!mounted) return;

      if (result['success']) {
        final data = result['data'] is Map<String, dynamic>
            ? result['data'] as Map<String, dynamic>
            : <String, dynamic>{};
        final user = data['user'] is Map<String, dynamic>
            ? data['user'] as Map<String, dynamic>
            : data;
        final coins = user['apexCoins'] ?? user['wallet'] ?? 0;
        final balance = user['accountBalance'] ?? user['mainWallet'] ?? 0;
        final p2pBalance = user['p2pWallet'] ?? user['p2pWalletBalance'] ?? 0;
        final profileUrl =
            user['profilePictureUrl'] ?? user['profileImage'] ?? user['avatar'];

        final totalBonus = RoiData.parseDouble(
          user['totalBonusEarned'] ?? user['bonusEarned'],
        );
        final totalProfitShare = RoiData.parseDouble(
          user['totalProfitShareEarned'] ?? user['profitShareEarned'],
        );

        final roiDataMap = user['roiData'] is Map<String, dynamic>
            ? user['roiData'] as Map<String, dynamic>
            : user['roi'] is Map<String, dynamic>
            ? user['roi'] as Map<String, dynamic>
            : null;
        final roiData = roiDataMap != null
            ? RoiData.fromJson(roiDataMap)
            : null;
        final currentRate =
            roiData?.currentRoiRate ??
            RoiData.parseDouble(user['currentRoiRate'] ?? user['roiRate']);
        final totalClaimable =
            roiData?.totalClaimableAmount ??
            RoiData.parseDouble(
              user['totalClaimableAmount'] ?? user['claimableRoiAmount'],
            );

        try {
          await _fetchUnclaimedCounts(token).timeout(
            const Duration(seconds: 15),
            onTimeout: () {
              print('Unclaimed counts fetch timed out');
            },
          );
        } catch (e) {
          print('Error fetching unclaimed counts: $e');
        }

        // Fetch recent activities
        try {
          await _fetchRecentActivities(
            token,
          ).timeout(const Duration(seconds: 10), onTimeout: () {});
        } catch (e) {
          print('Error fetching activities: $e');
        }

        if (!mounted) return;

        setState(() {
          apexCoins = coins;
          accountBalance = balance;
          p2pWalletBalance = p2pBalance;
          profilePictureUrl = profileUrl;
          totalBonusEarned = totalBonus;
          totalProfitShareEarned = totalProfitShare;
          _amounts[0] =
              '\$${balance is double ? balance.toStringAsFixed(2) : balance.toString()}';
          _amounts[1] = '\$${totalClaimable.toStringAsFixed(2)}';
          _amounts[2] = '\$${totalUnclaimedBonus.toStringAsFixed(2)}';
          _amounts[3] = _formatP2PAmount(p2pWalletBalance);
          _amounts[4] = '\$${totalUnclaimedProfitShare.toStringAsFixed(2)}';
          roiIsActive = currentRate > 0;
          roiRate = currentRate;
          if (totalClaimable > 0) {
            _subtitles[1] = 'Claimable: \$${totalClaimable.toStringAsFixed(2)}';
          } else {
            _subtitles[1] = 'No claimable ROI';
          }
        });
      } else {
        if (!mounted) return;
        setState(() {
          errorMessage = result['message'] ?? 'Failed to load wallet';
        });
        _showErrorSnackBar(errorMessage ?? 'Failed to load wallet');
      }
    } catch (e) {
      print('Error fetching user data: $e');
      if (mounted) {
        setState(() {
          errorMessage = 'Network error occurred';
        });
        _showErrorSnackBar('Failed to load wallet data: ${e.toString()}');
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> _fetchUnclaimedCounts(String token) async {
    try {
      final unclaimedResult =
          await TransactionService.fetchUnclaimedBonuses(token: token).timeout(
            const Duration(seconds: 8),
            onTimeout: () => {'success': false, 'data': null},
          );
      if (unclaimedResult['success'] && unclaimedResult['data'] != null) {
        final unclaimed = unclaimedResult['data'];
        totalUnclaimedBonus =
            num.tryParse((unclaimed['totalUnclaimedAmount'] ?? 0).toString()) ??
            0;
        unclaimedBonusCount =
            int.tryParse((unclaimed['unclaimedCount'] ?? 0).toString()) ?? 0;
      }

      final unclaimedProfitResult =
          await TransactionService.fetchAvailableDownchainProfitShares(
            token: token,
          ).timeout(
            const Duration(seconds: 8),
            onTimeout: () => {'success': false, 'data': null},
          );
      if (unclaimedProfitResult['success'] &&
          unclaimedProfitResult['data'] != null) {
        final unclaimedProfit = unclaimedProfitResult['data'];
        totalUnclaimedProfitShare =
            num.tryParse((unclaimedProfit['totalClaimable'] ?? 0).toString()) ??
            0;
        unclaimedProfitShareCount =
            int.tryParse(
              (unclaimedProfit['downchainUsersCount'] ?? 0).toString(),
            ) ??
            0;
      }
    } catch (e) {
      print('Error fetching unclaimed counts: $e');
      totalUnclaimedBonus = 0;
      unclaimedBonusCount = 0;
      totalUnclaimedProfitShare = 0;
      unclaimedProfitShareCount = 0;
    }
  }

  // Future<void> _fetchRecentActivities(String token) async {
  //   try {
  //     final result =
  //         await TransactionService.fetchRecentTransactions(
  //           token: token,
  //         ).timeout(
  //           const Duration(seconds: 10),
  //           onTimeout: () => {'success': false, 'data': null},
  //         );

  //     if (result['success'] == true && result['data'] != null) {
  //       final data = result['data'];
  //       final List<Map<String, dynamic>> activities = [];

  //       void addItems(
  //         String key,
  //         String title,
  //         bool credit,
  //         String type, {
  //         String? amountKey2,
  //       }) {
  //         final list = (data[key] as List?) ?? [];
  //         for (var item in list) {
  //           activities.add({
  //             'title': title,
  //             'amount':
  //                 item['amount'] ??
  //                 (amountKey2 != null ? item[amountKey2] : null) ??
  //                 0,
  //             'credit': credit,
  //             'date': item['createdAt'] ?? item['claimedAt'] ?? '',
  //             'type': type,
  //           });
  //         }
  //       }

  //       addItems(
  //         'roiClaims',
  //         'ROI Claimed',
  //         true,
  //         'roi',
  //         amountKey2: 'claimedAmount',
  //       );
  //       addItems('withdrawals', 'External Withdrawal', false, 'withdrawal');
  //       addItems('deposits', 'Deposit', true, 'deposit');
  //       addItems(
  //         'bonuses',
  //         'Affiliate Bonus',
  //         true,
  //         'bonus',
  //         amountKey2: 'bonusAmount',
  //       );
  //       addItems('p2pSent', 'P2P Transfer Sent', false, 'p2p_sent');
  //       addItems('p2pReceived', 'P2P Transfer Received', true, 'p2p_received');
  //       addItems(
  //         'profitShares',
  //         'Profit Share',
  //         true,
  //         'profit_share',
  //         amountKey2: 'shareAmount',
  //       );

  //       activities.sort((a, b) {
  //         final dateA = DateTime.tryParse(a['date'].toString()) ?? DateTime(0);
  //         final dateB = DateTime.tryParse(b['date'].toString()) ?? DateTime(0);
  //         return dateB.compareTo(dateA);
  //       });

  //       if (mounted) {
  //         setState(() {
  //           _recentActivities = activities.take(10).toList();
  //         });
  //       }
  //     }
  //   } catch (e) {
  //     print('Error fetching recent activities: $e');
  //   }
  // }

  // ── helpers ───────────────────────────────────────────────────────────────────

  String _formatP2PAmount(num value) {
    final formatted = value is double
        ? value.toStringAsFixed(2)
        : num.tryParse(value.toString())?.toStringAsFixed(2) ?? '0.00';
    return '$formatted ';
  }

  String _formatActivityDate(String raw) {
    if (raw.isEmpty) return DateTime.now().toString().split(' ')[0];
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) return raw;
    final diff = DateTime.now().difference(parsed);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    return parsed.toString().split(' ')[0];
  }

  IconData _iconForType(String type) {
    switch (type) {
      case 'roi':
        return Icons.trending_up;
      case 'withdrawal':
        return Icons.arrow_upward;
      case 'deposit':
        return Icons.arrow_downward;
      case 'bonus':
        return Icons.card_giftcard_outlined;
      case 'p2p_sent':
        return Icons.send_outlined;
      case 'p2p_received':
        return Icons.call_received_outlined;
      case 'profit_share':
        return Icons.pie_chart_outline;
      default:
        return Icons.swap_horiz;
    }
  }

  Color _colorForType(String type, bool credit) {
    switch (type) {
      case 'roi':
        return const Color(0xFF4FC3F7); // light blue
      case 'bonus':
        return const Color(0xFFFFB74D); // amber/orange
      case 'profit_share':
        return const Color(0xFFCE93D8); // purple
      case 'p2p_sent':
        return const Color(0xFFEF9A9A); // soft red
      case 'p2p_received':
        return const Color(0xFF80CBC4); // teal
      case 'deposit':
        return AppColors.success; // green (your existing)
      case 'withdrawal':
        return AppColors.error; // red (your existing)
      default:
        return credit ? AppColors.success : AppColors.error;
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showInfoSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ── claim handlers ────────────────────────────────────────────────────────────

  Future<void> _handleClaimTap() async {
    try {
      final token = await ApiClient.getToken();
      if (token == null) {
        _showErrorSnackBar('Authentication required');
        return;
      }
      if (mounted) setState(() => isLoading = true);

      final result = await TransactionService.claimDailyProfits(token: token);
      if (!mounted) return;

      if (result['success']) {
        final data = result['data'] ?? {};
        final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;
        await _fetchUserData();
        if (!mounted) return;
        _showInfoSnackBar(
          'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
        );
      } else {
        setState(() => isLoading = false);
        _showErrorSnackBar(result['message'] ?? 'Failed to claim profits');
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
        _showErrorSnackBar('Failed to claim profits');
      }
    }
  }

  Future<void> _handleClaimBonusTap() async {
    try {
      final token = await ApiClient.getToken();
      if (token == null) {
        _showErrorSnackBar('Authentication required');
        return;
      }
      if (unclaimedBonusCount == 0) {
        _showInfoSnackBar('No unclaimed bonuses to claim');
        return;
      }
      if (mounted) setState(() => isLoading = true);

      final result = await TransactionService.claimBonuses(token: token);
      if (!mounted) return;

      if (result['success']) {
        final data = result['data'] ?? {};
        final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;
        final newP2PWallet = data['newP2PWallet'] ?? p2pWalletBalance;
        final newAccountBalance = data['newAccountBalance'] ?? accountBalance;
        setState(() {
          p2pWalletBalance = newP2PWallet;
          accountBalance = newAccountBalance;
          _amounts[0] =
              '\$${newAccountBalance is double ? newAccountBalance.toStringAsFixed(2) : newAccountBalance.toString()}';
          _amounts[2] = '\$0.00';
          _amounts[3] = _formatP2PAmount(p2pWalletBalance);
          totalUnclaimedBonus = 0;
          unclaimedBonusCount = 0;
          _subtitles[2] = 'No unclaimed bonuses';
          isLoading = false;
        });
        _showInfoSnackBar(
          'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
        );
      } else {
        setState(() => isLoading = false);
        _showErrorSnackBar(result['message'] ?? 'Failed to claim bonuses');
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
        _showErrorSnackBar('Failed to claim bonuses');
      }
    }
  }

  Future<void> _handleClaimProfitShareTap() async {
    try {
      final token = await ApiClient.getToken();
      if (token == null) {
        _showErrorSnackBar('Authentication required');
        return;
      }
      if (unclaimedProfitShareCount == 0) {
        _showInfoSnackBar('No unclaimed Staking shares to claim');
        return;
      }
      if (mounted) setState(() => isLoading = true);

      final result = await TransactionService.claimProfitShares(token: token);
      if (!mounted) return;

      if (result['success']) {
        final data = result['data'] ?? {};
        final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;
        final newP2PWallet = data['newP2PWallet'] ?? p2pWalletBalance;
        final newAccountBalance = data['newAccountBalance'] ?? accountBalance;
        setState(() {
          p2pWalletBalance = newP2PWallet;
          accountBalance = newAccountBalance;
          _amounts[0] =
              '\$${newAccountBalance is double ? newAccountBalance.toStringAsFixed(2) : newAccountBalance.toString()}';
          _amounts[4] = '\$0.00';
          _amounts[3] = _formatP2PAmount(p2pWalletBalance);
          totalUnclaimedProfitShare = 0;
          unclaimedProfitShareCount = 0;
          _subtitles[4] = 'No unclaimed Staking shares';
          isLoading = false;
        });
        _showInfoSnackBar(
          'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
        );
      } else {
        setState(() => isLoading = false);
        _showErrorSnackBar(
          result['message'] ?? 'Failed to claim Staking shares',
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
        _showErrorSnackBar('Failed to claim Staking shares');
      }
    }
  }

  // ── build ─────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: AppColors.backgroundDark,
        appBar: Coustomappbar(profilePictureUrl: profilePictureUrl),
        body: const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: Coustomappbar(
        profilePictureUrl: profilePictureUrl,
        title: 'Home Screen',
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _walletCarousel(),
            const SizedBox(height: 12),
            _actions(),
            const SizedBox(height: 20),
            _sectionHeader(),
            _activityList(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  // ── wallet carousel ───────────────────────────────────────────────────────────

  Widget _walletCarousel() {
    return SizedBox(
      height: 200,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.85),
        itemCount: _titles.length,
        onPageChanged: (index) => setState(() => selectedIndex = index),
        itemBuilder: (context, index) {
          final showClaim = index == 1 || index == 2 || index == 4;
          final claimTap = index == 1
              ? _handleClaimTap
              : index == 2
              ? _handleClaimBonusTap
              : index == 4
              ? _handleClaimProfitShareTap
              : null;

          return _walletCard(
            title: _titles[index],
            amount: _amounts[index],
            subtitle: _subtitles[index],
            isSelected: selectedIndex == index,
            showClaimButton: showClaim,
            onClaimTap: claimTap,
            onCardTap: index == 2
                ? () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const BonusHistoryScreen(),
                    ),
                  )
                : index == 4
                ? () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfitShareScreen(),
                    ),
                  )
                : index == 0
                ? () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MainWalletHistoryScreen(),
                    ),
                  )
                : index == 3
                ? () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const P2PWalletHistoryScreen(),
                    ),
                  )
                : null,
          );
        },
      ),
    );
  }

  Widget _glassClaimButton(VoidCallback? onClaimTap) {
    return GestureDetector(
      onTap: onClaimTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.primaryYellow,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryYellow.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Text(
          'Claim',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.black,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  Widget _walletCard({
    required String title,
    required String amount,
    required String subtitle,
    required bool isSelected,
    bool showClaimButton = false,
    VoidCallback? onClaimTap,
    VoidCallback? onCardTap,
  }) {
    return GestureDetector(
      onTap: onCardTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOutCubicEmphasized,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        transform: Matrix4.identity()..scale(isSelected ? 1.03 : 0.97),
        height: 180,
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: isSelected ? null : AppColors.surface2,
                gradient: isSelected
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primaryYellow,
                          AppColors.lightYellow,
                          AppColors.primaryYellow,
                        ],
                      )
                    : null,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryYellow.withOpacity(0.5)
                      : AppColors.textSecondary.withOpacity(0.15),
                  width: 1.5,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.primaryYellow.withOpacity(0.25),
                          blurRadius: 16,
                          spreadRadius: 0,
                          offset: const Offset(0, 8),
                        ),
                      ]
                    : [],
              ),
            ),
            if (isSelected)
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(-0.9, -0.95),
                        radius: 0.9,
                        colors: [
                          Colors.white.withOpacity(0.25),
                          Colors.white.withOpacity(0.12),
                          Colors.white.withOpacity(0.04),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.25, 0.55, 1.0],
                      ),
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.toUpperCase(),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2.2,
                      color: isSelected ? AppColors.black : Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    amount,
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                      color: isSelected ? AppColors.black : Colors.white,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 14,
                            color: isSelected
                                ? AppColors.black.withOpacity(0.75)
                                : Colors.white.withOpacity(0.90),
                          ),
                        ),
                      ),
                      if (showClaimButton) _glassClaimButton(onClaimTap),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── actions row ───────────────────────────────────────────────────────────────

  Widget _actions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ActionItem(
            icon: Icons.arrow_downward,
            label: "Deposit",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const TransactionDetailsScreen(),
              ),
            ),
          ),
          _ActionItem(
            icon: Icons.arrow_upward,
            label: "Withdraw",
            onTap: () => Navigator.pushNamed(context, '/withdraw'),
          ),
          _ActionItem(
            icon: Icons.sync_alt,
            label: "Transfer",
            onTap: () => Navigator.pushNamed(context, '/p2p'),
          ),
        ],
      ),
    );
  }

  // ── recent activity ───────────────────────────────────────────────────────────

  Widget _sectionHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColors.primaryYellow,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                "Recent Activity",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _activityList() {
    if (_recentActivities.isEmpty) {
      // Placeholder while loading or no data yet
      return Column(
        children: [
          _activityItem("ROI Distribution", "+\$0", true),
          const SizedBox(height: 12),
          _activityItem("External Withdrawal", "-\$0", false),
          const SizedBox(height: 12),
          _activityItem("Affiliate Bonus", "+\$0", true),
        ],
      );
    }

    return Column(
      children: _recentActivities.asMap().entries.map((entry) {
        final i = entry.key;
        final activity = entry.value;

        final bool credit = activity['credit'] as bool? ?? true;
        final num rawAmount = activity['amount'] is num
            ? activity['amount'] as num
            : num.tryParse(activity['amount'].toString()) ?? 0;
        final String formattedAmount =
            '${credit ? '+' : '-'}\$${rawAmount.toStringAsFixed(2)}';
        final String title = activity['title'] as String? ?? 'Transaction';
        final String displayDate = _formatActivityDate(
          activity['date'].toString(),
        );
        final String type = activity['type'] as String? ?? '';

        return Column(
          children: [
            _activityItem(
              title,
              formattedAmount,
              credit,
              date: displayDate,
              type: type,
            ),
            if (i < _recentActivities.length - 1) const SizedBox(height: 12),
          ],
        );
      }).toList(),
    );
  }

  Widget _activityItem(
    String title,
    String amount,
    bool credit, {
    String? date,
    String type = '',
  }) {
    final itemColor = _colorForType(type, credit);
    final displayDate = date ?? DateTime.now().toString().split(' ')[0];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: itemColor.withOpacity(0.15), width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: itemColor.withOpacity(0.15),
                border: Border.all(
                  color: itemColor.withOpacity(0.25),
                  width: 0.5,
                ),
              ),
              child: Center(
                child: Icon(
                  type.isNotEmpty
                      ? _iconForType(type)
                      : (credit ? Icons.add : Icons.remove),
                  color: itemColor,
                  size: 20,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      fontSize: 13,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    displayDate,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              amount,
              style: TextStyle(
                color: itemColor,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── action item widget ────────────────────────────────────────────────────────

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _ActionItem({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryYellow.withOpacity(0.15),
              border: Border.all(
                color: AppColors.primaryYellow.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Center(child: Icon(icon, color: AppColors.primaryYellow)),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

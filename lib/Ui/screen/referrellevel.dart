// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:provider/provider.dart';
// import 'package:apex_investment_project/viewmodels/profile_view_model.dart';
// import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:apex_investment_project/services/transaction_service.dart';
// import 'package:url_launcher/url_launcher.dart';

// class ReferralLevelsScreen extends StatefulWidget {
//   const ReferralLevelsScreen({super.key});

//   @override
//   State<ReferralLevelsScreen> createState() => _ReferralLevelsScreenState();
// }

// class _ReferralLevelsScreenState extends State<ReferralLevelsScreen> {
//   // Referral Users Data
//   List<Map<String, dynamic>> _referralUsers = [];
//   bool _isReferralLoading = false;
//   // ignore: unused_field
//   String? _referralError;
//   String _lastReferralKey = '';
//   int _selectedLevel = 1;

//   // Referral Stats Data (from /api/users/referralStats)
//   Map<String, dynamic> _referralStats = {};
//   // ignore: unused_field
//   bool _isStatsLoading = false;
//   // ignore: unused_field
//   String? _statsError;

//   // Bonus History Data (from /api/users/bonusHistory)
//   Map<String, dynamic> _bonusHistory = {};
//   // ignore: unused_field
//   bool _isBonusLoading = false;
//   // ignore: unused_field
//   String? _bonusError;

//   // Profit Share History Data (from /api/users/profitShareHistory)
//   Map<String, dynamic> _profitShareHistory = {};
//   // ignore: unused_field
//   bool _isProfitShareLoading = false;
//   // ignore: unused_field
//   String? _profitShareError;

//   // Referral Levels Data (from /api/users/referralLevels)
//   Map<String, dynamic> _referralLevels = {};
//   // ignore: unused_field
//   bool _isReferralLevelsLoading = false;
//   // ignore: unused_field
//   String? _referralLevelsError;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<ProfileViewModel>().fetchProfile();
//       _fetchAllReferralData();
//     });
//   }

//   Future<void> _fetchAllReferralData() async {
//     await Future.wait([
//       _fetchReferralStats(),
//       _fetchBonusHistory(),
//       _fetchReferralLevels(),
//     ]);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final viewModel = context.watch<ProfileViewModel>();

//     // Get referral code from stats API, fallback to viewModel
//     final referralCodeFromStats = _extractReferralCode(_referralStats);
//     final referralCode = referralCodeFromStats.isNotEmpty
//         ? referralCodeFromStats
//         : (viewModel.referralCode.isNotEmpty
//               ? viewModel.referralCode
//               : 'Loading...');

//     // Get total count from referral levels API, fallback to stats API
//     final totalUsersFromStats = _extractTotalCountFromLevels(_referralLevels);
//     final totalUsers = totalUsersFromStats > 0
//         ? totalUsersFromStats
//         : _extractTotalUsers(_referralStats);

//     // Get unlock status from new API earningStatus
//     final earningStatus =
//         (_referralLevels['earningStatus'] as Map<String, dynamic>?) ?? {};
//     final totalUnlocked = _parseInt(earningStatus['unlockedLevels'] ?? 0);
//     final maxLevels = _parseInt(earningStatus['maxLevels'] ?? 12);

//     // Get total earnings from referralStats API, fallback to bonusHistory
//     final totalBonusFromStats = _extractTotalBonusFromStats(_referralStats);
//     final totalBonusEarned = totalBonusFromStats > 0
//         ? totalBonusFromStats
//         : _extractTotalBonusEarned(_bonusHistory);

//     // Get referral IDs for individual user details
//     final referralIds = _extractReferralIds(viewModel.userData?['referrals']);

//     if (_shouldFetchReferralUsers(referralIds)) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         _fetchReferralUsers(referralIds);
//       });
//     }

//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       appBar: Coustomappbar(
//         profilePictureUrl: viewModel.profilePictureUrl,
//         title: 'Referral & Levels',
//       ),

//       body: Stack(
//         children: [
//           ListView(
//             padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
//             children: [
//               /// Referral Link
//               _sectionTitle("Your Referral Code"),
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     colors: isDark
//                         ? [
//                             Color(0xFF2862BA),
//                             Color(0xFF2862BA),
//                             Color(0xFF89C8FB),
//                             Color(0xFF2862BA),
//                             Color(0xFF2862BA),
//                           ]
//                         : [Colors.white, Colors.grey.shade50],
//                   ),
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(
//                     color: AppColors.primary.withOpacity(0.3),
//                     width: 1.5,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.white.withOpacity(0.1),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   children: [
//                     Container(
//                       width: 52,
//                       height: 52,
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [
//                             Color(0xFF2862BA),
//                             Color(0xFF2862BA),
//                             Color(0xFF89C8FB),
//                             Color(0xFF2862BA),
//                             Color(0xFF2862BA),
//                           ],
//                         ),
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: AppColors.primary.withOpacity(0.3),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: const Icon(
//                         Icons.link_rounded,
//                         color: Colors.white,
//                         size: 26,
//                       ),
//                     ),
//                     const SizedBox(width: 14),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Referral Code',
//                             style: TextStyle(
//                               fontSize: 11,
//                               color: AppColors.textSecondary.withOpacity(0.8),
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             referralCode,
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: isDark ? Colors.white : Colors.black87,
//                               letterSpacing: 1.2,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Material(
//                       color: Colors.transparent,
//                       child: InkWell(
//                         borderRadius: BorderRadius.circular(12),
//                         onTap: () {
//                           if (referralCode != 'Loading...') {
//                             Clipboard.setData(
//                               ClipboardData(text: referralCode),
//                             );
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Row(
//                                   children: const [
//                                     Icon(
//                                       Icons.check_circle,
//                                       color: Colors.white,
//                                       size: 20,
//                                     ),
//                                     SizedBox(width: 8),
//                                     Text(
//                                       'Referral code copied!',
//                                       style: TextStyle(
//                                         color: Colors.white,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 duration: const Duration(seconds: 2),
//                                 backgroundColor: AppColors.success,
//                                 behavior: SnackBarBehavior.floating,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                               ),
//                             );
//                           }
//                         },
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 10,
//                           ),
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               colors: [
//                                 Color(0xFF2862BA),
//                                 Color(0xFF2862BA),
//                                 Color(0xFF89C8FB),
//                                 Color(0xFF2862BA),
//                                 Color(0xFF2862BA),
//                               ],
//                             ),
//                             borderRadius: BorderRadius.circular(12),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: AppColors.primary.withOpacity(0.3),
//                                 blurRadius: 6,
//                                 offset: const Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: const [
//                               Icon(
//                                 Icons.copy_rounded,
//                                 size: 16,
//                                 color: Colors.white,
//                               ),
//                               SizedBox(width: 6),
//                               Text(
//                                 "Copy",
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.white,
//                                   letterSpacing: 0.5,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               /// Stats
//               const SizedBox(height: 20),
//               Row(
//                 children: [
//                   Expanded(
//                     child: _statCard(
//                       isDark,
//                       "Total Team",
//                       "$totalUsers Members",
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: _statCard(
//                       isDark,
//                       "Commission",
//                       "$totalBonusEarned Apex ",
//                       highlight: true,
//                     ),
//                   ),
//                 ],
//               ),

//               /// Levels Header
//               const SizedBox(height: 28),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     "Team Levels",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 6,
//                     ),
//                     decoration: BoxDecoration(
//                       color: AppColors.primary.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       "$totalUnlocked/$maxLevels Unlocked",
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 6),
//               Text(
//                 "Grow your team to unlock more levels",
//                 style: TextStyle(
//                   fontSize: 13,
//                   color: isDark
//                       ? AppColors.textSecondary
//                       : AppColors.backgroundDark,
//                 ),
//               ),

//               const SizedBox(height: 16),

//               ..._buildReferralLevelCards(isDark, context),

//               const SizedBox(height: 16),
//               Divider(
//                 color: isDark
//                     ? Color(0xFF2862BA)
//                     : const Color.fromARGB(255, 228, 144, 144),
//               ),
//               const SizedBox(height: 24),
//               Center(
//                 child: Column(
//                   children: [
//                     Text(
//                       totalUnlocked == 12
//                           ? "All Levels Unlocked 🎉"
//                           : totalUnlocked == 0
//                           ? "Unlock Level 1 by referring friends"
//                           : "Level ${totalUnlocked} to 12 Locked",
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.bold,
//                         color: isDark
//                             ? AppColors.textSecondary
//                             : AppColors.backgroundDark,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Wrap(
//                       alignment: WrapAlignment.center,
//                       spacing: 6,
//                       runSpacing: 6,
//                       children: List.generate(
//                         12,
//                         (index) => Container(
//                           width: 8,
//                           height: 8,
//                           decoration: BoxDecoration(
//                             color: _isLevelUnlocked(index + 1)
//                                 ? AppColors.primary
//                                 : (isDark
//                                       ? Color(0xFF2862BA).withOpacity(0.5)
//                                       : AppColors.mutedText.withOpacity(0.3)),
//                             shape: BoxShape.circle,
//                             border: _isLevelUnlocked(index + 1)
//                                 ? Border.all(
//                                     color: AppColors.primary.withOpacity(0.5),
//                                     width: 1.5,
//                                   )
//                                 : null,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),

//           /// Bottom Invite Button
//           Positioned(
//             bottom: 20,
//             left: 16,
//             right: 16,
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Color(0xFF2862BA),
//                     Color(0xFF2862BA),
//                     Color(0xFF89C8FB),
//                     Color(0xFF2862BA),
//                     Color(0xFF2862BA),
//                   ],
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                 ),
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.primary.withOpacity(0.4),
//                     blurRadius: 16,
//                     offset: const Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: ElevatedButton.icon(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.transparent,
//                   shadowColor: Colors.transparent,
//                   padding: const EdgeInsets.symmetric(vertical: 18),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                 ),
//                 onPressed: () => _handleInviteFriends(referralCode),
//                 icon: const Icon(
//                   Icons.share_rounded,
//                   color: Colors.white,
//                   size: 22,
//                 ),
//                 label: const Text(
//                   "Invite Friends Now",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Future<void> _handleInviteFriends(String referralCode) async {
//     if (referralCode.isEmpty || referralCode == 'Loading...') {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Referral code is not ready yet.'),
//           backgroundColor: AppColors.error,
//         ),
//       );
//       return;
//     }

//     final inviteMessage =
//         'Join APEX using my referral code: $referralCode\n'
//         'Start here: https://getapextoken.com';

//     await Clipboard.setData(ClipboardData(text: inviteMessage));

//     final encoded = Uri.encodeComponent(inviteMessage);
//     final whatsappUri = Uri.parse('https://wa.me/?text=$encoded');

//     if (await canLaunchUrl(whatsappUri)) {
//       await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Invite message copied and WhatsApp opened.'),
//           backgroundColor: AppColors.success,
//         ),
//       );
//       return;
//     }

//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Invite message copied. Paste it to invite friends.'),
//         backgroundColor: AppColors.success,
//       ),
//     );
//   }

//   /// Helpers
//   Widget _sectionTitle(String text) => Padding(
//     padding: const EdgeInsets.only(bottom: 8),
//     child: Text(
//       text.toUpperCase(),
//       style: const TextStyle(
//         fontSize: 12,
//         fontWeight: FontWeight.bold,
//         color: AppColors.mutedText,
//       ),
//     ),
//   );

//   BoxDecoration _card(bool isDark) => BoxDecoration(
//     color: isDark ? Color(0xFF2862BA) : Colors.white,
//     borderRadius: BorderRadius.circular(18),
//     border: Border.all(
//       color: isDark ? AppColors.border.withOpacity(0.6) : Colors.black12,
//     ),
//   );

//   // ignore: unused_element
//   List<Map<String, dynamic>> _sortedLevelData() {
//     final levels = (_referralLevels['levels'] as Map<String, dynamic>?) ?? {};
//     final entries = <Map<String, dynamic>>[];

//     for (final entry in levels.entries) {
//       final value = entry.value;
//       if (value is Map<String, dynamic>) {
//         entries.add({'key': entry.key, ...value});
//       }
//     }

//     entries.sort((left, right) {
//       final leftLevel = _parseInt(left['level']);
//       final rightLevel = _parseInt(right['level']);
//       return leftLevel.compareTo(rightLevel);
//     });

//     return entries;
//   }

//   IconData _iconForLevel(int level) {
//     if (level == 1) return Icons.groups;
//     if (level == 2) return Icons.diversity_3;
//     return Icons.hub;
//   }

//   List<Widget> _buildReferralLevelCards(bool isDark, BuildContext context) {
//     final maxLevels = _parseInt(
//       (_referralLevels['earningStatus']
//               as Map<String, dynamic>?)?['maxLevels'] ??
//           12,
//     ).clamp(1, 100);

//     return List<Widget>.generate(maxLevels, (index) {
//       final level = index + 1;
//       final levelData = _getLevelData(level);
//       final title = 'Level $level';
//       final subtitle = (levelData?['levelName'] ?? _getLevelSubtitle(level))
//           .toString();
//       final commission =
//           levelData?['commission'] as Map<String, dynamic>? ?? {};
//       final profitShare =
//           (commission['profitSharePercentage'] ??
//                   _getCommissionPercentages(level)['profitShare'] ??
//                   '0%')
//               .toString();
//       final bonusShare =
//           (commission['bonusPercentage'] ??
//                   _getCommissionPercentages(level)['bonus'] ??
//                   '0%')
//               .toString();
//       final isUnlocked = _isLevelUnlocked(level);
//       final membersCount = levelData != null ? _getLevelMemberCount(level) : 0;

//       return isUnlocked
//           ? _levelCard(
//               isDark,
//               icon: _iconForLevel(level),
//               title: title,
//               subtitle: subtitle,
//               members: '$membersCount Members',
//               share: profitShare,
//               highlight: level == 1,
//               onTap: () {
//                 setState(() {
//                   _selectedLevel = level;
//                 });
//                 _fetchUsersForLevel(level, context, isDark);
//               },
//             )
//           : _lockedLevel(
//               isDark,
//               title,
//               profitShare,
//               bonusShare,
//               levelNumber: level,
//               onTap: () {
//                 setState(() {
//                   _selectedLevel = level;
//                 });
//                 _fetchUsersForLevel(level, context, isDark);
//               },
//             );
//     });
//   }

//   Widget _statCard(
//     bool isDark,
//     String label,
//     String value, {
//     bool highlight = false,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(18),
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
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: highlight
//               ? AppColors.primary.withOpacity(0.5)
//               : (isDark ? AppColors.border.withOpacity(0.3) : Colors.black12),
//           width: highlight ? 1.5 : 1,
//         ),
//         boxShadow: highlight
//             ? [
//                 BoxShadow(
//                   color: AppColors.primary.withOpacity(0.15),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ]
//             : null,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w600,
//               color: AppColors.textSecondary.withOpacity(0.9),
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: highlight
//                   ? Colors.white
//                   : (isDark ? Colors.white : Colors.black87),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _levelCard(
//     bool isDark, {
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required String members,
//     required String share,
//     bool highlight = true,
//     VoidCallback? onTap,
//   }) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         borderRadius: BorderRadius.circular(20),
//         onTap: onTap,
//         child: Container(
//           margin: const EdgeInsets.only(bottom: 12),
//           padding: const EdgeInsets.all(18),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: isDark
//                   ? [
//                       Color(0xFF2862BA),
//                       Color(0xFF2862BA),
//                       Color(0xFF89C8FB),
//                       Color(0xFF2862BA),
//                       Color(0xFF2862BA),
//                     ]
//                   : [
//                       Color(0xFF2862BA),
//                       Color(0xFF2862BA),
//                       Color(0xFF89C8FB),
//                       Color(0xFF2862BA),
//                       Color(0xFF2862BA),
//                     ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(
//               color: highlight
//                   ? AppColors.primary.withOpacity(0.5)
//                   : AppColors.border.withOpacity(0.35),
//               width: highlight ? 2 : 1,
//             ),
//             boxShadow: highlight
//                 ? [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.45),
//                       blurRadius: 12,
//                       offset: const Offset(0, 4),
//                     ),
//                   ]
//                 : [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.25),
//                       blurRadius: 6,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 56,
//                 height: 56,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Color(0xFF2862BA), Color(0xFF89C8FB)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: highlight
//                       ? [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.35),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ]
//                       : null,
//                 ),
//                 child: Icon(icon, color: Colors.white, size: 28),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       subtitle,
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.white.withOpacity(0.85),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 4,
//                     ),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           AppColors.success.withOpacity(0.2),
//                           AppColors.success.withOpacity(0.1),
//                         ],
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(
//                         color: AppColors.success.withOpacity(0.3),
//                         width: 1,
//                       ),
//                     ),
//                     child: Text(
//                       members,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 13,
//                         color: AppColors.success,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     share,
//                     style: const TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void _showReferralDetails(
//     BuildContext context,
//     bool isDark,
//     List<Map<String, dynamic>> referrals, {
//     bool isLoading = false,
//     String? errorMessage,
//   }) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         final sheetHeight = MediaQuery.of(context).size.height * 0.7;
//         return SafeArea(
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: isDark
//                   ? LinearGradient(
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                       colors: [
//                         Color(0xFF2862BA),
//                         Color(0xFF2862BA),
//                         Color(0xFF89C8FB),
//                         Color(0xFF2862BA),
//                         Color(0xFF2862BA),
//                       ],
//                     )
//                   : null,
//               color: isDark ? null : AppColors.textPrimary,
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             child: SizedBox(
//               height: sheetHeight,
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
//                 child: Column(
//                   children: [
//                     Container(
//                       width: 40,
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: isDark
//                             ? AppColors.textSecondary
//                             : AppColors.textSecondary,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     Row(
//                       children: [
//                         const Icon(Icons.groups, color: AppColors.primary),
//                         const SizedBox(width: 8),
//                         Text(
//                           'Level $_selectedLevel Referrals',
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 12),
//                     if (isLoading)
//                       _loadingCard(isDark)
//                     else if (errorMessage != null)
//                       _errorCard(isDark, errorMessage)
//                     else if (referrals.isEmpty)
//                       Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         child: Column(
//                           children: [
//                             Icon(
//                               Icons.group_off,
//                               size: 36,
//                               color: isDark
//                                   ? AppColors.textSecondary
//                                   : AppColors.backgroundDark,
//                             ),
//                             const SizedBox(height: 10),
//                             Text(
//                               'No users found for this level.',
//                               textAlign: TextAlign.center,
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: isDark
//                                     ? AppColors.textSecondary
//                                     : AppColors.backgroundDark,
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     else
//                       Expanded(
//                         child: ListView.separated(
//                           itemCount: referrals.length,
//                           separatorBuilder: (_, __) =>
//                               const SizedBox(height: 8),
//                           itemBuilder: (context, index) {
//                             return _referralCard(isDark, referrals[index]);
//                           },
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _loadingCard(bool isDark) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 20),
//       decoration: _card(isDark),
//       child: const Center(
//         child: CircularProgressIndicator(color: AppColors.primary),
//       ),
//     );
//   }

//   Widget _errorCard(bool isDark, String message) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: _card(isDark),
//       child: Row(
//         children: [
//           const Icon(Icons.error_outline, color: AppColors.primary),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               message,
//               style: TextStyle(
//                 fontSize: 12,
//                 color: isDark
//                     ? AppColors.textSecondary
//                     : AppColors.backgroundDark,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _referralCard(bool isDark, Map<String, dynamic> referral) {
//     final name = (referral['fullName'] ?? referral['name'] ?? 'Referral User')
//         .toString();
//     final email = (referral['email'] ?? '').toString();
//     final phone = (referral['phoneNumber'] ?? referral['phone'] ?? '')
//         .toString();
//     final contact = email.isNotEmpty ? email : _maskPhone(phone);
//     final lockedCoins = _parseInt(
//       referral['lockedApexCoins'] ?? referral['apexCoins'] ?? 0,
//     );
//     final joinedAt = _formatDate(referral['createdAt'] ?? referral['joinedAt']);
//     final avatarUrl = (referral['profilePictureUrl'] ?? '').toString();
//     final isActive = referral['isActive'] == true;

//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         boxShadow: [
//           BoxShadow(
//             color: Colors.white.withOpacity(0.1),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//         gradient: isDark
//             ? LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                   Color(0xFF89C8FB),
//                   Color(0xFF2862BA),
//                   Color(0xFF2862BA),
//                 ],
//               )
//             : null,
//         color: isDark ? null : AppColors.textPrimary,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(
//           color: isDark ? Colors.white : AppColors.backgroundDark,
//         ),
//       ),
//       child: Row(
//         children: [
//           _referralAvatar(avatarUrl),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         name,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),

//                     /// Active/Inactive Badge
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 3,
//                       ),
//                       decoration: BoxDecoration(
//                         color: isActive
//                             ? AppColors.success.withOpacity(0.15)
//                             : AppColors.mutedText.withOpacity(0.15),
//                         borderRadius: BorderRadius.circular(6),
//                         border: Border.all(
//                           color: isActive
//                               ? AppColors.success.withOpacity(0.3)
//                               : AppColors.mutedText.withOpacity(0.3),
//                           width: 1,
//                         ),
//                       ),
//                       child: Text(
//                         isActive ? 'Active' : 'Inactive',
//                         style: TextStyle(
//                           fontSize: 9,
//                           fontWeight: FontWeight.bold,
//                           color: isActive
//                               ? AppColors.success
//                               : AppColors.mutedText,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   contact.isNotEmpty ? contact : 'No contact info',
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: isDark
//                         ? AppColors.textSecondary
//                         : AppColors.backgroundDark,
//                   ),
//                 ),
//                 if (joinedAt.isNotEmpty) ...[
//                   const SizedBox(height: 4),
//                   Text(
//                     'Joined $joinedAt',
//                     style: TextStyle(
//                       fontSize: 11,
//                       color: isDark
//                           ? AppColors.textSecondary
//                           : AppColors.backgroundDark,
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//           const SizedBox(width: 8),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 '$lockedCoins',
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               const Text(
//                 'Apex',
//                 style: TextStyle(fontSize: 09, color: Colors.white),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _referralAvatar(String url) {
//     if (url.isEmpty) {
//       return CircleAvatar(
//         radius: 24,
//         backgroundColor: AppColors.border.withOpacity(0.15),
//         child: const Icon(Icons.person, color: Colors.white),
//       );
//     }

//     return CircleAvatar(
//       radius: 24,
//       backgroundColor: AppColors.border.withOpacity(0.15),
//       backgroundImage: NetworkImage(url),
//       onBackgroundImageError: (_, __) {},
//     );
//   }

//   List<String> _extractReferralIds(dynamic raw) {
//     if (raw is! List) return [];
//     return raw.map((item) => item.toString()).toList();
//   }

//   bool _shouldFetchReferralUsers(List<String> ids) {
//     final key = ids.join(',');
//     if (ids.isEmpty) {
//       if (_lastReferralKey != key) {
//         _lastReferralKey = key;
//         _referralUsers = [];
//         _referralError = null;
//       }
//       return false;
//     }

//     if (_isReferralLoading) return false;
//     if (_lastReferralKey == key && _referralUsers.length == ids.length) {
//       return false;
//     }

//     _lastReferralKey = key;
//     return true;
//   }

//   Future<void> _fetchReferralUsers(List<String> ids) async {
//     if (!mounted) return;
//     setState(() {
//       _isReferralLoading = true;
//       _referralError = null;
//     });

//     try {
//       final token = await ApiClient.getToken();
//       if (token == null || token.isEmpty) {
//         if (!mounted) return;
//         setState(() {
//           _isReferralLoading = false;
//           _referralError = 'Authentication required. Please login again.';
//         });
//         return;
//       }

//       final futures = ids.map((id) async {
//         final result = await TransactionService.fetchUserDetails(
//           userId: id,
//           token: token,
//         );
//         if (result['success'] == true) {
//           final data = result['data'] ?? {};
//           final user = data['user'] ?? data['data']?['user'] ?? data;
//           return user is Map<String, dynamic> ? user : <String, dynamic>{};
//         }
//         return <String, dynamic>{'id': id};
//       }).toList();

//       final users = await Future.wait(futures);
//       if (!mounted) return;
//       setState(() {
//         _referralUsers = users.where((item) => item.isNotEmpty).toList();
//         _isReferralLoading = false;
//       });
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _isReferralLoading = false;
//         _referralError = 'Failed to load referral users.';
//       });
//     }
//   }

//   Future<void> _fetchUsersForLevel(
//     int level,
//     BuildContext context,
//     bool isDark,
//   ) async {
//     if (!mounted) return;
//     setState(() {
//       _isReferralLoading = true;
//       _referralError = null;
//     });

//     try {
//       // First, try to use the new referral levels API data
//       final levels = (_referralLevels['levels'] as Map<String, dynamic>?) ?? {};
//       final levelKey = 'level$level';

//       if (levels.containsKey(levelKey)) {
//         final levelData = levels[levelKey] as Map<String, dynamic>?;
//         if (levelData != null) {
//           final users = (levelData['users'] as List?) ?? [];

//           // Convert API users to display format
//           final levelUsers = <Map<String, dynamic>>[];
//           for (var user in users) {
//             if (user is Map<String, dynamic>) {
//               levelUsers.add({
//                 'id': user['id'] ?? '',
//                 'fullName': user['fullName'] ?? 'Unknown',
//                 'email': user['email'] ?? '',
//                 'isActive': user['isActive'] ?? false,
//                 'lockedApexCoins': user['lockedApexCoins'] ?? 0,
//                 'createdAt': user['createdAt'] ?? '',
//                 'level': level,
//               });
//             }
//           }

//           if (!mounted) return;
//           setState(() {
//             _referralUsers = levelUsers;
//             _isReferralLoading = false;
//           });

//           // Show the bottom sheet with the fetched users
//           _showReferralDetails(
//             context,
//             isDark,
//             levelUsers,
//             isLoading: false,
//             errorMessage: null,
//           );
//           return;
//         }
//       }

//       // Fallback: Use profitShareHistory API if new API doesn't have data
//       final token = await ApiClient.getToken();
//       if (token == null || token.isEmpty) {
//         if (!mounted) return;
//         setState(() {
//           _isReferralLoading = false;
//           _referralError = 'Authentication required. Please login again.';
//         });
//         return;
//       }

//       final result = await TransactionService.fetchProfitShareHistory(
//         token: token,
//       );

//       if (!mounted) return;

//       if (result['success'] == true) {
//         final data = result['data'] ?? {};
//         final profitShares = (data['profitShares'] as List?) ?? [];

//         // Extract users by level from referralPath
//         final levelUsers = <Map<String, dynamic>>[];
//         final seenUserIds = <String>{};

//         for (var share in profitShares) {
//           final referralPath = (share['referralPath'] as List?) ?? [];
//           for (var pathItem in referralPath) {
//             final user = pathItem is Map<String, dynamic> ? pathItem : {};
//             final userLevel = _parseInt(user['level']);
//             final userId = (user['userId'] ?? '').toString();

//             // Only include users with level > 0 (exclude system user)
//             if (userLevel == level &&
//                 userLevel > 0 &&
//                 userId.isNotEmpty &&
//                 !seenUserIds.contains(userId)) {
//               seenUserIds.add(userId);
//               levelUsers.add({
//                 'fullName': user['fullName'] ?? 'Unknown',
//                 'email': user['email'] ?? '',
//                 'level': level,
//                 'userId': userId,
//               });
//             }
//           }
//         }

//         if (!mounted) return;
//         setState(() {
//           _referralUsers = levelUsers;
//           _isReferralLoading = false;
//         });

//         // Show the bottom sheet with the fetched users
//         _showReferralDetails(
//           context,
//           isDark,
//           levelUsers,
//           isLoading: false,
//           errorMessage: null,
//         );
//       } else {
//         setState(() {
//           _isReferralLoading = false;
//           _referralError = result['message'] ?? 'Failed to fetch users';
//         });
//       }
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _isReferralLoading = false;
//         _referralError = 'Failed to load users.';
//       });
//     }
//   }

//   Future<void> _fetchReferralStats() async {
//     if (!mounted) return;
//     setState(() {
//       _isStatsLoading = true;
//       _statsError = null;
//     });

//     try {
//       final token = await ApiClient.getToken();
//       if (token == null || token.isEmpty) {
//         if (!mounted) return;
//         setState(() {
//           _isStatsLoading = false;
//           _statsError = 'Authentication required. Please login again.';
//         });
//         return;
//       }

//       final result = await TransactionService.fetchReferralStats(token: token);

//       if (!mounted) return;
//       if (result['success'] == true) {
//         setState(() {
//           _referralStats = result['data'] ?? {};
//           _isStatsLoading = false;
//         });
//       } else {
//         setState(() {
//           _isStatsLoading = false;
//           _statsError = result['message'] ?? 'Failed to fetch referral stats';
//         });
//       }
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _isStatsLoading = false;
//         _statsError = 'Failed to load referral stats.';
//       });
//     }
//   }

//   Future<void> _fetchBonusHistory() async {
//     if (!mounted) return;
//     setState(() {
//       _isBonusLoading = true;
//       _bonusError = null;
//     });

//     try {
//       final token = await ApiClient.getToken();
//       if (token == null || token.isEmpty) {
//         if (!mounted) return;
//         setState(() {
//           _isBonusLoading = false;
//           _bonusError = 'Authentication required. Please login again.';
//         });
//         return;
//       }

//       final result = await TransactionService.fetchBonusHistory(token: token);

//       if (!mounted) return;
//       if (result['success'] == true) {
//         setState(() {
//           _bonusHistory = result['data'] ?? {};
//           _isBonusLoading = false;
//         });
//       } else {
//         setState(() {
//           _isBonusLoading = false;
//           _bonusError = result['message'] ?? 'Failed to fetch bonus history';
//         });
//       }
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _isBonusLoading = false;
//         _bonusError = 'Failed to load bonus history.';
//       });
//     }
//   }

//   Future<void> _fetchReferralLevels() async {
//     if (!mounted) return;
//     setState(() {
//       _isReferralLevelsLoading = true;
//       _referralLevelsError = null;
//     });

//     try {
//       final token = await ApiClient.getToken();
//       if (token == null || token.isEmpty) {
//         if (!mounted) return;
//         setState(() {
//           _isReferralLevelsLoading = false;
//           _referralLevelsError = 'Authentication required. Please login again.';
//         });
//         return;
//       }

//       final result = await TransactionService.fetchReferralLevels(token: token);

//       if (!mounted) return;
//       if (result['success'] == true) {
//         setState(() {
//           _referralLevels = result['data'] ?? {};
//           _isReferralLevelsLoading = false;
//         });
//       } else {
//         setState(() {
//           _isReferralLevelsLoading = false;
//           _referralLevelsError =
//               result['message'] ?? 'Failed to fetch referral levels';
//         });
//       }
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _isReferralLevelsLoading = false;
//         _referralLevelsError = 'Failed to load referral levels.';
//       });
//     }
//   }

//   // ignore: unused_element
//   int _parseInt(dynamic value) {
//     if (value == null) return 0;
//     if (value is int) return value;
//     if (value is double) return value.toInt();
//     return int.tryParse(value.toString()) ?? 0;
//   }

//   // ignore: unused_element
//   num _parseNum(dynamic value) {
//     if (value == null) return 0;
//     return num.tryParse(value.toString()) ?? 0;
//   }

//   // ignore: unused_element
//   String _maskPhone(String phone) {
//     if (phone.isEmpty) return '';
//     final digits = phone.replaceAll(RegExp(r'\D'), '');
//     if (digits.length <= 4) return phone;
//     final last4 = digits.substring(digits.length - 4);
//     return '**** **** $last4';
//   }

//   String _formatDate(dynamic raw) {
//     if (raw == null) return '';
//     final parsed = DateTime.tryParse(raw.toString());
//     if (parsed == null) return '';
//     return '${parsed.day}/${parsed.month}/${parsed.year}';
//   }

//   // ignore: unused_element
//   String _formatAmount(num value, {int decimals = 2}) {
//     return '\$${value.toStringAsFixed(decimals)}';
//   }

//   // Widget _lockedLevel(bool isDark, String title, String subtitle) {
//   //   return Container(
//   //     padding: const EdgeInsets.all(16),
//   //     decoration: BoxDecoration(
//   //       color: isDark
//   //           ? AppColors.surfaceDark.withOpacity(0.6)
//   //           : AppColors.textPrimary,
//   //       borderRadius: BorderRadius.circular(18),
//   //       border: Border.all(
//   //         color: AppColors.highlight.withOpacity(0.2),
//   //         style: BorderStyle.solid,
//   //       ),
//   //     ),
//   //     child: Row(
//   //       children: [
//   //         const Icon(Icons.lock, color: AppColors.textSecondary),
//   //         const SizedBox(width: 12),
//   //         Expanded(
//   //           child: Row(
//   //             children: [
//   //               Text(
//   //                 title,
//   //                 style: const TextStyle(fontWeight: FontWeight.bold),
//   //               ),
//   //               Text(
//   //                 subtitle,
//   //                 style: const TextStyle(
//   //                   fontSize: 12,
//   //                   color: AppColors.textSecondary,
//   //                 ),
//   //               ),
//   //             ],
//   //           ),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }
//   Widget _lockedLevel(
//     bool isDark,
//     String level,
//     String Lprofit,
//     String Lbonus, {
//     VoidCallback? onTap,
//     int? levelNumber,
//   }) {
//     // Get status message from API if levelNumber is provided
//     String statusMessage = '';
//     // if (levelNumber != null) {
//     //   statusMessage = _getStatusMessage(levelNumber);
//     // }

//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         padding: const EdgeInsets.all(18),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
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
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: AppColors.mutedText.withOpacity(0.3),
//             width: 1.5,
//           ),
//         ),
//         child: Row(
//           children: [
//             /// Lock Icon with Background
//             Container(
//               width: 50,
//               height: 50,
//               decoration: BoxDecoration(
//                 color: AppColors.mutedText.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(14),
//                 border: Border.all(
//                   color: AppColors.mutedText.withOpacity(0.2),
//                   width: 1,
//                 ),
//               ),
//               child: Icon(Icons.lock_outline, color: Colors.white, size: 24),
//             ),
//             const SizedBox(width: 16),

//             /// LEVEL + DETAILS
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// Level Title
//                   Text(
//                     level,
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                       color: isDark ? Colors.white70 : Colors.black54,
//                     ),
//                   ),

//                   const SizedBox(height: 8),

//                   /// Profit & Bonus Badges
//                   Wrap(
//                     spacing: 8,
//                     runSpacing: 4,
//                     children: [
//                       _rewardBadge("Profit", Lprofit, Colors.orange),
//                       _rewardBadge("Bonus", Lbonus, Colors.deepPurple),
//                     ],
//                   ),

//                   /// Status Message from API
//                   if (statusMessage.isNotEmpty) const SizedBox(height: 8),
//                   if (statusMessage.isNotEmpty)
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 4,
//                       ),
//                       decoration: BoxDecoration(
//                         color: Colors.orange.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(6),
//                         border: Border.all(
//                           color: Colors.orange.withOpacity(0.3),
//                           width: 1,
//                         ),
//                       ),
//                       child: Text(
//                         statusMessage,
//                         style: TextStyle(
//                           fontSize: 10,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.orange.shade700,
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),

//             /// Status Tag
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               decoration: BoxDecoration(
//                 color: const Color.fromARGB(255, 141, 30, 22).withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(
//                   color: const Color.fromARGB(
//                     255,
//                     141,
//                     38,
//                     31,
//                   ).withOpacity(0.2),
//                 ),
//               ),
//               child: Text(
//                 "LOCKED",
//                 style: TextStyle(
//                   fontSize: 10,
//                   fontWeight: FontWeight.bold,
//                   color: const Color.fromARGB(255, 163, 38, 29),
//                   letterSpacing: 0.5,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _rewardBadge(String label, String value, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(6),
//         border: Border.all(color: color.withOpacity(0.3), width: 1),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 9,
//               fontWeight: FontWeight.w600,
//               color: color,
//             ),
//           ),
//           const SizedBox(width: 3),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 10,
//               fontWeight: FontWeight.bold,
//               color: color,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// Helper methods to extract data from API responses
//   String _extractReferralCode(Map<String, dynamic> stats) {
//     try {
//       return (stats['referralCode'] ?? '').toString();
//     } catch (_) {
//       return '';
//     }
//   }

//   int _extractTotalUsers(Map<String, dynamic> stats) {
//     try {
//       final directReferrals = stats['directReferrals'] as Map<String, dynamic>?;
//       return _parseInt(directReferrals?['total']);
//     } catch (_) {
//       return 0;
//     }
//   }

//   int _extractTotalCountFromLevels(Map<String, dynamic> apiData) {
//     try {
//       final userInfo = apiData['userInfo'] as Map<String, dynamic>?;
//       return _parseInt(userInfo?['totalTeamMembers']);
//     } catch (_) {
//       return 0;
//     }
//   }

//   int _extractTotalBonusFromStats(Map<String, dynamic> stats) {
//     try {
//       final earnings = stats['earnings'] as Map<String, dynamic>?;
//       return _parseInt(earnings?['totalBonusEarned']);
//     } catch (_) {
//       return 0;
//     }
//   }

//   int _extractTotalBonusEarned(Map<String, dynamic> bonusHistory) {
//     try {
//       final summary = bonusHistory['summary'] as Map<String, dynamic>?;
//       return _parseInt(summary?['totalBonusEarned']);
//     } catch (_) {
//       return 0;
//     }
//   }

//   // ignore: unused_element
//   int _extractTotalProfitShareEarned(Map<String, dynamic> profitShareHistory) {
//     try {
//       final summary = profitShareHistory['summary'] as Map<String, dynamic>?;
//       return _parseInt(summary?['totalProfitShareEarned']);
//     } catch (_) {
//       return 0;
//     }
//   }

//   /// Get the count of members at a specific level
//   int _getLevelMemberCount(int level) {
//     // Get count from new referral levels API
//     try {
//       final levels = (_referralLevels['levels'] as Map<String, dynamic>?) ?? {};
//       final levelKey = 'level$level';

//       if (levels.containsKey(levelKey)) {
//         final levelData = levels[levelKey] as Map<String, dynamic>?;
//         if (levelData != null) {
//           final members = levelData['members'] as Map<String, dynamic>?;
//           return _parseInt(members?['total'] ?? 0);
//         }
//       }
//     } catch (_) {
//       // If new API fails, fallback to old logic
//     }

//     // Fallback: count from referralStats if level 1
//     if (level == 1) {
//       final totalFromStats = _extractTotalUsers(_referralStats);
//       if (totalFromStats > 0) return totalFromStats;
//     }

//     // Fallback: count from profitShareHistory
//     try {
//       final profitShares = (_profitShareHistory['profitShares'] as List?) ?? [];
//       final seenUserIds = <String>{};

//       for (var share in profitShares) {
//         final referralPath = (share['referralPath'] as List?) ?? [];

//         for (var pathItem in referralPath) {
//           final user = pathItem is Map<String, dynamic> ? pathItem : {};
//           final userLevel = _parseInt(user['level']);
//           final userId = (user['userId'] ?? '').toString();

//           // Only count levels > 0 (exclude system user)
//           if (userLevel == level && userLevel > 0 && userId.isNotEmpty) {
//             seenUserIds.add(userId);
//           }
//         }
//       }

//       return seenUserIds.length;
//     } catch (_) {
//       return 0;
//     }
//   }

//   /// Check if a specific level is unlocked based on actual user data
//   /// A level unlocks if:
//   /// 1. Members exist (count > 0)
//   /// 2. AND at least one user has lockedApexCoins > 0 (active staking)
//   bool _isLevelUnlocked(int level) {
//     // Use backend's unlock status as single source of truth
//     try {
//       final earningStatus =
//           (_referralLevels['earningStatus'] as Map<String, dynamic>?) ?? {};
//       final unlockedLevels = _parseInt(earningStatus['unlockedLevels'] ?? 0);
//       if (unlockedLevels > 0 && level <= unlockedLevels) {
//         return true;
//       }

//       final levels = (_referralLevels['levels'] as Map<String, dynamic>?) ?? {};
//       final levelKey = 'level$level';

//       if (levels.containsKey(levelKey)) {
//         final levelData = levels[levelKey] as Map<String, dynamic>?;
//         if (levelData != null) {
//           // Check isUnlocked field from backend
//           final isUnlocked = levelData['isUnlocked'];
//           if (isUnlocked is bool) return isUnlocked;

//           // Fallback to unlockStatus field
//           final unlockStatus = (levelData['unlockStatus'] ?? '')
//               .toString()
//               .toUpperCase();
//           return unlockStatus == 'UNLOCKED';
//         }
//       }

//       return false;
//     } catch (_) {
//       return false;
//     }
//   }

//   /// Get level data from new API structure
//   Map<String, dynamic>? _getLevelData(int level) {
//     try {
//       final levels = (_referralLevels['levels'] as Map<String, dynamic>?) ?? {};
//       final levelKey = 'level$level';
//       return levels[levelKey] as Map<String, dynamic>?;
//     } catch (_) {
//       return null;
//     }
//   }

//   /// Get commission percentages from API for a specific level
//   // ignore: unused_element
//   Map<String, String> _getCommissionPercentages(int level) {
//     try {
//       final levelData = _getLevelData(level);
//       if (levelData != null) {
//         final commission = levelData['commission'] as Map<String, dynamic>?;
//         return {
//           'bonus': (commission?['bonusPercentage'] ?? '0%').toString(),
//           'profitShare': (commission?['profitSharePercentage'] ?? '0%')
//               .toString(),
//         };
//       }
//     } catch (_) {}
//     // Fallback to default values if API data not available
//     final defaults = {
//       1: {'bonus': '9%', 'profitShare': '10%'},
//       2: {'bonus': '4%', 'profitShare': '7%'},
//       3: {'bonus': '3%', 'profitShare': '6%'},
//       4: {'bonus': '2%', 'profitShare': '5%'},
//       5: {'bonus': '1%', 'profitShare': '2%'},
//       6: {'bonus': '1%', 'profitShare': '1%'},
//       7: {'bonus': '0%', 'profitShare': '1%'},
//     };
//     return defaults[level] ?? {'bonus': '0%', 'profitShare': '0.5%'};
//   }

//   /// Get status message for a level
//   // ignore: unused_element
//   String _getStatusMessage(int level) {
//     try {
//       final levelData = _getLevelData(level);
//       return (levelData?['statusMessage'] ?? '').toString();
//     } catch (_) {
//       return '';
//     }
//   }

//   /// Get level name/subtitle from API
//   // ignore: unused_element
//   String _getLevelSubtitle(int level) {
//     try {
//       final levelData = _getLevelData(level);
//       return (levelData?['levelName'] ?? 'Network').toString();
//     } catch (_) {
//       if (level == 1) return 'Direct Referrals';
//       if (level == 2) return 'Indirect Network';
//       if (level <= 4) return 'Extended Network';
//       return 'Deep Network';
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:provider/provider.dart';
import 'package:apex_investment_project/viewmodels/profile_view_model.dart';
import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/transaction_service.dart';
import 'package:url_launcher/url_launcher.dart';

class ReferralLevelsScreen extends StatefulWidget {
  const ReferralLevelsScreen({super.key});

  @override
  State<ReferralLevelsScreen> createState() => _ReferralLevelsScreenState();
}

class _ReferralLevelsScreenState extends State<ReferralLevelsScreen> {
  List<Map<String, dynamic>> _referralUsers = [];
  bool _isReferralLoading = false;
  // ignore: unused_field
  String? _referralError;
  String _lastReferralKey = '';
  int _selectedLevel = 1;

  Map<String, dynamic> _referralStats = {};
  // ignore: unused_field
  bool _isStatsLoading = false;
  // ignore: unused_field
  String? _statsError;

  Map<String, dynamic> _bonusHistory = {};
  // ignore: unused_field
  bool _isBonusLoading = false;
  // ignore: unused_field
  String? _bonusError;

  Map<String, dynamic> _profitShareHistory = {};
  // ignore: unused_field
  bool _isProfitShareLoading = false;
  // ignore: unused_field
  String? _profitShareError;

  Map<String, dynamic> _referralLevels = {};
  // ignore: unused_field
  bool _isReferralLevelsLoading = false;
  // ignore: unused_field
  String? _referralLevelsError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileViewModel>().fetchProfile();
      _fetchAllReferralData();
    });
  }

  Future<void> _fetchAllReferralData() async {
    await Future.wait([
      _fetchReferralStats(),
      _fetchBonusHistory(),
      _fetchReferralLevels(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProfileViewModel>();

    final referralCodeFromStats = _extractReferralCode(_referralStats);
    final referralCode = referralCodeFromStats.isNotEmpty
        ? referralCodeFromStats
        : (viewModel.referralCode.isNotEmpty
              ? viewModel.referralCode
              : 'Loading...');

    final totalUsersFromStats = _extractTotalCountFromLevels(_referralLevels);
    final totalUsers = totalUsersFromStats > 0
        ? totalUsersFromStats
        : _extractTotalUsers(_referralStats);

    final earningStatus =
        (_referralLevels['earningStatus'] as Map<String, dynamic>?) ?? {};
    final totalUnlocked = _parseInt(earningStatus['unlockedLevels'] ?? 0);
    final maxLevels = _parseInt(earningStatus['maxLevels'] ?? 12);

    final totalBonusFromStats = _extractTotalBonusFromStats(_referralStats);
    final totalBonusEarned = totalBonusFromStats > 0
        ? totalBonusFromStats
        : _extractTotalBonusEarned(_bonusHistory);

    final referralIds = _extractReferralIds(viewModel.userData?['referrals']);

    if (_shouldFetchReferralUsers(referralIds)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _fetchReferralUsers(referralIds);
      });
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: Coustomappbar(
        profilePictureUrl: viewModel.profilePictureUrl,
        title: 'Referral & Levels',
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
            children: [
              // ── SECTION TITLE ──────────────────────────────────────────────
              _sectionTitle("Your Referral Code"),

              // ── REFERRAL CODE CARD (yellow gradient) ───────────────────────
              Container(
                padding: const EdgeInsets.all(16),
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
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryYellow.withOpacity(0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Icon container
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.black.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.link_rounded,
                        color: AppColors.black,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'REFERRAL CODE',
                            style: TextStyle(
                              fontSize: 11,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.black.withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            referralCode,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Copy button
                    GestureDetector(
                      onTap: () {
                        if (referralCode != 'Loading...') {
                          Clipboard.setData(ClipboardData(text: referralCode));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Row(
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Referral code copied!',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              duration: const Duration(seconds: 2),
                              backgroundColor: AppColors.success,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.black.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.copy_rounded,
                              size: 16,
                              color: AppColors.black,
                            ),
                            SizedBox(width: 6),
                            Text(
                              "Copy",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── STATS ROW ──────────────────────────────────────────────────
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _statCard("Total Team", "$totalUsers Members"),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _statCard(
                      "Commission",
                      "$totalBonusEarned Apex",
                      highlight: true,
                    ),
                  ),
                ],
              ),

              // ── LEVELS HEADER ──────────────────────────────────────────────
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        "Team Levels",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryYellow.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.primaryYellow.withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      "$totalUnlocked/$maxLevels Unlocked",
                      style: const TextStyle(
                        color: AppColors.primaryYellow,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                "Grow your team to unlock more levels",
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),

              const SizedBox(height: 16),

              ..._buildReferralLevelCards(context),

              const SizedBox(height: 16),
              Divider(color: AppColors.textSecondary.withOpacity(0.15)),
              const SizedBox(height: 24),

              // ── DOTS PROGRESS ──────────────────────────────────────────────
              Center(
                child: Column(
                  children: [
                    Text(
                      totalUnlocked == 12
                          ? "All Levels Unlocked 🎉"
                          : totalUnlocked == 0
                          ? "Unlock Level 1 by referring friends"
                          : "Level $totalUnlocked to 12 Locked",
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 6,
                      runSpacing: 6,
                      children: List.generate(
                        12,
                        (index) => Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _isLevelUnlocked(index + 1)
                                ? AppColors.primaryYellow
                                : AppColors.textSecondary.withOpacity(0.25),
                            shape: BoxShape.circle,
                            border: _isLevelUnlocked(index + 1)
                                ? Border.all(
                                    color: AppColors.primaryYellow.withOpacity(
                                      0.5,
                                    ),
                                    width: 1.5,
                                  )
                                : null,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // ── BOTTOM INVITE BUTTON (yellow) ──────────────────────────────────
          Positioned(
            bottom: 20,
            left: 16,
            right: 16,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    AppColors.primaryYellow,
                    AppColors.lightYellow,
                    AppColors.primaryYellow,
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryYellow.withOpacity(0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () => _handleInviteFriends(referralCode),
                icon: const Icon(
                  Icons.share_rounded,
                  color: AppColors.black,
                  size: 22,
                ),
                label: const Text(
                  "Invite Friends Now",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── SECTION TITLE (matches HomeScreen _sectionHeader style) ─────────────────

  Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
        color: AppColors.textSecondary,
      ),
    ),
  );

  // ── STAT CARDS (surface2 + yellow accent) ────────────────────────────────────

  Widget _statCard(String label, String value, {bool highlight = false}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: highlight
              ? AppColors.primaryYellow.withOpacity(0.4)
              : AppColors.textSecondary.withOpacity(0.15),
          width: highlight ? 1.5 : 1,
        ),
        boxShadow: highlight
            ? [
                BoxShadow(
                  color: AppColors.primaryYellow.withOpacity(0.12),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: highlight
                  ? AppColors.primaryYellow
                  : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // ── LEVEL CARDS ──────────────────────────────────────────────────────────────

  List<Widget> _buildReferralLevelCards(BuildContext context) {
    final maxLevels = _parseInt(
      (_referralLevels['earningStatus']
              as Map<String, dynamic>?)?['maxLevels'] ??
          12,
    ).clamp(1, 100);

    return List<Widget>.generate(maxLevels, (index) {
      final level = index + 1;
      final levelData = _getLevelData(level);
      final title = 'Level $level';
      final subtitle = (levelData?['levelName'] ?? _getLevelSubtitle(level))
          .toString();
      final commission =
          levelData?['commission'] as Map<String, dynamic>? ?? {};
      final profitShare =
          (commission['profitSharePercentage'] ??
                  _getCommissionPercentages(level)['profitShare'] ??
                  '0%')
              .toString();
      final bonusShare =
          (commission['bonusPercentage'] ??
                  _getCommissionPercentages(level)['bonus'] ??
                  '0%')
              .toString();
      final isUnlocked = _isLevelUnlocked(level);
      final membersCount = levelData != null ? _getLevelMemberCount(level) : 0;

      return isUnlocked
          ? _levelCard(
              icon: _iconForLevel(level),
              title: title,
              subtitle: subtitle,
              members: '$membersCount Members',
              share: profitShare,
              highlight: level == 1,
              onTap: () {
                setState(() => _selectedLevel = level);
                _fetchUsersForLevel(level, context);
              },
            )
          : _lockedLevel(
              title,
              profitShare,
              bonusShare,
              levelNumber: level,
              onTap: () {
                setState(() => _selectedLevel = level);
                _fetchUsersForLevel(level, context);
              },
            );
    });
  }

  IconData _iconForLevel(int level) {
    if (level == 1) return Icons.groups;
    if (level == 2) return Icons.diversity_3;
    return Icons.hub;
  }

  Widget _levelCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String members,
    required String share,
    bool highlight = false,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            // Selected/highlight uses yellow gradient; others use surface2
            gradient: highlight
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
            color: highlight ? null : AppColors.surface2,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: highlight
                  ? AppColors.primaryYellow.withOpacity(0.5)
                  : AppColors.textSecondary.withOpacity(0.15),
              width: highlight ? 1.5 : 1,
            ),
            boxShadow: highlight
                ? [
                    BoxShadow(
                      color: AppColors.primaryYellow.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              // Icon container
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: highlight
                      ? AppColors.black.withOpacity(0.12)
                      : AppColors.primaryYellow.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: highlight
                        ? AppColors.black.withOpacity(0.1)
                        : AppColors.primaryYellow.withOpacity(0.2),
                  ),
                ),
                child: Icon(
                  icon,
                  color: highlight ? AppColors.black : AppColors.primaryYellow,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: highlight
                            ? AppColors.black
                            : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: highlight
                            ? AppColors.black.withOpacity(0.65)
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.success.withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      members,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: AppColors.success,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    share,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: highlight
                          ? AppColors.black
                          : AppColors.primaryYellow,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── LOCKED LEVEL (surface2 + muted) ─────────────────────────────────────────

  Widget _lockedLevel(
    String level,
    String lProfit,
    String lBonus, {
    VoidCallback? onTap,
    int? levelNumber,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.textSecondary.withOpacity(0.15),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.textSecondary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.textSecondary.withOpacity(0.15),
                ),
              ),
              child: const Icon(
                Icons.lock_outline,
                color: AppColors.textSecondary,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    level,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      _rewardBadge("Profit", lProfit, AppColors.primaryYellow),
                      _rewardBadge("Bonus", lBonus, AppColors.textSecondary),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.error.withOpacity(0.25)),
              ),
              child: const Text(
                "LOCKED",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.error,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rewardBadge(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(width: 3),
          Text(
            value,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // ── BOTTOM SHEET ─────────────────────────────────────────────────────────────

  void _showReferralDetails(
    BuildContext context,
    List<Map<String, dynamic>> referrals, {
    bool isLoading = false,
    String? errorMessage,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final sheetHeight = MediaQuery.of(context).size.height * 0.7;
        return SafeArea(
          child: Container(
            height: sheetHeight,
            decoration: BoxDecoration(
              color: AppColors.surface2,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              border: Border.all(
                color: AppColors.textSecondary.withOpacity(0.15),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: Column(
                children: [
                  // Drag handle
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.textSecondary.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryYellow.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.groups,
                          color: AppColors.primaryYellow,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Level $_selectedLevel Referrals',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (isLoading)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: const Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primaryYellow,
                          ),
                        ),
                      ),
                    )
                  else if (errorMessage != null)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.backgroundDark,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.error.withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: AppColors.error,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              errorMessage,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else if (referrals.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Column(
                        children: const [
                          Icon(
                            Icons.group_off,
                            size: 36,
                            color: AppColors.textSecondary,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'No users found for this level.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Expanded(
                      child: ListView.separated(
                        itemCount: referrals.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (_, index) =>
                            _referralCard(referrals[index]),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ── REFERRAL CARD (surface2 / backgroundDark) ────────────────────────────────

  Widget _referralCard(Map<String, dynamic> referral) {
    final name = (referral['fullName'] ?? referral['name'] ?? 'Referral User')
        .toString();
    final email = (referral['email'] ?? '').toString();
    final phone = (referral['phoneNumber'] ?? referral['phone'] ?? '')
        .toString();
    final contact = email.isNotEmpty ? email : _maskPhone(phone);
    final lockedCoins = _parseInt(
      referral['lockedApexCoins'] ?? referral['apexCoins'] ?? 0,
    );
    final joinedAt = _formatDate(referral['createdAt'] ?? referral['joinedAt']);
    final avatarUrl = (referral['profilePictureUrl'] ?? '').toString();
    final isActive = referral['isActive'] == true;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.backgroundDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          _referralAvatar(avatarUrl),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.success.withOpacity(0.12)
                            : AppColors.textSecondary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isActive
                              ? AppColors.success.withOpacity(0.3)
                              : AppColors.textSecondary.withOpacity(0.2),
                        ),
                      ),
                      child: Text(
                        isActive ? 'Active' : 'Inactive',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: isActive
                              ? AppColors.success
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  contact.isNotEmpty ? contact : 'No contact info',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (joinedAt.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    'Joined $joinedAt',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$lockedCoins',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryYellow,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Apex',
                style: TextStyle(fontSize: 9, color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _referralAvatar(String url) {
    if (url.isEmpty) {
      return CircleAvatar(
        radius: 24,
        backgroundColor: AppColors.primaryYellow.withOpacity(0.1),
        child: const Icon(Icons.person, color: AppColors.primaryYellow),
      );
    }
    return CircleAvatar(
      radius: 24,
      backgroundColor: AppColors.primaryYellow.withOpacity(0.1),
      backgroundImage: NetworkImage(url),
      onBackgroundImageError: (_, __) {},
    );
  }

  // ── ALL LOGIC METHODS UNCHANGED ──────────────────────────────────────────────

  Future<void> _handleInviteFriends(String referralCode) async {
    if (referralCode.isEmpty || referralCode == 'Loading...') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Referral code is not ready yet.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    final inviteMessage =
        'Join APEX using my referral code: $referralCode\nStart here: https://getapextoken.com';
    await Clipboard.setData(ClipboardData(text: inviteMessage));
    final encoded = Uri.encodeComponent(inviteMessage);
    final whatsappUri = Uri.parse('https://wa.me/?text=$encoded');
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invite message copied and WhatsApp opened.'),
          backgroundColor: AppColors.success,
        ),
      );
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Invite message copied. Paste it to invite friends.'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  List<String> _extractReferralIds(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((item) => item.toString()).toList();
  }

  bool _shouldFetchReferralUsers(List<String> ids) {
    final key = ids.join(',');
    if (ids.isEmpty) {
      if (_lastReferralKey != key) {
        _lastReferralKey = key;
        _referralUsers = [];
        _referralError = null;
      }
      return false;
    }
    if (_isReferralLoading) return false;
    if (_lastReferralKey == key && _referralUsers.length == ids.length) {
      return false;
    }
    _lastReferralKey = key;
    return true;
  }

  Future<void> _fetchReferralUsers(List<String> ids) async {
    if (!mounted) return;
    setState(() {
      _isReferralLoading = true;
      _referralError = null;
    });
    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() {
          _isReferralLoading = false;
          _referralError = 'Authentication required.';
        });
        return;
      }
      final futures = ids.map((id) async {
        final result = await TransactionService.fetchUserDetails(
          userId: id,
          token: token,
        );
        if (result['success'] == true) {
          final data = result['data'] ?? {};
          final user = data['user'] ?? data['data']?['user'] ?? data;
          return user is Map<String, dynamic> ? user : <String, dynamic>{};
        }
        return <String, dynamic>{'id': id};
      }).toList();
      final users = await Future.wait(futures);
      if (!mounted) return;
      setState(() {
        _referralUsers = users.where((item) => item.isNotEmpty).toList();
        _isReferralLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isReferralLoading = false;
        _referralError = 'Failed to load referral users.';
      });
    }
  }

  Future<void> _fetchUsersForLevel(int level, BuildContext context) async {
    if (!mounted) return;
    setState(() {
      _isReferralLoading = true;
      _referralError = null;
    });
    try {
      final levels = (_referralLevels['levels'] as Map<String, dynamic>?) ?? {};
      final levelKey = 'level$level';
      if (levels.containsKey(levelKey)) {
        final levelData = levels[levelKey] as Map<String, dynamic>?;
        if (levelData != null) {
          final users = (levelData['users'] as List?) ?? [];
          final levelUsers = <Map<String, dynamic>>[];
          for (var user in users) {
            if (user is Map<String, dynamic>) {
              levelUsers.add({
                'id': user['id'] ?? '',
                'fullName': user['fullName'] ?? 'Unknown',
                'email': user['email'] ?? '',
                'isActive': user['isActive'] ?? false,
                'lockedApexCoins': user['lockedApexCoins'] ?? 0,
                'createdAt': user['createdAt'] ?? '',
                'level': level,
              });
            }
          }
          if (!mounted) return;
          setState(() {
            _referralUsers = levelUsers;
            _isReferralLoading = false;
          });
          _showReferralDetails(context, levelUsers);
          return;
        }
      }
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() {
          _isReferralLoading = false;
          _referralError = 'Authentication required.';
        });
        return;
      }
      final result = await TransactionService.fetchProfitShareHistory(
        token: token,
      );
      if (!mounted) return;
      if (result['success'] == true) {
        final data = result['data'] ?? {};
        final profitShares = (data['profitShares'] as List?) ?? [];
        final levelUsers = <Map<String, dynamic>>[];
        final seenUserIds = <String>{};
        for (var share in profitShares) {
          final referralPath = (share['referralPath'] as List?) ?? [];
          for (var pathItem in referralPath) {
            final user = pathItem is Map<String, dynamic> ? pathItem : {};
            final userLevel = _parseInt(user['level']);
            final userId = (user['userId'] ?? '').toString();
            if (userLevel == level &&
                userLevel > 0 &&
                userId.isNotEmpty &&
                !seenUserIds.contains(userId)) {
              seenUserIds.add(userId);
              levelUsers.add({
                'fullName': user['fullName'] ?? 'Unknown',
                'email': user['email'] ?? '',
                'level': level,
                'userId': userId,
              });
            }
          }
        }
        if (!mounted) return;
        setState(() {
          _referralUsers = levelUsers;
          _isReferralLoading = false;
        });
        _showReferralDetails(context, levelUsers);
      } else {
        setState(() {
          _isReferralLoading = false;
          _referralError = result['message'] ?? 'Failed to fetch users';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isReferralLoading = false;
        _referralError = 'Failed to load users.';
      });
    }
  }

  Future<void> _fetchReferralStats() async {
    if (!mounted) return;
    setState(() {
      _isStatsLoading = true;
      _statsError = null;
    });
    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() {
          _isStatsLoading = false;
          _statsError = 'Authentication required.';
        });
        return;
      }
      final result = await TransactionService.fetchReferralStats(token: token);
      if (!mounted) return;
      if (result['success'] == true) {
        setState(() {
          _referralStats = result['data'] ?? {};
          _isStatsLoading = false;
        });
      } else {
        setState(() {
          _isStatsLoading = false;
          _statsError = result['message'];
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isStatsLoading = false;
        _statsError = 'Failed to load referral stats.';
      });
    }
  }

  Future<void> _fetchBonusHistory() async {
    if (!mounted) return;
    setState(() {
      _isBonusLoading = true;
      _bonusError = null;
    });
    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() {
          _isBonusLoading = false;
          _bonusError = 'Authentication required.';
        });
        return;
      }
      final result = await TransactionService.fetchBonusHistory(token: token);
      if (!mounted) return;
      if (result['success'] == true) {
        setState(() {
          _bonusHistory = result['data'] ?? {};
          _isBonusLoading = false;
        });
      } else {
        setState(() {
          _isBonusLoading = false;
          _bonusError = result['message'];
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isBonusLoading = false;
        _bonusError = 'Failed to load bonus history.';
      });
    }
  }

  Future<void> _fetchReferralLevels() async {
    if (!mounted) return;
    setState(() {
      _isReferralLevelsLoading = true;
      _referralLevelsError = null;
    });
    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() {
          _isReferralLevelsLoading = false;
          _referralLevelsError = 'Authentication required.';
        });
        return;
      }
      final result = await TransactionService.fetchReferralLevels(token: token);
      if (!mounted) return;
      if (result['success'] == true) {
        setState(() {
          _referralLevels = result['data'] ?? {};
          _isReferralLevelsLoading = false;
        });
      } else {
        setState(() {
          _isReferralLevelsLoading = false;
          _referralLevelsError = result['message'];
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isReferralLevelsLoading = false;
        _referralLevelsError = 'Failed to load referral levels.';
      });
    }
  }

  int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    return int.tryParse(value.toString()) ?? 0;
  }

  // ignore: unused_element
  num _parseNum(dynamic value) {
    if (value == null) return 0;
    return num.tryParse(value.toString()) ?? 0;
  }

  String _maskPhone(String phone) {
    if (phone.isEmpty) return '';
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length <= 4) return phone;
    return '**** **** ${digits.substring(digits.length - 4)}';
  }

  String _formatDate(dynamic raw) {
    if (raw == null) return '';
    final parsed = DateTime.tryParse(raw.toString());
    if (parsed == null) return '';
    return '${parsed.day}/${parsed.month}/${parsed.year}';
  }

  String _extractReferralCode(Map<String, dynamic> stats) {
    try {
      return (stats['referralCode'] ?? '').toString();
    } catch (_) {
      return '';
    }
  }

  int _extractTotalUsers(Map<String, dynamic> stats) {
    try {
      final directReferrals = stats['directReferrals'] as Map<String, dynamic>?;
      return _parseInt(directReferrals?['total']);
    } catch (_) {
      return 0;
    }
  }

  int _extractTotalCountFromLevels(Map<String, dynamic> apiData) {
    try {
      final userInfo = apiData['userInfo'] as Map<String, dynamic>?;
      return _parseInt(userInfo?['totalTeamMembers']);
    } catch (_) {
      return 0;
    }
  }

  int _extractTotalBonusFromStats(Map<String, dynamic> stats) {
    try {
      final earnings = stats['earnings'] as Map<String, dynamic>?;
      return _parseInt(earnings?['totalBonusEarned']);
    } catch (_) {
      return 0;
    }
  }

  int _extractTotalBonusEarned(Map<String, dynamic> bonusHistory) {
    try {
      final summary = bonusHistory['summary'] as Map<String, dynamic>?;
      return _parseInt(summary?['totalBonusEarned']);
    } catch (_) {
      return 0;
    }
  }

  // ignore: unused_element
  int _extractTotalProfitShareEarned(Map<String, dynamic> history) {
    try {
      final summary = history['summary'] as Map<String, dynamic>?;
      return _parseInt(summary?['totalProfitShareEarned']);
    } catch (_) {
      return 0;
    }
  }

  int _getLevelMemberCount(int level) {
    try {
      final levels = (_referralLevels['levels'] as Map<String, dynamic>?) ?? {};
      final levelData = levels['level$level'] as Map<String, dynamic>?;
      if (levelData != null) {
        final members = levelData['members'] as Map<String, dynamic>?;
        return _parseInt(members?['total'] ?? 0);
      }
    } catch (_) {}
    if (level == 1) {
      final t = _extractTotalUsers(_referralStats);
      if (t > 0) return t;
    }
    try {
      final profitShares = (_profitShareHistory['profitShares'] as List?) ?? [];
      final seenUserIds = <String>{};
      for (var share in profitShares) {
        final referralPath = (share['referralPath'] as List?) ?? [];
        for (var pathItem in referralPath) {
          final user = pathItem is Map<String, dynamic> ? pathItem : {};
          final userLevel = _parseInt(user['level']);
          final userId = (user['userId'] ?? '').toString();
          if (userLevel == level && userLevel > 0 && userId.isNotEmpty) {
            seenUserIds.add(userId);
          }
        }
      }
      return seenUserIds.length;
    } catch (_) {
      return 0;
    }
  }

  bool _isLevelUnlocked(int level) {
    try {
      final earningStatus =
          (_referralLevels['earningStatus'] as Map<String, dynamic>?) ?? {};
      final unlockedLevels = _parseInt(earningStatus['unlockedLevels'] ?? 0);
      if (unlockedLevels > 0 && level <= unlockedLevels) return true;
      final levels = (_referralLevels['levels'] as Map<String, dynamic>?) ?? {};
      final levelData = levels['level$level'] as Map<String, dynamic>?;
      if (levelData != null) {
        final isUnlocked = levelData['isUnlocked'];
        if (isUnlocked is bool) return isUnlocked;
        return (levelData['unlockStatus'] ?? '').toString().toUpperCase() ==
            'UNLOCKED';
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  Map<String, dynamic>? _getLevelData(int level) {
    try {
      final levels = (_referralLevels['levels'] as Map<String, dynamic>?) ?? {};
      return levels['level$level'] as Map<String, dynamic>?;
    } catch (_) {
      return null;
    }
  }

  Map<String, String> _getCommissionPercentages(int level) {
    try {
      final levelData = _getLevelData(level);
      if (levelData != null) {
        final commission = levelData['commission'] as Map<String, dynamic>?;
        return {
          'bonus': (commission?['bonusPercentage'] ?? '0%').toString(),
          'profitShare': (commission?['profitSharePercentage'] ?? '0%')
              .toString(),
        };
      }
    } catch (_) {}
    final defaults = {
      1: {'bonus': '9%', 'profitShare': '10%'},
      2: {'bonus': '4%', 'profitShare': '7%'},
      3: {'bonus': '3%', 'profitShare': '6%'},
      4: {'bonus': '2%', 'profitShare': '5%'},
      5: {'bonus': '1%', 'profitShare': '2%'},
      6: {'bonus': '1%', 'profitShare': '1%'},
      7: {'bonus': '0%', 'profitShare': '1%'},
    };
    return defaults[level] ?? {'bonus': '0%', 'profitShare': '0.5%'};
  }

  String _getLevelSubtitle(int level) {
    try {
      final levelData = _getLevelData(level);
      return (levelData?['levelName'] ?? 'Network').toString();
    } catch (_) {
      if (level == 1) return 'Direct Referrals';
      if (level == 2) return 'Indirect Network';
      if (level <= 4) return 'Extended Network';
      return 'Deep Network';
    }
  }
}

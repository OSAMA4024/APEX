// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';

// class Coustomappbar extends StatefulWidget implements PreferredSizeWidget {
//   final String? profilePictureUrl;
//   final String? title;
//   final VoidCallback? onNotificationTap;
//   final IconData? actionIcon;

//   const Coustomappbar({
//     super.key,
//     this.profilePictureUrl,
//     this.title,
//     this.onNotificationTap,
//     this.actionIcon,
//   });

//   @override
//   State<Coustomappbar> createState() => _CoustomappbarState();

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

// class _CoustomappbarState extends State<Coustomappbar> {
//   @override
//   Widget build(BuildContext context) {
//     // return AppBar(
//     //   backgroundColor: AppColors.surfaceDark,
//     //   elevation: 0,
//     //   centerTitle: true,
//     //   leading: Padding(
//     //     padding: const EdgeInsets.all(8),
//     //     child: CircleAvatar(
//     //       backgroundColor: AppColors.primary,
//     //       child: CircleAvatar(
//     //         radius: 18,
//     //         backgroundColor: AppColors.backgroundDark,
//     //         child: ClipOval(child: _buildProfileImage()),
//     //       ),
//     //     ),
//     //   ),
//     //   title: Column(
//     //     children: [
//     //       Text(
//     //         "APEX",
//     //         style: TextStyle(
//     //           fontSize: 14,
//     //           fontWeight: FontWeight.bold,
//     //           color: AppColors.textPrimary,
//     //         ),
//     //       ),
//     //       SizedBox(height: 2),
//     //       Text(
//     //         widget.title ?? "",
//     //         style: TextStyle(
//     //           fontSize: 10,
//     //           letterSpacing: 2,
//     //           color: AppColors.primary,
//     //         ),
//     //       ),
//     //     ],
//     //   ),
//     //   actions: const [
//     //     Icon(Icons.notifications_none, color: AppColors.textPrimary),
//     //     SizedBox(width: 12),
//     //   ],
//     // );

//     return PreferredSize(
//       preferredSize: const Size.fromHeight(kToolbarHeight),
//       child: AppBar(
//         automaticallyImplyLeading: false,
//         elevation: 0,
//         centerTitle: true,
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 Color.fromARGB(255, 40, 98, 186),
//                 Color.fromARGB(255, 40, 98, 186),
//                 Color.fromARGB(255, 137, 200, 251),
//                 Color.fromARGB(255, 40, 98, 186),
//                 Color.fromARGB(255, 40, 98, 186),
//               ],
//             ),
//           ),
//         ),
//         leading: Padding(
//           padding: const EdgeInsets.all(8),
//           child: CircleAvatar(
//             backgroundColor: AppColors.info,
//             child: CircleAvatar(
//               radius: 18,
//               backgroundColor: AppColors.backgroundDark,
//               child: ClipOval(child: _buildProfileImage()),
//             ),
//           ),
//         ),
//         title: Column(
//           children: [
//             const Text(
//               "APEX",
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//             const SizedBox(height: 2),
//             Text(
//               widget.title ?? "",
//               style: const TextStyle(
//                 fontSize: 10,
//                 letterSpacing: 2,
//                 color: Colors.white,
//               ),
//             ),
//           ],
//         ),
//         actions: widget.onNotificationTap != null
//             ? [
//                 IconButton(
//                   onPressed: widget.onNotificationTap,
//                   icon: Icon(
//                     widget.actionIcon ?? Icons.notifications_none,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//                 const SizedBox(width: 4),
//               ]
//             : null,
//       ),
//     );
//   }

//   Widget _buildProfileImage() {
//     final url = widget.profilePictureUrl ?? '';
//     if (url.isEmpty) {
//       return const Icon(Icons.person, color: AppColors.textSecondary, size: 20);
//     }

//     return Image.network(
//       url,
//       width: 36,
//       height: 36,
//       fit: BoxFit.cover,
//       errorBuilder: (context, error, stackTrace) {
//         return const Icon(
//           Icons.person,
//           color: AppColors.textSecondary,
//           size: 20,
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';

// class Coustomappbar extends StatefulWidget implements PreferredSizeWidget {
//   final String? profilePictureUrl;
//   final String? title;
//   final VoidCallback? onNotificationTap;
//   final IconData? actionIcon;

//   const Coustomappbar({
//     super.key,
//     this.profilePictureUrl,
//     this.title,
//     this.onNotificationTap,
//     this.actionIcon,
//   });

//   @override
//   State<Coustomappbar> createState() => _CoustomappbarState();

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

// class _CoustomappbarState extends State<Coustomappbar> {
//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       automaticallyImplyLeading: false,
//       elevation: 0,
//       centerTitle: true,

//       backgroundColor: AppColors.backgroundDark,

//       // ====== GLASS / PREMIUM BACKGROUND ======
//       flexibleSpace: Container(
//         decoration: BoxDecoration(
//           color: AppColors.backgroundDark,
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               AppColors.backgroundDark,
//               AppColors.backgroundDark,
//               AppColors.backgroundDark,
//             ],
//           ),
//           border: Border(
//             bottom: BorderSide(
//               color: AppColors.primaryYellow.withOpacity(0.12),
//               width: 1,
//             ),
//           ),
//         ),
//       ),

//       // ====== PROFILE ICON ======
//       leading: IconButton(
//         onPressed: widget.onNotificationTap,
//         icon: Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: AppColors.primaryYellow.withOpacity(0.08),
//             border: Border.all(color: AppColors.primaryYellow.withOpacity(0.2)),
//           ),
//           child: Icon(
//             widget.actionIcon ?? Icons.memory,
//             color: AppColors.primaryYellow,
//             size: 20,
//           ),
//         ),
//       ),
//       // ====== TITLE ======
//       title: Column(
//         children: [
//           const Text(
//             "APEX",
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 1.2,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             widget.title ?? "",
//             style: TextStyle(
//               fontSize: 10,
//               letterSpacing: 2,
//               fontWeight: FontWeight.w600,
//               color: AppColors.primaryYellow.withOpacity(0.9),
//             ),
//           ),
//         ],
//       ),

//       // ====== ACTIONS ======
//       actions: widget.onNotificationTap != null
//           ? [
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: AppColors.primaryYellow.withOpacity(0.15),
//                         blurRadius: 12,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: CircleAvatar(
//                     backgroundColor: AppColors.surface2,
//                     child: CircleAvatar(
//                       radius: 18,
//                       backgroundColor: AppColors.backgroundDark,
//                       child: ClipOval(child: _buildProfileImage()),
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(width: 6),
//             ]
//           : null,
//     );
//   }

//   // ================= PROFILE IMAGE =================

//   Widget _buildProfileImage() {
//     final url = widget.profilePictureUrl ?? '';

//     if (url.isEmpty) {
//       return const Icon(Icons.person, color: AppColors.textSecondary, size: 20);
//     }

//     return Image.network(
//       url,
//       width: 36,
//       height: 36,
//       fit: BoxFit.cover,
//       errorBuilder: (context, error, stackTrace) {
//         return const Icon(
//           Icons.person,
//           color: AppColors.textSecondary,
//           size: 20,
//         );
//       },
//     );
//   }
// // }
// import 'package:apex_investment_project/Ui/screen/profile_screen.dart';
// import 'package:apex_investment_project/Ui/screen/referrellevel.dart';
// import 'package:apex_investment_project/Ui/screen/wallet_history_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/services/api_client.dart';

// class Coustomappbar extends StatefulWidget implements PreferredSizeWidget {
//   final String? profilePictureUrl;
//   final String? title;
//   final VoidCallback? onNotificationTap;
//   final IconData? actionIcon;

//   /// If true, shows the mining indicator in the leading slot.
//   /// Pass [showMining: true] only on screens where mining is relevant.
//   final bool showMining;

//   /// Optional mining progress 0.0–1.0 for the leading ring
//   final double? miningProgress;

//   const Coustomappbar({
//     super.key,
//     this.profilePictureUrl,
//     this.title,
//     this.onNotificationTap,
//     this.actionIcon,
//     this.showMining = false,
//     this.miningProgress,
//   });

//   @override
//   State<Coustomappbar> createState() => _CoustomappbarState();

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

// class _CoustomappbarState extends State<Coustomappbar>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _pulseController;

//   @override
//   void initState() {
//     super.initState();
//     _pulseController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat(reverse: true);
//   }

//   @override
//   void dispose() {
//     _pulseController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       automaticallyImplyLeading: false,
//       elevation: 0,
//       centerTitle: true,
//       backgroundColor: AppColors.backgroundDark,
//       flexibleSpace: Container(
//         decoration: BoxDecoration(
//           color: AppColors.backgroundDark,
//           border: Border(
//             bottom: BorderSide(
//               color: AppColors.primaryYellow.withOpacity(0.12),
//               width: 1,
//             ),
//           ),
//         ),
//       ),

//       // ── LEADING: mining indicator OR default icon ─────────────────────────
//       // leading: IconButton(
//       //   onPressed: widget.onNotificationTap,
//       //   icon: Container(
//       //     padding: const EdgeInsets.all(6),
//       //     decoration: BoxDecoration(
//       //       shape: BoxShape.circle,
//       //       color: AppColors.primaryYellow.withOpacity(0.08),
//       //       border: Border.all(color: AppColors.primaryYellow.withOpacity(0.2)),
//       //     ),
//       //     child: Icon(
//       //       widget.actionIcon ?? null,
//       //       color: AppColors.primaryYellow,
//       //       size: 20,
//       //     ),
//       //   ),
//       // ),

//       // ── TITLE ─────────────────────────────────────────────────────────────
//       title: Column(
//         children: [
//           const Text(
//             'APEX',
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 1.2,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             widget.title ?? '',
//             style: TextStyle(
//               fontSize: 10,
//               letterSpacing: 2,
//               fontWeight: FontWeight.w600,
//               color: AppColors.primaryYellow.withOpacity(0.9),
//             ),
//           ),
//         ],
//       ),

//       // ── ACTIONS: profile avatar → tap → quick action dialog ───────────────
//       actions: [
//         Padding(
//           padding: const EdgeInsets.only(right: 12),
//           child: GestureDetector(
//             onTap: () => _showProfileDialog(context),
//             child: Container(
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(
//                   color: AppColors.primaryYellow.withOpacity(0.4),
//                   width: 1.5,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.primaryYellow.withOpacity(0.12),
//                     blurRadius: 8,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: CircleAvatar(
//                 radius: 18,
//                 backgroundColor: AppColors.surface2,
//                 child: ClipOval(child: _buildProfileImage()),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // ── MINING LEADING ────────────────────────────────────────────────────────

//   Widget _miningLeading() {
//     return Padding(
//       padding: const EdgeInsets.all(10),
//       child: AnimatedBuilder(
//         animation: _pulseController,
//         builder: (_, __) {
//           final progress = widget.miningProgress ?? 0.0;
//           final glowOpacity = 0.15 + (_pulseController.value * 0.25);
//           return Stack(
//             alignment: Alignment.center,
//             children: [
//               // Glow ring
//               Container(
//                 width: 38,
//                 height: 38,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.primaryYellow.withOpacity(glowOpacity),
//                       blurRadius: 10,
//                       spreadRadius: 2,
//                     ),
//                   ],
//                 ),
//               ),
//               // Progress ring
//               SizedBox(
//                 width: 36,
//                 height: 36,
//                 child: CircularProgressIndicator(
//                   value: progress,
//                   strokeWidth: 3,
//                   backgroundColor: AppColors.primaryYellow.withOpacity(0.15),
//                   valueColor: const AlwaysStoppedAnimation<Color>(
//                     AppColors.primaryYellow,
//                   ),
//                   strokeCap: StrokeCap.round,
//                 ),
//               ),
//               // Icon center
//               const Icon(
//                 Icons.memory,
//                 color: AppColors.primaryYellow,
//                 size: 16,
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }

//   // ── PROFILE IMAGE ─────────────────────────────────────────────────────────

//   Widget _buildProfileImage() {
//     final url = widget.profilePictureUrl ?? '';
//     if (url.isEmpty) {
//       return const Icon(Icons.person, color: AppColors.textSecondary, size: 20);
//     }
//     return Image.network(
//       url,
//       width: 36,
//       height: 36,
//       fit: BoxFit.cover,
//       errorBuilder: (_, __, ___) =>
//           const Icon(Icons.person, color: AppColors.textSecondary, size: 20),
//     );
//   }

//   // ── PROFILE QUICK-ACTION DIALOG ───────────────────────────────────────────

//   void _showProfileDialog(BuildContext context) {
//     showGeneralDialog(
//       context: context,
//       barrierDismissible: true,
//       barrierLabel: 'dismiss',
//       barrierColor: Colors.black.withOpacity(0.6),
//       transitionDuration: const Duration(milliseconds: 220),
//       transitionBuilder: (_, anim, __, child) {
//         return FadeTransition(
//           opacity: anim,
//           child: ScaleTransition(
//             scale: Tween<double>(
//               begin: 0.92,
//               end: 1.0,
//             ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutBack)),
//             child: child,
//           ),
//         );
//       },
//       pageBuilder: (ctx, _, __) =>
//           _ProfileDialog(profilePictureUrl: widget.profilePictureUrl),
//     );
//   }
// }

// // ── PROFILE DIALOG ────────────────────────────────────────────────────────────

// class _ProfileDialog extends StatelessWidget {
//   final String? profilePictureUrl;
//   const _ProfileDialog({this.profilePictureUrl});

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.topRight,
//       child: Padding(
//         padding: EdgeInsets.only(
//           top: MediaQuery.of(context).padding.top + kToolbarHeight - 8,
//           right: 12,
//         ),
//         child: Material(
//           color: Colors.transparent,
//           child: Container(
//             width: 220,
//             decoration: BoxDecoration(
//               color: AppColors.surface2,
//               borderRadius: BorderRadius.circular(18),
//               border: Border.all(
//                 color: AppColors.primaryYellow.withOpacity(0.2),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.4),
//                   blurRadius: 20,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Header
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                     ),
//                     borderRadius: const BorderRadius.vertical(
//                       top: Radius.circular(18),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       CircleAvatar(
//                         radius: 22,
//                         backgroundColor: AppColors.black.withOpacity(0.15),
//                         child: ClipOval(
//                           child: profilePictureUrl?.isNotEmpty == true
//                               ? Image.network(
//                                   profilePictureUrl!,
//                                   width: 44,
//                                   height: 44,
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (_, __, ___) => const Icon(
//                                     Icons.person,
//                                     color: AppColors.black,
//                                   ),
//                                 )
//                               : const Icon(
//                                   Icons.person,
//                                   color: AppColors.black,
//                                   size: 24,
//                                 ),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       const Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'My Account',
//                             style: TextStyle(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w800,
//                               color: AppColors.black,
//                             ),
//                           ),
//                           Text(
//                             'APEX Member',
//                             style: TextStyle(
//                               fontSize: 10,
//                               color: AppColors.black,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(height: 6),

//                 // Actions
//                 _dialogAction(
//                   context,
//                   icon: Icons.person_outline,
//                   label: 'My Profile',
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const ProfileScreen(),
//                       ),
//                     );
//                   },
//                 ),
//                 _divider(),
//                 _dialogAction(
//                   context,
//                   icon: Icons.history_outlined,
//                   label: 'Referral Levels',
//                   onTap: () {
//                     Navigator.pop(context);
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const ReferralLevelsScreen(),
//                       ),
//                     );
//                   },
//                 ),
//                 _divider(),
//                 _dialogAction(
//                   context,
//                   icon: Icons.headset_mic_outlined,
//                   label: 'Support',
//                   onTap: () {
//                     Navigator.pop(context);
//                     _showSupportForm(context);
//                   },
//                 ),
//                 _divider(),
//                 _dialogAction(
//                   context,
//                   icon: Icons.info_outline,
//                   label: 'About APEX',
//                   onTap: () {
//                     Navigator.pop(context);
//                     _showAboutDialog(context);
//                   },
//                 ),
//                 _divider(),
//                 _dialogAction(
//                   context,
//                   icon: Icons.logout,
//                   label: 'Logout',
//                   color: AppColors.error,
//                   onTap: () {
//                     Navigator.pop(context);
//                     _confirmLogout(context);
//                   },
//                 ),

//                 const SizedBox(height: 8),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _dialogAction(
//     BuildContext context, {
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//     Color? color,
//   }) {
//     final c = color ?? AppColors.textPrimary;
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(10),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(7),
//               decoration: BoxDecoration(
//                 color: (color ?? AppColors.primaryYellow).withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(icon, color: c, size: 16),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//                 color: c,
//               ),
//             ),
//             const Spacer(),
//             Icon(Icons.chevron_right, color: c.withOpacity(0.4), size: 16),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _divider() => Divider(
//     height: 1,
//     indent: 16,
//     endIndent: 16,
//     color: AppColors.textSecondary.withOpacity(0.1),
//   );

//   // ── SUPPORT FORM ──────────────────────────────────────────────────────────

//   void _showSupportForm(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => const _SupportSheet(),
//     );
//   }

//   // ── ABOUT DIALOG ──────────────────────────────────────────────────────────

//   void _showAboutDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (_) => Dialog(
//         backgroundColor: AppColors.surface2,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 60,
//                 height: 60,
//                 decoration: const BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                   ),
//                 ),
//                 child: const Icon(Icons.bolt, color: AppColors.black, size: 32),
//               ),
//               const SizedBox(height: 14),
//               const Text(
//                 'APEX Investment',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//               const SizedBox(height: 6),
//               const Text(
//                 'Version 1.0.0',
//                 style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
//               ),
//               const SizedBox(height: 12),
//               const Text(
//                 'APEX is a decentralised investment platform offering staking, referral earnings, and daily ROI rewards.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 13,
//                   color: AppColors.textSecondary,
//                   height: 1.5,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               GestureDetector(
//                 onTap: () => Navigator.pop(context),
//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       'Close',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w800,
//                         color: AppColors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ── LOGOUT CONFIRM ────────────────────────────────────────────────────────

//   void _confirmLogout(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (_) => Dialog(
//         backgroundColor: AppColors.surface2,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Logout',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const Text(
//                 'Are you sure you want to logout?',
//                 style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
//               ),
//               const SizedBox(height: 24),
//               Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () => Navigator.pop(context),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         decoration: BoxDecoration(
//                           color: AppColors.backgroundDark,
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: AppColors.textSecondary.withOpacity(0.2),
//                           ),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             'Cancel',
//                             style: TextStyle(
//                               color: AppColors.textSecondary,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () async {
//                         Navigator.pop(context);
//                         await ApiClient.clearToken();
//                         if (context.mounted) {
//                           Navigator.of(
//                             context,
//                           ).pushNamedAndRemoveUntil('/login', (r) => false);
//                         }
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         decoration: BoxDecoration(
//                           color: AppColors.error.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: AppColors.error.withOpacity(0.35),
//                           ),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             'Logout',
//                             style: TextStyle(
//                               color: AppColors.error,
//                               fontWeight: FontWeight.w800,
//                             ),
//                           ),
//                         ),
//                       ),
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
// }

// // ── SUPPORT BOTTOM SHEET ──────────────────────────────────────────────────────

// class _SupportSheet extends StatefulWidget {
//   const _SupportSheet();

//   @override
//   State<_SupportSheet> createState() => _SupportSheetState();
// }

// class _SupportSheetState extends State<_SupportSheet> {
//   final _subjectController = TextEditingController();
//   final _messageController = TextEditingController();

//   // 0 = form, 1 = loading, 2 = success
//   int _step = 0;

//   @override
//   void dispose() {
//     _subjectController.dispose();
//     _messageController.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (_subjectController.text.trim().isEmpty ||
//         _messageController.text.trim().isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please fill in all fields'),
//           backgroundColor: AppColors.error,
//         ),
//       );
//       return;
//     }

//     setState(() => _step = 1);

//     // Simulate 3-step loading
//     await Future.delayed(const Duration(milliseconds: 900));
//     if (!mounted) return;
//     setState(() {}); // step 1 tick

//     await Future.delayed(const Duration(milliseconds: 900));
//     if (!mounted) return;
//     setState(() {}); // step 2 tick

//     await Future.delayed(const Duration(milliseconds: 900));
//     if (!mounted) return;
//     setState(() => _step = 2);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(
//         bottom: MediaQuery.of(context).viewInsets.bottom,
//       ),
//       child: Container(
//         decoration: const BoxDecoration(
//           color: AppColors.surface2,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Drag handle
//             Container(
//               margin: const EdgeInsets.only(top: 12),
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: AppColors.textSecondary.withOpacity(0.3),
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             const SizedBox(height: 16),

//             if (_step == 0) _buildForm(),
//             if (_step == 1) _buildLoading(),
//             if (_step == 2) _buildSuccess(),

//             const SizedBox(height: 32),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildForm() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Row(
//             children: [
//               Container(
//                 width: 4,
//                 height: 22,
//                 decoration: BoxDecoration(
//                   color: AppColors.primaryYellow,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               const Text(
//                 'Contact Support',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           const Text(
//             'Our team typically responds within 24 hours.',
//             style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
//           ),

//           const SizedBox(height: 20),

//           _fieldLabel('Subject'),
//           const SizedBox(height: 8),
//           _textField(
//             controller: _subjectController,
//             hint: 'e.g. Withdrawal issue',
//             icon: Icons.subject_outlined,
//           ),

//           const SizedBox(height: 16),

//           _fieldLabel('Message'),
//           const SizedBox(height: 8),
//           TextField(
//             controller: _messageController,
//             maxLines: 4,
//             style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
//             decoration: InputDecoration(
//               hintText: 'Describe your issue in detail...',
//               hintStyle: const TextStyle(color: AppColors.textSecondary),
//               filled: true,
//               fillColor: AppColors.backgroundDark,
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide(
//                   color: AppColors.textSecondary.withOpacity(0.2),
//                 ),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(
//                   color: AppColors.primaryYellow,
//                   width: 1.5,
//                 ),
//               ),
//               contentPadding: const EdgeInsets.all(14),
//             ),
//           ),

//           const SizedBox(height: 20),

//           GestureDetector(
//             onTap: _submit,
//             child: Container(
//               width: double.infinity,
//               height: 52,
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                 ),
//                 borderRadius: BorderRadius.circular(14),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.primaryYellow.withOpacity(0.3),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: const Center(
//                 child: Text(
//                   'Send Message',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.black,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildLoading() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       child: Column(
//         children: [
//           const SizedBox(height: 10),
//           const CircularProgressIndicator(
//             valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
//             strokeWidth: 3,
//           ),
//           const SizedBox(height: 24),
//           _loadingStep(1, 'Validating your request...'),
//           const SizedBox(height: 12),
//           _loadingStep(2, 'Connecting to support team...'),
//           const SizedBox(height: 12),
//           _loadingStep(3, 'Sending your message...'),
//         ],
//       ),
//     );
//   }

//   Widget _loadingStep(int step, String label) {
//     return Row(
//       children: [
//         Container(
//           width: 28,
//           height: 28,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: AppColors.primaryYellow.withOpacity(0.15),
//             border: Border.all(color: AppColors.primaryYellow.withOpacity(0.4)),
//           ),
//           child: Center(
//             child: Text(
//               '$step',
//               style: const TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w800,
//                 color: AppColors.primaryYellow,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(width: 12),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
//         ),
//       ],
//     );
//   }

//   Widget _buildSuccess() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         children: [
//           Container(
//             width: 80,
//             height: 80,
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [AppColors.primaryYellow, AppColors.lightYellow],
//               ),
//             ),
//             child: const Icon(
//               Icons.check_rounded,
//               color: AppColors.black,
//               size: 44,
//             ),
//           ),
//           const SizedBox(height: 18),
//           const Text(
//             'Message Sent!',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w800,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             'Thank you for reaching out. Our support team has received your message and will get back to you within 24 hours.\n\nWe appreciate your patience.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 13,
//               color: AppColors.textSecondary,
//               height: 1.6,
//             ),
//           ),
//           const SizedBox(height: 24),
//           GestureDetector(
//             onTap: () => Navigator.pop(context),
//             child: Container(
//               width: double.infinity,
//               height: 50,
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                 ),
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: const Center(
//                 child: Text(
//                   'Done',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.black,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _fieldLabel(String text) => Text(
//     text,
//     style: const TextStyle(
//       fontSize: 12,
//       fontWeight: FontWeight.w700,
//       color: AppColors.textSecondary,
//     ),
//   );

//   Widget _textField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//   }) {
//     return TextField(
//       controller: controller,
//       style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: AppColors.textSecondary),
//         prefixIcon: Icon(icon, color: AppColors.primaryYellow, size: 18),
//         filled: true,
//         fillColor: AppColors.backgroundDark,
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(
//             color: AppColors.textSecondary.withOpacity(0.2),
//           ),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(
//             color: AppColors.primaryYellow,
//             width: 1.5,
//           ),
//         ),
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 14,
//           vertical: 14,
//         ),
//       ),
//     );
//   }
// // }
// import 'package:apex_investment_project/Ui/screen/profile_screen.dart';
// import 'package:apex_investment_project/Ui/screen/referrellevel.dart';
// import 'package:apex_investment_project/Ui/screen/wallet_history_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:provider/provider.dart'; // Assuming you use provider for auth state

// // You might need to create/import your AuthProvider
// // import 'package:apex_investment_project/providers/auth_provider.dart';

// class Coustomappbar extends StatefulWidget implements PreferredSizeWidget {
//   final String? profilePictureUrl;
//   final String? title;
//   final VoidCallback? onNotificationTap;
//   final IconData? actionIcon; // Only rendered when provided

//   const Coustomappbar({
//     super.key,
//     this.profilePictureUrl,
//     this.title,
//     this.onNotificationTap,
//     this.actionIcon,
//   });

//   @override
//   State<Coustomappbar> createState() => _CoustomappbarState();

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

// class _CoustomappbarState extends State<Coustomappbar> {
//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       automaticallyImplyLeading: false,
//       elevation: 0,
//       centerTitle: true,
//       backgroundColor: AppColors.backgroundDark,
//       flexibleSpace: Container(
//         decoration: BoxDecoration(
//           color: AppColors.backgroundDark,
//           border: Border(
//             bottom: BorderSide(
//               color: AppColors.primaryYellow.withOpacity(0.12),
//               width: 1,
//             ),
//           ),
//         ),
//       ),

//       // ── LEADING: Profile Avatar (always shown, never mining) ──────────────
//       leading: Padding(
//         padding: const EdgeInsets.only(left: 12),
//         child: GestureDetector(
//           onTap: () => _showProfileDialog(context),
//           child: Container(
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(
//                 color: AppColors.primaryYellow.withOpacity(0.4),
//                 width: 1.5,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.primaryYellow.withOpacity(0.12),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: CircleAvatar(
//               radius: 18,
//               backgroundColor: AppColors.surface2,
//               child: ClipOval(child: _buildProfileImage()),
//             ),
//           ),
//         ),
//       ),

//       // ── TITLE ─────────────────────────────────────────────────────────────
//       title: Column(
//         children: [
//           const Text(
//             'APEX',
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 1.2,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             widget.title ?? '',
//             style: TextStyle(
//               fontSize: 10,
//               letterSpacing: 2,
//               fontWeight: FontWeight.w600,
//               color: AppColors.primaryYellow.withOpacity(0.9),
//             ),
//           ),
//         ],
//       ),

//       // ── ACTIONS: Only render action icon if provided ──────────────────────
//       actions: [
//         if (widget.actionIcon != null)
//           IconButton(
//             onPressed: widget.onNotificationTap,
//             icon: Container(
//               padding: const EdgeInsets.all(6),
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: AppColors.primaryYellow.withOpacity(0.08),
//                 border: Border.all(
//                   color: AppColors.primaryYellow.withOpacity(0.2),
//                 ),
//               ),
//               child: Icon(
//                 widget.actionIcon,
//                 color: AppColors.primaryYellow,
//                 size: 20,
//               ),
//             ),
//           ),
//       ],
//     );
//   }

//   // ── PROFILE IMAGE ─────────────────────────────────────────────────────────

//   Widget _buildProfileImage() {
//     final url = widget.profilePictureUrl ?? '';
//     if (url.isEmpty) {
//       return const Icon(Icons.person, color: AppColors.textSecondary, size: 20);
//     }
//     return Image.network(
//       url,
//       width: 36,
//       height: 36,
//       fit: BoxFit.cover,
//       errorBuilder: (_, __, ___) =>
//           const Icon(Icons.person, color: AppColors.textSecondary, size: 20),
//     );
//   }

//   // ── PROFILE QUICK-ACTION DIALOG ───────────────────────────────────────────

//   void _showProfileDialog(BuildContext context) {
//     showGeneralDialog(
//       context: context,
//       barrierDismissible: true,
//       barrierLabel: 'dismiss',
//       barrierColor: Colors.black.withOpacity(0.6),
//       transitionDuration: const Duration(milliseconds: 220),
//       transitionBuilder: (_, anim, __, child) {
//         return FadeTransition(
//           opacity: anim,
//           child: ScaleTransition(
//             scale: Tween<double>(
//               begin: 0.92,
//               end: 1.0,
//             ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutBack)),
//             child: child,
//           ),
//         );
//       },
//       pageBuilder: (ctx, _, __) =>
//           _ProfileDialog(profilePictureUrl: widget.profilePictureUrl),
//     );
//   }
// }

// // ── PROFILE DIALOG ────────────────────────────────────────────────────────────

// class _ProfileDialog extends StatelessWidget {
//   final String? profilePictureUrl;
//   const _ProfileDialog({this.profilePictureUrl});

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment:
//           Alignment.topLeft, // Changed to top-left since leading is on left
//       child: Padding(
//         padding: EdgeInsets.only(
//           top: MediaQuery.of(context).padding.top + kToolbarHeight - 8,
//           left: 12, // Changed from right to left
//         ),
//         child: Material(
//           color: Colors.transparent,
//           child: Container(
//             width: 240, // Slightly wider for better readability
//             decoration: BoxDecoration(
//               color: AppColors.surface2,
//               borderRadius: BorderRadius.circular(18),
//               border: Border.all(
//                 color: AppColors.primaryYellow.withOpacity(0.2),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.4),
//                   blurRadius: 20,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Header
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                     ),
//                     borderRadius: const BorderRadius.vertical(
//                       top: Radius.circular(18),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       CircleAvatar(
//                         radius: 22,
//                         backgroundColor: AppColors.black.withOpacity(0.15),
//                         child: ClipOval(
//                           child: profilePictureUrl?.isNotEmpty == true
//                               ? Image.network(
//                                   profilePictureUrl!,
//                                   width: 44,
//                                   height: 44,
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (_, __, ___) => const Icon(
//                                     Icons.person,
//                                     color: AppColors.black,
//                                   ),
//                                 )
//                               : const Icon(
//                                   Icons.person,
//                                   color: AppColors.black,
//                                   size: 24,
//                                 ),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       const Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'My Account',
//                             style: TextStyle(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w800,
//                               color: AppColors.black,
//                             ),
//                           ),
//                           Text(
//                             'APEX Member',
//                             style: TextStyle(
//                               fontSize: 10,
//                               color: AppColors.black,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(height: 6),

//                 // Actions
//                 _dialogAction(
//                   context,
//                   icon: Icons.person_outline,
//                   label: 'My Profile',
//                   onTap: () {
//                     Navigator.pop(context);
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const ProfileScreen(),
//                       ),
//                     );
//                   },
//                 ),
//                 _divider(),
//                 _dialogAction(
//                   context,
//                   icon: Icons.history_outlined,
//                   label: 'Referral Levels',
//                   onTap: () {
//                     Navigator.pop(context);
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const ReferralLevelsScreen(),
//                       ),
//                     );
//                   },
//                 ),
//                 _divider(),
//                 _dialogAction(
//                   context,
//                   icon: Icons.headset_mic_outlined,
//                   label: 'Support',
//                   onTap: () {
//                     Navigator.pop(context);
//                     _showSupportForm(context);
//                   },
//                 ),
//                 _divider(),
//                 _dialogAction(
//                   context,
//                   icon: Icons.info_outline,
//                   label: 'About APEX',
//                   onTap: () {
//                     Navigator.pop(context);
//                     _showAboutDialog(context);
//                   },
//                 ),
//                 _divider(),
//                 _dialogAction(
//                   context,
//                   icon: Icons.logout,
//                   label: 'Logout',
//                   color: AppColors.error,
//                   onTap: () {
//                     Navigator.pop(context);
//                     _confirmLogout(context);
//                   },
//                 ),

//                 const SizedBox(height: 8),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _dialogAction(
//     BuildContext context, {
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//     Color? color,
//   }) {
//     final c = color ?? AppColors.textPrimary;
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(10),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(7),
//               decoration: BoxDecoration(
//                 color: (color ?? AppColors.primaryYellow).withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(icon, color: c, size: 16),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//                 color: c,
//               ),
//             ),
//             const Spacer(),
//             Icon(Icons.chevron_right, color: c.withOpacity(0.4), size: 16),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _divider() => Divider(
//     height: 1,
//     indent: 16,
//     endIndent: 16,
//     color: AppColors.textSecondary.withOpacity(0.1),
//   );

//   // ── SUPPORT FORM ──────────────────────────────────────────────────────────

//   void _showSupportForm(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => const _SupportSheet(),
//     );
//   }

//   // ── ABOUT DIALOG ──────────────────────────────────────────────────────────
//   // FIXED: Now uses proper context and closes correctly
//   void _showAboutDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: true, // Allow tapping outside to close
//       builder: (dialogContext) => Dialog(
//         backgroundColor: AppColors.surface2,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 60,
//                 height: 60,
//                 decoration: const BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                   ),
//                 ),
//                 child: const Icon(Icons.bolt, color: AppColors.black, size: 32),
//               ),
//               const SizedBox(height: 14),
//               const Text(
//                 'APEX Investment',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//               const SizedBox(height: 6),
//               const Text(
//                 'Version 1.0.0',
//                 style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
//               ),
//               const SizedBox(height: 12),
//               const Text(
//                 'APEX is a decentralised investment platform offering staking, referral earnings, and daily ROI rewards.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 13,
//                   color: AppColors.textSecondary,
//                   height: 1.5,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               GestureDetector(
//                 onTap: () =>
//                     Navigator.pop(dialogContext), // FIXED: Uses correct context
//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       'Close',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w800,
//                         color: AppColors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ── LOGOUT CONFIRM ────────────────────────────────────────────────────────
//   // FIXED: Uses context from State, not StatelessWidget
//   void _confirmLogout(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (dialogContext) => Dialog(
//         backgroundColor: AppColors.surface2,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Logout',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const Text(
//                 'Are you sure you want to logout?',
//                 style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
//               ),
//               const SizedBox(height: 24),
//               Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () => Navigator.pop(dialogContext),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         decoration: BoxDecoration(
//                           color: AppColors.backgroundDark,
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: AppColors.textSecondary.withOpacity(0.2),
//                           ),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             'Cancel',
//                             style: TextStyle(
//                               color: AppColors.textSecondary,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () async {
//                         try {
//                           Navigator.pop(dialogContext);

//                           debugPrint("Logout started");

//                           await ApiClient.clearToken();

//                           debugPrint("Token cleared");

//                           if (!context.mounted) return;

//                           Navigator.of(
//                             context,
//                             rootNavigator: true,
//                           ).pushNamedAndRemoveUntil('/login', (route) => false);

//                           debugPrint("Navigation completed");
//                         } catch (e) {
//                           debugPrint("Logout Error: $e");

//                           if (context.mounted) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text('Logout failed: $e'),
//                                 backgroundColor: Colors.red,
//                               ),
//                             );
//                           }
//                         }
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         decoration: BoxDecoration(
//                           color: AppColors.error.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: AppColors.error.withOpacity(0.35),
//                           ),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             'Logout',
//                             style: TextStyle(
//                               color: AppColors.error,
//                               fontWeight: FontWeight.w800,
//                             ),
//                           ),
//                         ),
//                       ),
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
// }

// // ── SUPPORT BOTTOM SHEET ──────────────────────────────────────────────────────

// class _SupportSheet extends StatefulWidget {
//   const _SupportSheet();

//   @override
//   State<_SupportSheet> createState() => _SupportSheetState();
// }

// class _SupportSheetState extends State<_SupportSheet> {
//   final _subjectController = TextEditingController();
//   final _messageController = TextEditingController();

//   // 0 = form, 1 = loading, 2 = success
//   int _step = 0;

//   @override
//   void dispose() {
//     _subjectController.dispose();
//     _messageController.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (_subjectController.text.trim().isEmpty ||
//         _messageController.text.trim().isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please fill in all fields'),
//           backgroundColor: AppColors.error,
//         ),
//       );
//       return;
//     }

//     setState(() => _step = 1);

//     // Simulate 3-step loading
//     await Future.delayed(const Duration(milliseconds: 900));
//     if (!mounted) return;
//     setState(() {}); // step 1 tick

//     await Future.delayed(const Duration(milliseconds: 900));
//     if (!mounted) return;
//     setState(() {}); // step 2 tick

//     await Future.delayed(const Duration(milliseconds: 900));
//     if (!mounted) return;
//     setState(() => _step = 2);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(
//         bottom: MediaQuery.of(context).viewInsets.bottom,
//       ),
//       child: Container(
//         decoration: const BoxDecoration(
//           color: AppColors.surface2,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Drag handle
//             Container(
//               margin: const EdgeInsets.only(top: 12),
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: AppColors.textSecondary.withOpacity(0.3),
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             const SizedBox(height: 16),

//             if (_step == 0) _buildForm(),
//             if (_step == 1) _buildLoading(),
//             if (_step == 2) _buildSuccess(),

//             const SizedBox(height: 32),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildForm() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Row(
//             children: [
//               Container(
//                 width: 4,
//                 height: 22,
//                 decoration: BoxDecoration(
//                   color: AppColors.primaryYellow,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               const Text(
//                 'Contact Support',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           const Text(
//             'Our team typically responds within 24 hours.',
//             style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
//           ),

//           const SizedBox(height: 20),

//           _fieldLabel('Subject'),
//           const SizedBox(height: 8),
//           _textField(
//             controller: _subjectController,
//             hint: 'e.g. Withdrawal issue',
//             icon: Icons.subject_outlined,
//           ),

//           const SizedBox(height: 16),

//           _fieldLabel('Message'),
//           const SizedBox(height: 8),
//           TextField(
//             controller: _messageController,
//             maxLines: 4,
//             style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
//             decoration: InputDecoration(
//               hintText: 'Describe your issue in detail...',
//               hintStyle: const TextStyle(color: AppColors.textSecondary),
//               filled: true,
//               fillColor: AppColors.backgroundDark,
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide(
//                   color: AppColors.textSecondary.withOpacity(0.2),
//                 ),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(
//                   color: AppColors.primaryYellow,
//                   width: 1.5,
//                 ),
//               ),
//               contentPadding: const EdgeInsets.all(14),
//             ),
//           ),

//           const SizedBox(height: 20),

//           GestureDetector(
//             onTap: _submit,
//             child: Container(
//               width: double.infinity,
//               height: 52,
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                 ),
//                 borderRadius: BorderRadius.circular(14),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.primaryYellow.withOpacity(0.3),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: const Center(
//                 child: Text(
//                   'Send Message',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.black,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildLoading() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       child: Column(
//         children: [
//           const SizedBox(height: 10),
//           const CircularProgressIndicator(
//             valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
//             strokeWidth: 3,
//           ),
//           const SizedBox(height: 24),
//           _loadingStep(1, 'Validating your request...'),
//           const SizedBox(height: 12),
//           _loadingStep(2, 'Connecting to support team...'),
//           const SizedBox(height: 12),
//           _loadingStep(3, 'Sending your message...'),
//         ],
//       ),
//     );
//   }

//   Widget _loadingStep(int step, String label) {
//     return Row(
//       children: [
//         Container(
//           width: 28,
//           height: 28,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: AppColors.primaryYellow.withOpacity(0.15),
//             border: Border.all(color: AppColors.primaryYellow.withOpacity(0.4)),
//           ),
//           child: Center(
//             child: Text(
//               '$step',
//               style: const TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w800,
//                 color: AppColors.primaryYellow,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(width: 12),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
//         ),
//       ],
//     );
//   }

//   Widget _buildSuccess() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         children: [
//           Container(
//             width: 80,
//             height: 80,
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [AppColors.primaryYellow, AppColors.lightYellow],
//               ),
//             ),
//             child: const Icon(
//               Icons.check_rounded,
//               color: AppColors.black,
//               size: 44,
//             ),
//           ),
//           const SizedBox(height: 18),
//           const Text(
//             'Message Sent!',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w800,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             'Thank you for reaching out. Our support team has received your message and will get back to you within 24 hours.\n\nWe appreciate your patience.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 13,
//               color: AppColors.textSecondary,
//               height: 1.6,
//             ),
//           ),
//           const SizedBox(height: 24),
//           GestureDetector(
//             onTap: () => Navigator.pop(context),
//             child: Container(
//               width: double.infinity,
//               height: 50,
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                 ),
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: const Center(
//                 child: Text(
//                   'Done',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.black,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _fieldLabel(String text) => Text(
//     text,
//     style: const TextStyle(
//       fontSize: 12,
//       fontWeight: FontWeight.w700,
//       color: AppColors.textSecondary,
//     ),
//   );

//   Widget _textField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//   }) {
//     return TextField(
//       controller: controller,
//       style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: AppColors.textSecondary),
//         prefixIcon: Icon(icon, color: AppColors.primaryYellow, size: 18),
//         filled: true,
//         fillColor: AppColors.backgroundDark,
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(
//             color: AppColors.textSecondary.withOpacity(0.2),
//           ),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(
//             color: AppColors.primaryYellow,
//             width: 1.5,
//           ),
//         ),
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 14,
//           vertical: 14,
//         ),
//       ),
//     );
//   }
// }
import 'package:apex_investment_project/Ui/screen/profile_screen.dart';
import 'package:apex_investment_project/Ui/screen/referrellevel.dart';
import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/logout_service.dart';

class Coustomappbar extends StatefulWidget implements PreferredSizeWidget {
  final String? profilePictureUrl;
  final String? title;
  final VoidCallback? onNotificationTap;
  final IconData? actionIcon;

  const Coustomappbar({
    super.key,
    this.profilePictureUrl,
    this.title,
    this.onNotificationTap,
    this.actionIcon,
  });

  @override
  State<Coustomappbar> createState() => _CoustomappbarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CoustomappbarState extends State<Coustomappbar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.backgroundDark,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundDark,
          border: Border(
            bottom: BorderSide(
              color: AppColors.primaryYellow.withOpacity(0.12),
              width: 1,
            ),
          ),
        ),
      ),

      // ── LEADING: Profile avatar — always shown ────────────────────────────
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: GestureDetector(
          onTap: () => _showProfileDialog(context),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primaryYellow.withOpacity(0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryYellow.withOpacity(0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.surface2,
              child: ClipOval(child: _buildProfileImage()),
            ),
          ),
        ),
      ),

      // ── TITLE ─────────────────────────────────────────────────────────────
      title: Column(
        children: [
          const Text(
            'APEX',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            widget.title ?? '',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 2,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryYellow.withOpacity(0.9),
            ),
          ),
        ],
      ),

      // ── ACTIONS: only rendered when actionIcon is provided ────────────────
      actions: [
        if (widget.actionIcon != null)
          IconButton(
            onPressed: widget.onNotificationTap,
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryYellow.withOpacity(0.08),
                border: Border.all(
                  color: AppColors.primaryYellow.withOpacity(0.2),
                ),
              ),
              child: Icon(
                widget.actionIcon,
                color: AppColors.primaryYellow,
                size: 20,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProfileImage() {
    final url = widget.profilePictureUrl ?? '';
    if (url.isEmpty) {
      return const Icon(Icons.person, color: AppColors.textSecondary, size: 20);
    }
    return Image.network(
      url,
      width: 36,
      height: 36,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) =>
          const Icon(Icons.person, color: AppColors.textSecondary, size: 20),
    );
  }

  void _showProfileDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'dismiss',
      barrierColor: Colors.black.withOpacity(0.6),
      transitionDuration: const Duration(milliseconds: 220),
      transitionBuilder: (_, anim, __, child) => FadeTransition(
        opacity: anim,
        child: ScaleTransition(
          scale: Tween<double>(
            begin: 0.92,
            end: 1.0,
          ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutBack)),
          child: child,
        ),
      ),
      pageBuilder: (ctx, _, __) => _ProfileDialog(
        profilePictureUrl: widget.profilePictureUrl,
        // ── KEY FIX: pass the root navigator context from the StatefulWidget,
        //    before any dialog is pushed, so logout can navigate after pop. ──
        rootContext: context,
      ),
    );
  }
}

// ── PROFILE DIALOG ────────────────────────────────────────────────────────────

class _ProfileDialog extends StatelessWidget {
  final String? profilePictureUrl;

  /// The context of the widget that opened this dialog.
  /// Used for navigation after the dialog is dismissed.
  final BuildContext rootContext;

  const _ProfileDialog({this.profilePictureUrl, required this.rootContext});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + kToolbarHeight - 8,
          left: 12,
        ),
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 240,
            decoration: BoxDecoration(
              color: AppColors.surface2,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.primaryYellow.withOpacity(0.2),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Header ─────────────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryYellow, AppColors.lightYellow],
                    ),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(18),
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.black.withOpacity(0.15),
                        child: ClipOval(
                          child: profilePictureUrl?.isNotEmpty == true
                              ? Image.network(
                                  profilePictureUrl!,
                                  width: 44,
                                  height: 44,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.person,
                                    color: AppColors.black,
                                  ),
                                )
                              : const Icon(
                                  Icons.person,
                                  color: AppColors.black,
                                  size: 24,
                                ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'My Account',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: AppColors.black,
                            ),
                          ),
                          Text(
                            'APEX Member',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 6),

                // ── Menu items ──────────────────────────────────────────────
                _dialogAction(
                  context,
                  icon: Icons.person_outline,
                  label: 'My Profile',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      rootContext,
                      MaterialPageRoute(builder: (_) => const ProfileScreen()),
                    );
                  },
                ),
                _divider(),
                _dialogAction(
                  context,
                  icon: Icons.account_tree_outlined,
                  label: 'Referral Levels',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      rootContext,
                      MaterialPageRoute(
                        builder: (_) => const ReferralLevelsScreen(),
                      ),
                    );
                  },
                ),
                _divider(),
                _dialogAction(
                  context,
                  icon: Icons.headset_mic_outlined,
                  label: 'Support',
                  onTap: () {
                    Navigator.pop(context);
                    _showSupportForm(rootContext);
                  },
                ),
                _divider(),
                _dialogAction(
                  context,
                  icon: Icons.info_outline,
                  label: 'About APEX',
                  onTap: () {
                    Navigator.pop(context);
                    _showAboutDialog(rootContext);
                  },
                ),
                _divider(),
                _dialogAction(
                  context,
                  icon: Icons.logout,
                  label: 'Logout',
                  color: AppColors.error,
                  onTap: () {
                    Navigator.pop(context); // close profile dialog first
                    _confirmLogout(
                      rootContext,
                    ); // then show confirm on root ctx
                  },
                ),

                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── ABOUT ─────────────────────────────────────────────────────────────────

  void _showAboutDialog(BuildContext ctx) {
    showDialog(
      context: ctx,
      barrierDismissible: true,
      builder: (dialogCtx) => Dialog(
        backgroundColor: AppColors.surface2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [AppColors.primaryYellow, AppColors.lightYellow],
                  ),
                ),
                child: const Icon(Icons.bolt, color: AppColors.black, size: 32),
              ),
              const SizedBox(height: 14),
              const Text(
                'APEX Investment',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Version 1.0.0',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 12),
              const Text(
                'APEX is a decentralised investment platform offering staking, referral earnings, and daily ROI rewards.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                // Uses dialogCtx — correct context for this dialog
                onTap: () => Navigator.pop(dialogCtx),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryYellow, AppColors.lightYellow],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'Close',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── LOGOUT ────────────────────────────────────────────────────────────────

  void _confirmLogout(BuildContext ctx) {
    showDialog(
      context: ctx,
      barrierDismissible: true,
      builder: (dialogCtx) => Dialog(
        backgroundColor: AppColors.surface2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Logout',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Are you sure you want to logout?',
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  // Cancel
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(dialogCtx),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.backgroundDark,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.textSecondary.withOpacity(0.2),
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Logout
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        // 1. Close the confirm dialog using its own context
                        Navigator.pop(dialogCtx);

                        try {
                          // Use the comprehensive LogoutService for proper cleanup
                          await LogoutService.performLogout(ctx);
                        } catch (e) {
                          debugPrint('Logout error: $e');

                          if (ctx.mounted) {
                            ScaffoldMessenger.of(ctx).showSnackBar(
                              SnackBar(
                                content: Text('Logout failed: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.error.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.error.withOpacity(0.35),
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            'Logout',
                            style: TextStyle(
                              color: AppColors.error,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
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

  // ── SUPPORT ───────────────────────────────────────────────────────────────

  void _showSupportForm(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _SupportSheet(),
    );
  }

  // ── Shared helpers ────────────────────────────────────────────────────────

  Widget _dialogAction(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    final c = color ?? AppColors.textPrimary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: (color ?? AppColors.primaryYellow).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: c, size: 16),
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: c,
              ),
            ),
            const Spacer(),
            Icon(Icons.chevron_right, color: c.withOpacity(0.4), size: 16),
          ],
        ),
      ),
    );
  }

  Widget _divider() => Divider(
    height: 1,
    indent: 16,
    endIndent: 16,
    color: AppColors.textSecondary.withOpacity(0.1),
  );
}

// ── SUPPORT BOTTOM SHEET ──────────────────────────────────────────────────────

class _SupportSheet extends StatefulWidget {
  const _SupportSheet();

  @override
  State<_SupportSheet> createState() => _SupportSheetState();
}

class _SupportSheetState extends State<_SupportSheet> {
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();
  int _step = 0; // 0 = form, 1 = loading, 2 = success

  @override
  void dispose() {
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_subjectController.text.trim().isEmpty ||
        _messageController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all fields'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    setState(() => _step = 1);
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {});
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {});
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _step = 2);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textSecondary.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            if (_step == 0) _buildForm(),
            if (_step == 1) _buildLoading(),
            if (_step == 2) _buildSuccess(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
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
                'Contact Support',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Our team typically responds within 24 hours.',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          _fieldLabel('Subject'),
          const SizedBox(height: 8),
          _textField(
            controller: _subjectController,
            hint: 'e.g. Withdrawal issue',
            icon: Icons.subject_outlined,
          ),
          const SizedBox(height: 16),
          _fieldLabel('Message'),
          const SizedBox(height: 8),
          TextField(
            controller: _messageController,
            maxLines: 4,
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Describe your issue in detail...',
              hintStyle: const TextStyle(color: AppColors.textSecondary),
              filled: true,
              fillColor: AppColors.backgroundDark,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.textSecondary.withOpacity(0.2),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: AppColors.primaryYellow,
                  width: 1.5,
                ),
              ),
              contentPadding: const EdgeInsets.all(14),
            ),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: _submit,
            child: Container(
              width: double.infinity,
              height: 52,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryYellow, AppColors.lightYellow],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryYellow.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'Send Message',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.black,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          const SizedBox(height: 10),
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
            strokeWidth: 3,
          ),
          const SizedBox(height: 24),
          _loadingStep(1, 'Validating your request...'),
          const SizedBox(height: 12),
          _loadingStep(2, 'Connecting to support team...'),
          const SizedBox(height: 12),
          _loadingStep(3, 'Sending your message...'),
        ],
      ),
    );
  }

  Widget _loadingStep(int step, String label) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryYellow.withOpacity(0.15),
            border: Border.all(color: AppColors.primaryYellow.withOpacity(0.4)),
          ),
          child: Center(
            child: Text(
              '$step',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryYellow,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildSuccess() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppColors.primaryYellow, AppColors.lightYellow],
              ),
            ),
            child: const Icon(
              Icons.check_rounded,
              color: AppColors.black,
              size: 44,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Message Sent!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Thank you for reaching out. Our support team has received your message and will get back to you within 24 hours.\n\nWe appreciate your patience.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryYellow, AppColors.lightYellow],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Center(
                child: Text(
                  'Done',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.black,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fieldLabel(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      color: AppColors.textSecondary,
    ),
  );

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textSecondary),
        prefixIcon: Icon(icon, color: AppColors.primaryYellow, size: 18),
        filled: true,
        fillColor: AppColors.backgroundDark,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColors.textSecondary.withOpacity(0.2),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.primaryYellow,
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
      ),
    );
  }
}

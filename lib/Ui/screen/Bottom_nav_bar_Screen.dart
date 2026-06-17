// import 'package:apex_investment_project/Ui/screen/home_screen.dart';
// import 'package:apex_investment_project/Ui/screen/profile_screen.dart';
// import 'package:apex_investment_project/Ui/screen/stake_screen.dart';
// import 'package:apex_investment_project/Ui/screen/transaction/transaction_details_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';

// class BottomNav extends StatefulWidget {
//   final int initialIndex;

//   const BottomNav({super.key, this.initialIndex = 0});

//   @override
//   State<BottomNav> createState() => _BottomNavState();
// }

// class _BottomNavState extends State<BottomNav> {
//   late int _page;
//   final List<Widget> _screens = const [
//     HomeScreen(),
//     // MiningScreen(), // 0
//     //RankScreen(), // 1
//     TransactionDetailsScreen(),
//     StakeScreen(), // 3
//     ProfileScreen(), // 4
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _page = widget.initialIndex;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       body: _screens[_page],
//       bottomNavigationBar: CurvedNavigationBar(
//         index: _page,
//         height: 70,
//         backgroundColor: Colors.transparent,
//         color: AppColors.backgroundDark,
//         buttonBackgroundColor: AppColors.primary,
//         animationDuration: const Duration(milliseconds: 300),

//         items: [
//           _navItem(Icons.dashboard, "HOME", 0),
//           _navItem(Icons.military_tech, "Deposite", 1),

//           _navItem(Icons.account_balance, "STAKE", 3),
//           _navItem(Icons.person, "PROFILE", 4),
//         ],

//         onTap: (index) {
//           setState(() => _page = index);
//         },
//       ),
//     );
//   }

//   /// Normal Nav Item
//   Widget _navItem(IconData icon, String label, int index) {
//     final bool isActive = _page == index;

//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(
//           icon,
//           color: isActive ? AppColors.textPrimary : AppColors.textSecondary,
//           size: 22,
//         ),
//         SizedBox(height: isActive ? 1 : 4),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: isActive ? 7 : 12,
//             fontWeight: FontWeight.bold,
//             color: isActive ? AppColors.textPrimary : AppColors.textSecondary,
//           ),
//         ),
//       ],
//     );
//   }
// // }
// import 'dart:ui';
// import 'package:apex_investment_project/Ui/screen/home_screen.dart';
// import 'package:apex_investment_project/Ui/screen/profile_screen.dart';
// import 'package:apex_investment_project/Ui/screen/rank_screen.dart';
// import 'package:apex_investment_project/Ui/screen/stake_screen.dart';
// import 'package:apex_investment_project/Ui/screen/transaction/transaction_details_screen.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:flutter/material.dart';

// class BottomNav extends StatefulWidget {
//   final int initialIndex;

//   const BottomNav({super.key, this.initialIndex = 0});

//   @override
//   State<BottomNav> createState() => _BottomNavState();
// }

// class _BottomNavState extends State<BottomNav> {
//   late int _page;

//   final List<Widget> _screens = const [
//     HomeScreen(),
//     RankScreen(),
//     StakeScreen(),
//     ProfileScreen(),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _page = widget.initialIndex;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final bottomSystemInset = MediaQuery.viewPaddingOf(context).bottom;
//     const baseBottomSpacing = 16.0;

//     return Scaffold(
//       extendBody: true,
//       resizeToAvoidBottomInset: false,
//       backgroundColor: Colors.transparent,
//       body: _screens[_page],
//       bottomNavigationBar: Padding(
//         padding: EdgeInsets.fromLTRB(
//           8,
//           0,
//           8,
//           baseBottomSpacing + bottomSystemInset,
//         ),
//         child: _glassNavbar(),
//       ),
//     );
//   }

//   // ================= GLASS NAVBAR =================

//   Widget _glassNavbar() {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(28),
//       child: BackdropFilter(
//         filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
//         child: Container(
//           height: 72,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(28),
//             color: AppColors.primaryYellow.withOpacity(0.08),
//             border: Border.all(color: AppColors.borderSoft, width: 1.2),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.black.withOpacity(0.35),
//                 blurRadius: 30,
//                 spreadRadius: -5,
//                 offset: const Offset(0, 12),
//               ),
//             ],
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               _glassItem(Icons.dashboard, "HOME", 0),
//               _glassItem(Icons.military_tech, "RANK", 1),
//               _glassItem(Icons.account_balance, "STAKE", 2),
//               _glassItem(Icons.person, "PROFILE", 3),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ================= NAV ITEM =================

//   Widget _glassItem(IconData icon, String label, int index) {
//     final bool isActive = _page == index;

//     return GestureDetector(
//       onTap: () => setState(() => _page = index),
//       child: SizedBox(
//         width: 70,
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 250),
//               height: 40,
//               width: 40,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: isActive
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
//                 boxShadow: isActive
//                     ? [
//                         BoxShadow(
//                           color: AppColors.primaryYellow.withOpacity(0.6),
//                           blurRadius: 18,
//                           spreadRadius: 1,
//                         ),
//                       ]
//                     : [],
//               ),
//               child: Icon(
//                 icon,
//                 color: isActive ? AppColors.black : AppColors.textMuted,
//                 size: 21,
//               ),
//             ),
//             const SizedBox(height: 3),
//             Text(
//               label,
//               maxLines: 1,
//               overflow: TextOverflow.fade,
//               softWrap: false,
//               style: TextStyle(
//                 fontSize: 9,
//                 fontWeight: FontWeight.w600,
//                 color: isActive ? AppColors.primaryYellow : AppColors.textMuted,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:ui';

import 'package:apex_investment_project/Ui/screen/mining_screen.dart';
import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';

import 'package:apex_investment_project/Ui/screen/home_screen.dart';
import 'package:apex_investment_project/Ui/screen/profile_screen.dart';
import 'package:apex_investment_project/Ui/screen/rank_screen.dart';
import 'package:apex_investment_project/Ui/screen/stake_screen.dart';

class BottomNav extends StatefulWidget {
  final int initialIndex;

  const BottomNav({super.key, this.initialIndex = 0});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late int _page;

  final List<Widget> _screens = const [
    HomeScreen(),
    RankScreen(),
    StakeScreen(),
    MiningScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _page = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.backgroundDark,
      resizeToAvoidBottomInset: false,
      body: _screens[_page],
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(12, 0, 12, bottomInset + 14),
        child: _glassNavbar(),
      ),
    );
  }

  Widget _glassNavbar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          height: 76,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),

            color: AppColors.surface2.withOpacity(0.88),

            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primaryYellow.withOpacity(0.04),
                Colors.transparent,
              ],
            ),

            border: Border.all(
              color: AppColors.primaryYellow.withOpacity(0.15),
              width: 1,
            ),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 30,
                spreadRadius: -5,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(icon: Icons.dashboard_rounded, label: "HOME", index: 0),
              _navItem(
                icon: Icons.workspace_premium_rounded,
                label: "RANK",
                index: 1,
              ),
              _navItem(
                icon: Icons.account_balance_wallet_rounded,
                label: "STAKE",
                index: 2,
              ),
              _navItem(icon: Icons.memory, label: "Mining", index: 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isActive = _page == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _page = index;
        });
      },
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,

              height: 44,
              width: 44,

              decoration: isActive
                  ? BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primaryYellow,
                          AppColors.lightYellow,
                          AppColors.primaryYellow,
                        ],
                      ),
                      border: Border.all(
                        color: AppColors.primaryYellow,
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryYellow.withOpacity(0.35),
                          blurRadius: 20,
                          spreadRadius: 0,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    )
                  : BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.backgroundDark.withOpacity(0.5),
                    ),

              child: Icon(
                icon,
                size: 22,
                color: isActive ? AppColors.black : AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.fade,
              softWrap: false,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: isActive
                    ? AppColors.primaryYellow
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

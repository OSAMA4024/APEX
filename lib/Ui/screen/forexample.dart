// import 'package:flutter/material.dart';

// class ReferralScreen extends StatelessWidget {
//   const ReferralScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: const Text('My Referrals'),
//         backgroundColor: Colors.black,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             /// 🔹 TOP SUMMARY
//             Row(
//               children: [
//                 _summaryCard('Direct\nReferrals', '5'),
//                 const SizedBox(width: 10),
//                 _summaryCard('Total\nTeam', '18'),
//                 const SizedBox(width: 10),
//                 _summaryCard('Team\nEarnings', '320 APEX'),
//               ],
//             ),

//             const SizedBox(height: 20),

//             /// 🔹 REFERRAL CODE
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade900,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.white12),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Your Referral Code',
//                         style: TextStyle(color: Colors.white54),
//                       ),
//                       SizedBox(height: 6),
//                       Text(
//                         'F2AB711A',
//                         style: TextStyle(
//                           color: Colors.greenAccent,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       IconButton(
//                         onPressed: () {},
//                         icon: const Icon(Icons.copy, color: Colors.white),
//                       ),
//                       IconButton(
//                         onPressed: () {},
//                         icon: const Icon(Icons.share, color: Colors.white),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),

//             /// 🔹 REFERRAL LIST HEADER
//             _tableHeader(),

//             const SizedBox(height: 10),

//             /// 🔹 REFERRAL LIST
//             Expanded(
//               child: ListView.builder(
//                 itemCount: 6,
//                 itemBuilder: (context, index) {
//                   return _referralRow(
//                     name: 'User ${index + 1}',
//                     level: index == 0
//                         ? 'L1'
//                         : index < 3
//                         ? 'L2'
//                         : 'L3',
//                     coins: '${(index + 1) * 120}',
//                     date: '05 Feb 2026',
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔹 SUMMARY CARD
//   Widget _summaryCard(String title, String value) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: Colors.grey.shade900,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.white12),
//         ),
//         child: Column(
//           children: [
//             Text(
//               value,
//               style: const TextStyle(
//                 color: Colors.greenAccent,
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: Colors.white54),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔹 TABLE HEADER
//   Widget _tableHeader() {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade800,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: const Row(
//         children: [
//           Expanded(
//             child: Text('Name', style: TextStyle(color: Colors.white)),
//           ),
//           Expanded(
//             child: Text('Level', style: TextStyle(color: Colors.white)),
//           ),
//           Expanded(
//             child: Text('Coins', style: TextStyle(color: Colors.white)),
//           ),
//           Expanded(
//             child: Text('Joined', style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 ROW
//   Widget _referralRow({
//     required String name,
//     required String level,
//     required String coins,
//     required String date,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade900,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(name, style: const TextStyle(color: Colors.white)),
//           ),
//           Expanded(
//             child: Text(level, style: const TextStyle(color: Colors.orange)),
//           ),
//           Expanded(
//             child: Text(
//               coins,
//               style: const TextStyle(color: Colors.greenAccent),
//             ),
//           ),
//           Expanded(
//             child: Text(date, style: const TextStyle(color: Colors.white54)),
//           ),
//         ],
//       ),
//     );
//   }
// }
// Static MLM Referral Tree UI (Flutter)
// Tree-style diagram with username + level

import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';

class ReferralTreeScreen extends StatelessWidget {
  ReferralTreeScreen({super.key});
  final _receiverController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        title: const Text('Referral Tree'),
        backgroundColor: AppColors.backgroundDark,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _userNode('You', 'L0', isRoot: true),
            const SizedBox(height: 20),
            _inputCard(
              title: 'RECIPIENT ID',
              hint: "Enter recipient's ID or email",
              icon: Icons.person,
              controller: _receiverController,
            ),
          ],
        ),
      ),
    );
  }

  Widget _subTree({
    required String parent,
    required String level,
    required List<List<String>> children,
  }) {
    return Column(
      children: [
        _userNode(parent, level),
        const SizedBox(height: 10),
        Row(
          children: children
              .map(
                (c) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: _userNode(c[0], c[1], small: true),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _userNode(
    String name,
    String level, {
    bool isRoot = false,
    bool small = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: small ? 10 : 14,
        horizontal: small ? 14 : 20,
      ),
      decoration: BoxDecoration(
        color: isRoot ? AppColors.success : AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.highlight),
      ),
      child: Column(
        children: [
          Text(
            name,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: small ? 12 : 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            level,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: small ? 10 : 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputCard({
    required String title,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(color: Colors.white.withOpacity(0.1)),
                  ),
                ),
                child: Icon(icon, color: AppColors.mutedText, size: 20),
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: keyboardType,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: const TextStyle(color: AppColors.textSecondary),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

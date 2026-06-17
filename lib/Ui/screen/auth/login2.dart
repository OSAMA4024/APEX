// import 'package:apex_investment_project/core/theme/apptheme.dart';
// import 'package:flutter/material.dart';
// import 'package:lucide_icons/lucide_icons.dart';

// class LogintwoScreen extends StatefulWidget {
//   const LogintwoScreen({super.key});

//   @override
//   State<LogintwoScreen> createState() => _LogintwoScreenState();
// }

// class _LogintwoScreenState extends State<LogintwoScreen> {
//   bool showPassword = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ApexTheme.background,
//       body: Stack(
//         children: [
//           /// 🔴 Primary Glow
//           Positioned(
//             top: -120,
//             left: -80,
//             child: _glow(720, ApexTheme.primary.withOpacity(0.05)),
//           ),

//           /// 🟢 Success Glow
//           Positioned(
//             bottom: -120,
//             right: -80,
//             child: _glow(720, ApexTheme.apexSuccess.withOpacity(0.005)),
//           ),

//           Center(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   /// Icon Box
//                   Container(
//                     height: 64,
//                     width: 64,
//                     decoration: BoxDecoration(
//                       color: ApexTheme.primary.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(16),
//                       border: Border.all(
//                         color: ApexTheme.primary.withOpacity(0.3),
//                       ),
//                     ),
//                     child: const Icon(
//                       LucideIcons.logIn,
//                       color: ApexTheme.primary,
//                       size: 32,
//                     ),
//                   ),

//                   const SizedBox(height: 16),

//                   /// Title
//                   const Text(
//                     "Welcome Back",
//                     style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
//                   ),

//                   const SizedBox(height: 6),

//                   const Text(
//                     "Sign in to APEX Admin Dashboard",
//                     style: TextStyle(color: ApexTheme.mutedForeground),
//                   ),

//                   const SizedBox(height: 32),

//                   /// Card
//                   Container(
//                     width: 380, // max-w-md
//                     padding: const EdgeInsets.all(24),
//                     decoration: BoxDecoration(
//                       color: ApexTheme.card,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: ApexTheme.border),
//                       boxShadow: [
//                         BoxShadow(
//                           color: ApexTheme.primary.withOpacity(0.15),
//                           blurRadius: 40,
//                           spreadRadius: -10,
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         /// Email
//                         const Text("Email Address"),
//                         const SizedBox(height: 6),
//                         _input(hint: "admin@apex.com", icon: LucideIcons.mail),

//                         const SizedBox(height: 18),

//                         /// Password
//                         const Text("Password"),
//                         const SizedBox(height: 6),
//                         TextField(
//                           obscureText: !showPassword,
//                           decoration: InputDecoration(
//                             hintText: "••••••••",
//                             prefixIcon: const Icon(LucideIcons.lock, size: 18),
//                             suffixIcon: IconButton(
//                               icon: Icon(
//                                 showPassword
//                                     ? LucideIcons.eyeOff
//                                     : LucideIcons.eye,
//                                 size: 18,
//                               ),
//                               onPressed: () =>
//                                   setState(() => showPassword = !showPassword),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 12),

//                         /// Forgot
//                         Align(
//                           alignment: Alignment.centerRight,
//                           child: TextButton(
//                             onPressed: () {},
//                             child: const Text(
//                               "Forgot password?",
//                               style: TextStyle(color: ApexTheme.primary),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 8),

//                         /// Button
//                         SizedBox(
//                           width: double.infinity,
//                           height: 44, // h-11
//                           child: ElevatedButton.icon(
//                             onPressed: () {},
//                             icon: const Icon(LucideIcons.logIn, size: 18),
//                             label: const Text("Sign In"),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: ApexTheme.primary,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 16),

//                         /// Signup
//                         Center(
//                           child: RichText(
//                             text: const TextSpan(
//                               text: "Don't have an account? ",
//                               style: TextStyle(
//                                 color: ApexTheme.mutedForeground,
//                               ),
//                               children: [
//                                 TextSpan(
//                                   text: "Create Account",
//                                   style: TextStyle(
//                                     color: ApexTheme.primary,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   const Text(
//                     "© 2024 APEX Platform. All rights reserved.",
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: ApexTheme.mutedForeground,
//                     ),
//                   ),

//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _input({required String hint, IconData? icon}) {
//     return TextField(
//       decoration: InputDecoration(
//         hintText: hint,
//         prefixIcon: icon != null ? Icon(icon, size: 18) : null,
//       ),
//     );
//   }

//   Widget _glow(double size, Color color) {
//     return Container(
//       height: size,
//       width: size,
//       decoration: BoxDecoration(shape: BoxShape.circle, color: color),
//     );
//   }
// }

// // import 'package:apex_investment_project/Ui/screen/kyc_gate_screen.dart';
// // import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
// // import 'package:flutter/material.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import 'package:provider/provider.dart';
// // import 'package:apex_investment_project/viewmodels/profile_view_model.dart';
// // import 'package:apex_investment_project/Ui/screen/referrellevel.dart';
// // import 'package:apex_investment_project/services/api_client.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:intl_phone_field/intl_phone_field.dart';
// // import 'package:intl_phone_field/country_picker_dialog.dart';
// // import 'dart:io';
// // import '../../../core/theme/appcolors.dart';

// // class ProfileScreen extends StatefulWidget {
// //   const ProfileScreen({super.key});

// //   @override
// //   State<ProfileScreen> createState() => _ProfileScreenState();
// // }

// // class _ProfileScreenState extends State<ProfileScreen> {
// //   @override
// //   void initState() {
// //     super.initState();
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       context.read<ProfileViewModel>().fetchProfile();
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final viewModel = context.watch<ProfileViewModel>();

// //     return Scaffold(
// //       backgroundColor: AppColors.backgroundDark,
// //       body: SafeArea(
// //         child: viewModel.isLoading
// //             ? const Center(
// //                 child: CircularProgressIndicator(color: AppColors.primary),
// //               )
// //             : RefreshIndicator(
// //                 onRefresh: viewModel.refresh,
// //                 color: AppColors.primary,
// //                 child: SingleChildScrollView(
// //                   physics: const AlwaysScrollableScrollPhysics(),
// //                   padding: const EdgeInsets.all(16),
// //                   child: Column(
// //                     children: [
// //                       _profileHeader(viewModel),
// //                       const SizedBox(height: 24),
// //                       _statsCards(viewModel),
// //                       const SizedBox(height: 24),
// //                       _referralCodeSection(viewModel, context),
// //                       const SizedBox(height: 24),
// //                       _userInfoSection(viewModel),
// //                       const SizedBox(height: 24),
// //                       _accountStatusSection(viewModel),
// //                       const SizedBox(height: 24),
// //                       _logoutSection(context),
// //                       const SizedBox(height: 120),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //       ),
// //     );
// //   }

// //   Widget _referralCodeSection(
// //     ProfileViewModel viewModel,
// //     BuildContext context,
// //   ) {
// //     return GestureDetector(
// //       onTap: () {
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (context) => const ReferralLevelsScreen()),
// //         );
// //       },
// //       child: Container(
// //         padding: const EdgeInsets.all(16),
// //         decoration: BoxDecoration(
// //           gradient: LinearGradient(
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //             colors: [
// //               AppColors.primaryYellow,
// //               AppColors.primaryYellow,
// //               AppColors.lightYellow,
// //               AppColors.primaryYellow,
// //               AppColors.primaryYellow,
// //             ],
// //           ),
// //           borderRadius: BorderRadius.circular(16),
// //           border: Border.all(color: AppColors.borderSoft),
// //         ),
// //         child: Row(
// //           children: [
// //             Container(
// //               padding: const EdgeInsets.all(8),
// //               decoration: BoxDecoration(
// //                 color: AppColors.primaryYellow.withOpacity(0.1),
// //                 borderRadius: BorderRadius.circular(8),
// //               ),
// //               child: Icon(
// //                 Icons.card_giftcard,
// //                 color: AppColors.success,
// //                 size: 20,
// //               ),
// //             ),
// //             const SizedBox(width: 16),
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     'Your Referral Code',
// //                     style: GoogleFonts.inter(
// //                       fontSize: 12,
// //                       color: AppColors.mutedText,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 2),
// //                   Text(
// //                     viewModel.referralCode.isNotEmpty
// //                         ? viewModel.referralCode
// //                         : 'Loading...',
// //                     style: GoogleFonts.inter(
// //                       fontSize: 14,
// //                       fontWeight: FontWeight.w600,
// //                       color: AppColors.textPrimary,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _profileHeader(ProfileViewModel viewModel) {
// //     return Container(
// //       padding: const EdgeInsets.all(24),
// //       decoration: BoxDecoration(
// //         gradient: LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [
// //             Color(0xFF2862BA),
// //             Color(0xFF2862BA),
// //             Color(0xFF89C8FB),
// //             Color(0xFF2862BA),
// //             Color(0xFF2862BA),
// //           ],
// //         ),
// //         borderRadius: BorderRadius.circular(20),
// //         boxShadow: [
// //           BoxShadow(
// //             color: AppColors.primary.withOpacity(0.3),
// //             blurRadius: 20,
// //             offset: const Offset(0, 10),
// //           ),
// //         ],
// //       ),
// //       child: Stack(
// //         children: [
// //           Column(
// //             children: [
// //               CircleAvatar(
// //                 radius: 50,
// //                 backgroundColor: Colors.white,
// //                 backgroundImage: viewModel.profilePictureUrl.isNotEmpty
// //                     ? NetworkImage(viewModel.profilePictureUrl)
// //                     : null,
// //                 child: viewModel.profilePictureUrl.isEmpty
// //                     ? Text(
// //                         viewModel.fullName.isNotEmpty
// //                             ? viewModel.fullName[0].toUpperCase()
// //                             : 'A',
// //                         style: GoogleFonts.inter(
// //                           fontSize: 40,
// //                           fontWeight: FontWeight.bold,
// //                           color: AppColors.primary,
// //                         ),
// //                       )
// //                     : null,
// //               ),
// //               const SizedBox(height: 16),
// //               Text(
// //                 viewModel.fullName,
// //                 style: GoogleFonts.inter(
// //                   fontSize: 24,
// //                   fontWeight: FontWeight.bold,
// //                   color: AppColors.textPrimary,
// //                 ),
// //                 textAlign: TextAlign.center,
// //               ),
// //               const SizedBox(height: 4),
// //               Text(
// //                 viewModel.email,
// //                 style: GoogleFonts.inter(
// //                   fontSize: 14,
// //                   color: AppColors.textSecondary,
// //                 ),
// //                 textAlign: TextAlign.center,
// //               ),
// //             ],
// //           ),
// //           Positioned(
// //             top: 70,
// //             right: 30,
// //             child: GestureDetector(
// //               onTap: () => _showEditProfileDialog(context, viewModel),
// //               child: Container(
// //                 padding: const EdgeInsets.all(8),
// //                 decoration: BoxDecoration(
// //                   shape: BoxShape.circle,
// //                   gradient: AppColors.surfaceGradient, // ✅ yahan hona chahiye
// //                 ),
// //                 child: const Icon(Icons.edit, color: Colors.white, size: 18),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _statsCards(ProfileViewModel viewModel) {
// //     return Row(
// //       children: [
// //         Expanded(
// //           child: _statCard(
// //             'Total Balance',
// //             '${viewModel.apexCoins.toStringAsFixed(2)} APEX',
// //             Icons.account_balance_wallet,
// //           ),
// //         ),
// //         const SizedBox(width: 12),
// //         Expanded(
// //           child: GestureDetector(
// //             onTap: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                   builder: (context) => ChangeNotifierProvider(
// //                     create: (context) => KycViewModel(),
// //                     child: const KycGateScreen(),
// //                   ),
// //                 ),
// //               );
// //             },
// //             child: _statCard(
// //               'KYC Status',
// //               viewModel.isKycVerified ? 'Verified' : 'Unverified',
// //               viewModel.isKycVerified ? Icons.verified : Icons.pending,
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _statCard(String label, String value, IconData icon) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         gradient: LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [
// //             Color(0xFF2862BA),
// //             Color(0xFF2862BA),
// //             Color(0xFF89C8FB),
// //             Color(0xFF2862BA),
// //             Color(0xFF2862BA),
// //           ],
// //         ),
// //         borderRadius: BorderRadius.circular(16),
// //         border: Border.all(color: AppColors.border.withOpacity(0.3)),
// //       ),
// //       child: Column(
// //         children: [
// //           Icon(icon, color: Colors.green, size: 28),
// //           const SizedBox(height: 8),
// //           Text(
// //             value,
// //             style: GoogleFonts.inter(
// //               fontSize: 20,
// //               fontWeight: FontWeight.bold,
// //               color: AppColors.textPrimary,
// //             ),
// //           ),
// //           const SizedBox(height: 4),
// //           Text(
// //             label,
// //             style: GoogleFonts.inter(fontSize: 12, color: AppColors.mutedText),
// //             textAlign: TextAlign.center,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _userInfoSection(ProfileViewModel viewModel) {
// //     return Container(
// //       padding: const EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         gradient: LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [
// //             Color(0xFF2862BA),
// //             Color(0xFF2862BA),
// //             Color(0xFF89C8FB),
// //             Color(0xFF2862BA),
// //             Color(0xFF2862BA),
// //           ],
// //         ),
// //         borderRadius: BorderRadius.circular(16),
// //         border: Border.all(color: AppColors.border.withOpacity(0.3)),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text(
// //             'Personal Information',
// //             style: GoogleFonts.inter(
// //               fontSize: 18,
// //               fontWeight: FontWeight.bold,
// //               color: AppColors.textPrimary,
// //             ),
// //           ),
// //           const SizedBox(height: 16),
// //           _infoRow(Icons.person, 'Full Name', viewModel.fullName),
// //           _infoDivider(),
// //           _infoRow(Icons.email, 'Email', viewModel.email),
// //           _infoDivider(),
// //           _infoRow(Icons.phone, 'Phone Number', viewModel.phoneNumber),
// //           _infoDivider(),
// //           _infoRow(
// //             Icons.credit_card,
// //             'CNIC',
// //             viewModel.userData?['cnic'] ?? 'N/A',
// //           ),
// //           _infoDivider(),
// //           _infoRow(
// //             Icons.admin_panel_settings,
// //             'Role',
// //             (viewModel.userData?['role'] ?? 'user').toString().toUpperCase(),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _infoRow(IconData icon, String label, String value) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 12),
// //       child: Row(
// //         children: [
// //           Container(
// //             padding: const EdgeInsets.all(8),
// //             decoration: BoxDecoration(
// //               color: AppColors.primary.withOpacity(0.1),
// //               borderRadius: BorderRadius.circular(8),
// //             ),
// //             child: Icon(icon, color: Colors.green, size: 20),
// //           ),
// //           const SizedBox(width: 16),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   label,
// //                   style: GoogleFonts.inter(
// //                     fontSize: 12,
// //                     color: AppColors.mutedText,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 2),
// //                 Text(
// //                   value,
// //                   style: GoogleFonts.inter(
// //                     fontSize: 14,
// //                     fontWeight: FontWeight.w600,
// //                     color: AppColors.textPrimary,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _infoDivider() {
// //     return Divider(color: AppColors.border.withOpacity(0.2), height: 1);
// //   }

// //   Widget _accountStatusSection(ProfileViewModel viewModel) {
// //     final isVerified = viewModel.userData?['isVerified'] ?? false;
// //     final createdAt = viewModel.userData?['createdAt'] ?? '';

// //     // Check if user has active staking positions from roiData
// //     bool hasActiveStaking = false;
// //     final roiData = viewModel.userData?['roiData'];
// //     if (roiData != null && roiData['lockedEntries'] is List) {
// //       final entries = roiData['lockedEntries'] as List;
// //       hasActiveStaking = entries.any((entry) => entry['status'] == 'active');
// //     }

// //     return Container(
// //       padding: const EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         gradient: LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [
// //             Color(0xFF2862BA),
// //             Color(0xFF2862BA),
// //             Color(0xFF89C8FB),
// //             Color(0xFF2862BA),
// //             Color(0xFF2862BA),
// //           ],
// //         ),
// //         borderRadius: BorderRadius.circular(16),
// //         border: Border.all(color: AppColors.border.withOpacity(0.3)),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text(
// //             'Account Status',
// //             style: GoogleFonts.inter(
// //               fontSize: 18,
// //               fontWeight: FontWeight.bold,
// //               color: AppColors.textPrimary,
// //             ),
// //           ),
// //           const SizedBox(height: 16),
// //           Row(
// //             children: [
// //               _statusBadge(
// //                 'Verified',
// //                 isVerified,
// //                 isVerified ? Icons.verified : Icons.cancel,
// //               ),
// //               const SizedBox(width: 12),
// //               _statusBadge(
// //                 'Staking Active',
// //                 hasActiveStaking,
// //                 hasActiveStaking ? Icons.check_circle : Icons.block,
// //               ),
// //             ],
// //           ),
// //           if (createdAt.isNotEmpty) ...[
// //             const SizedBox(height: 16),
// //             _infoDivider(),
// //             const SizedBox(height: 16),
// //             Row(
// //               children: [
// //                 Icon(
// //                   Icons.calendar_today,
// //                   color: AppColors.mutedText,
// //                   size: 18,
// //                 ),
// //                 const SizedBox(width: 8),
// //                 Text(
// //                   'Member since ${_formatDate(createdAt)}',
// //                   style: GoogleFonts.inter(
// //                     fontSize: 13,
// //                     color: AppColors.mutedText,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _statusBadge(String label, bool isActive, IconData icon) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //       decoration: BoxDecoration(
// //         color: isActive
// //             ? AppColors.success.withOpacity(0.15)
// //             : AppColors.primary.withOpacity(0.15),
// //         borderRadius: BorderRadius.circular(20),
// //         border: Border.all(
// //           color: isActive ? AppColors.success : AppColors.primary,
// //           width: 1,
// //         ),
// //       ),
// //       child: Row(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Icon(
// //             icon,
// //             color: isActive ? AppColors.success : AppColors.primary,
// //             size: 16,
// //           ),
// //           const SizedBox(width: 6),
// //           Text(
// //             label,
// //             style: GoogleFonts.inter(
// //               fontSize: 12,
// //               fontWeight: FontWeight.w600,
// //               color: isActive ? AppColors.success : AppColors.primary,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   String _formatDate(String dateStr) {
// //     try {
// //       final date = DateTime.parse(dateStr);
// //       final months = [
// //         'Jan',
// //         'Feb',
// //         'Mar',
// //         'Apr',
// //         'May',
// //         'Jun',
// //         'Jul',
// //         'Aug',
// //         'Sep',
// //         'Oct',
// //         'Nov',
// //         'Dec',
// //       ];
// //       return '${months[date.month - 1]} ${date.year}';
// //     } catch (e) {
// //       return 'N/A';
// //     }
// //   }

// //   Widget _logoutSection(BuildContext context) {
// //     return GestureDetector(
// //       onTap: () => _showLogoutConfirmation(context),
// //       child: Container(
// //         padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
// //         decoration: BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [
// //               Color(0xFF2862BA),
// //               Color(0xFF2862BA),
// //               Color(0xFF89C8FB),
// //               Color(0xFF2862BA),
// //               Color(0xFF2862BA),
// //             ],
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //           ),
// //           borderRadius: BorderRadius.circular(16),
// //           border: Border.all(color: Colors.white.withOpacity(0.5)),
// //         ),
// //         child: Row(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Icon(Icons.logout, color: Colors.white, size: 20),
// //             const SizedBox(width: 8),
// //             Text(
// //               'Logout',
// //               style: GoogleFonts.inter(
// //                 fontSize: 16,
// //                 fontWeight: FontWeight.w600,
// //                 color: Colors.white,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Future<void> _showLogoutConfirmation(BuildContext context) async {
// //     showDialog(
// //       context: context,
// //       builder: (BuildContext ctx) => Dialog(
// //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
// //         child: Container(
// //           padding: const EdgeInsets.all(16),
// //           decoration: BoxDecoration(
// //             gradient: const LinearGradient(
// //               begin: Alignment.topLeft,
// //               end: Alignment.bottomRight,
// //               colors: [
// //                 Color(0xFF2862BA),
// //                 Color(0xFF2862BA),
// //                 Color(0xFF89C8FB),
// //                 Color(0xFF2862BA),
// //                 Color(0xFF2862BA),
// //               ],
// //             ),
// //             borderRadius: BorderRadius.circular(16),
// //           ),
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 'Logout Confirmation',
// //                 style: GoogleFonts.inter(
// //                   fontSize: 18,
// //                   fontWeight: FontWeight.bold,
// //                   color: Colors.white,
// //                 ),
// //               ),
// //               const SizedBox(height: 8),
// //               Text(
// //                 'Are you sure you want to logout?',
// //                 style: GoogleFonts.inter(
// //                   fontSize: 14,
// //                   color: AppColors.mutedText,
// //                 ),
// //               ),
// //               const SizedBox(height: 16),
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.end,
// //                 children: [
// //                   TextButton(
// //                     onPressed: () => Navigator.pop(ctx),
// //                     child: Text(
// //                       'Cancel',
// //                       style: GoogleFonts.inter(
// //                         fontSize: 14,
// //                         fontWeight: FontWeight.w600,
// //                         color: AppColors.textPrimary,
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(width: 8),
// //                   TextButton(
// //                     onPressed: () async {
// //                       Navigator.pop(ctx);
// //                       await _performLogout(context);
// //                     },
// //                     child: Text(
// //                       'Logout',
// //                       style: GoogleFonts.inter(
// //                         fontSize: 14,
// //                         fontWeight: FontWeight.w600,
// //                         color: AppColors.textPrimary,
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Future<void> _performLogout(BuildContext context) async {
// //     try {
// //       // Clear stored token
// //       await ApiClient.clearToken();

// //       // Clear ProfileViewModel
// //       if (mounted) {
// //         context.read<ProfileViewModel>().clearProfile();
// //       }

// //       // Navigate to login screen and remove all previous routes
// //       if (mounted) {
// //         Navigator.of(
// //           context,
// //         ).pushNamedAndRemoveUntil('/login', (Route<dynamic> route) => false);
// //       }
// //     } catch (e) {
// //       if (mounted) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(
// //             content: Text('Error during logout: $e'),
// //             backgroundColor: AppColors.error,
// //           ),
// //         );
// //       }
// //     }
// //   }

// //   Future<void> _showEditProfileDialog(
// //     BuildContext context,
// //     ProfileViewModel viewModel,
// //   ) async {
// //     showDialog(
// //       context: context,
// //       builder: (ctx) => _EditProfileDialog(
// //         viewModel: viewModel,
// //         fullName: viewModel.fullName,
// //         phoneNumber: viewModel.phoneNumber,
// //       ),
// //     );
// //   }
// // }

// // class _EditProfileDialog extends StatefulWidget {
// //   final ProfileViewModel viewModel;
// //   final String fullName;
// //   final String phoneNumber;

// //   const _EditProfileDialog({
// //     required this.viewModel,
// //     required this.fullName,
// //     required this.phoneNumber,
// //   });

// //   @override
// //   State<_EditProfileDialog> createState() => _EditProfileDialogState();
// // }

// // class _EditProfileDialogState extends State<_EditProfileDialog> {
// //   late TextEditingController nameController;
// //   late TextEditingController phoneController;
// //   File? selectedImage;
// //   bool isUpdating = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     nameController = TextEditingController(text: widget.fullName);
// //     phoneController = TextEditingController();
// //   }

// //   @override
// //   void dispose() {
// //     nameController.dispose();
// //     phoneController.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Dialog(
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
// //       child: Container(
// //         padding: const EdgeInsets.all(20),
// //         decoration: BoxDecoration(
// //           gradient: const LinearGradient(
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //             colors: [
// //               Color(0xFF2862BA),
// //               Color(0xFF2862BA),
// //               Color(0xFF89C8FB),
// //               Color(0xFF2862BA),
// //               Color(0xFF2862BA),
// //             ],
// //           ),
// //           borderRadius: BorderRadius.circular(16),
// //         ),
// //         child: SingleChildScrollView(
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 'Edit Profile',
// //                 style: GoogleFonts.inter(
// //                   fontSize: 20,
// //                   fontWeight: FontWeight.bold,
// //                   color: Colors.white,
// //                 ),
// //               ),
// //               const SizedBox(height: 20),
// //               // Profile Picture Section
// //               Center(
// //                 child: GestureDetector(
// //                   onTap: isUpdating
// //                       ? null
// //                       : () async {
// //                           final picker = ImagePicker();
// //                           final picked = await picker.pickImage(
// //                             source: ImageSource.gallery,
// //                             imageQuality: 85,
// //                           );
// //                           if (picked != null) {
// //                             setState(() {
// //                               selectedImage = File(picked.path);
// //                             });
// //                           }
// //                         },
// //                   child: Container(
// //                     width: 100,
// //                     height: 100,
// //                     decoration: BoxDecoration(
// //                       shape: BoxShape.circle,
// //                       color: AppColors.primary.withOpacity(0.1),
// //                       border: Border.all(color: AppColors.primary, width: 2),
// //                     ),
// //                     child: selectedImage != null
// //                         ? ClipOval(
// //                             child: Image.file(
// //                               selectedImage!,
// //                               fit: BoxFit.cover,
// //                             ),
// //                           )
// //                         : (widget.viewModel.profilePictureUrl.isNotEmpty
// //                               ? ClipOval(
// //                                   child: Image.network(
// //                                     widget.viewModel.profilePictureUrl,
// //                                     fit: BoxFit.cover,
// //                                   ),
// //                                 )
// //                               : Column(
// //                                   mainAxisAlignment: MainAxisAlignment.center,
// //                                   children: [
// //                                     Icon(
// //                                       Icons.camera_alt,
// //                                       color: AppColors.primary,
// //                                       size: 32,
// //                                     ),
// //                                     const SizedBox(height: 4),
// //                                     Text(
// //                                       'Change Photo',
// //                                       style: GoogleFonts.inter(
// //                                         fontSize: 11,
// //                                         color: AppColors.primary,
// //                                       ),
// //                                     ),
// //                                   ],
// //                                 )),
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(height: 20),
// //               // Full Name Field
// //               Text(
// //                 'Full Name',
// //                 style: GoogleFonts.inter(
// //                   fontSize: 12,
// //                   fontWeight: FontWeight.w600,
// //                   color: AppColors.mutedText,
// //                 ),
// //               ),
// //               const SizedBox(height: 8),
// //               TextField(
// //                 controller: nameController,
// //                 enabled: !isUpdating,
// //                 style: GoogleFonts.inter(fontSize: 14, color: Colors.white),
// //                 decoration: InputDecoration(
// //                   hintText: 'Enter your full name',
// //                   hintStyle: GoogleFonts.inter(
// //                     fontSize: 14,
// //                     color: AppColors.mutedText,
// //                   ),
// //                   fillColor: AppColors.primary.withOpacity(0.1),
// //                   filled: true,
// //                   border: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                     borderSide: BorderSide(
// //                       color: AppColors.border.withOpacity(0.3),
// //                     ),
// //                   ),
// //                   enabledBorder: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                     borderSide: BorderSide(
// //                       color: AppColors.border.withOpacity(0.3),
// //                     ),
// //                   ),
// //                   focusedBorder: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(8),
// //                     borderSide: const BorderSide(color: AppColors.primary),
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(height: 16),
// //               // Phone Number Field
// //               Text(
// //                 'Phone Number',
// //                 style: GoogleFonts.inter(
// //                   fontSize: 12,
// //                   fontWeight: FontWeight.w600,
// //                   color: AppColors.mutedText,
// //                 ),
// //               ),
// //               const SizedBox(height: 8),
// //               Container(
// //                 margin: const EdgeInsets.only(bottom: 8),
// //                 child: IntlPhoneField(
// //                   style: const TextStyle(color: Colors.white, fontSize: 16),
// //                   initialCountryCode: 'PK',
// //                   dropdownTextStyle: const TextStyle(
// //                     color: Colors.white,
// //                     fontSize: 16,
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                   pickerDialogStyle: PickerDialogStyle(
// //                     backgroundColor: const Color(0xFF0F2A4A),
// //                     countryCodeStyle: const TextStyle(color: Colors.white),
// //                     countryNameStyle: const TextStyle(color: Colors.white),
// //                     searchFieldInputDecoration: InputDecoration(
// //                       hintText: 'Search country',
// //                       hintStyle: const TextStyle(color: Colors.white54),
// //                       filled: true,
// //                       fillColor: const Color(0xFF1A4D8F),
// //                       border: OutlineInputBorder(
// //                         borderRadius: BorderRadius.circular(12),
// //                         borderSide: BorderSide.none,
// //                       ),
// //                     ),
// //                   ),
// //                   decoration: InputDecoration(
// //                     hintText: 'Enter your phone number',
// //                     hintStyle: const TextStyle(
// //                       color: Colors.white54,
// //                       fontSize: 14,
// //                     ),
// //                     filled: true,
// //                     fillColor: const Color(0xFF2862BA),
// //                     contentPadding: const EdgeInsets.symmetric(
// //                       horizontal: 16,
// //                       vertical: 18,
// //                     ),
// //                     enabledBorder: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(16),
// //                       borderSide: const BorderSide(color: Color(0xFF89C8FB)),
// //                     ),
// //                     focusedBorder: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(16),
// //                       borderSide: const BorderSide(color: AppColors.primary),
// //                     ),
// //                     counterText: '',
// //                   ),
// //                   onChanged: (phone) {
// //                     phoneController.text = phone.completeNumber;
// //                   },
// //                   initialValue: widget.phoneNumber,
// //                 ),
// //               ),
// //               const SizedBox(height: 8),
// //               // Action Buttons
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.end,
// //                 children: [
// //                   TextButton(
// //                     onPressed: isUpdating ? null : () => Navigator.pop(context),
// //                     child: Text(
// //                       'Cancel',
// //                       style: GoogleFonts.inter(
// //                         fontSize: 14,
// //                         fontWeight: FontWeight.w600,
// //                         color: AppColors.textPrimary,
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(width: 12),
// //                   ElevatedButton(
// //                     onPressed: isUpdating ? null : _handleUpdate,
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: AppColors.primary,
// //                       disabledBackgroundColor: AppColors.primary.withOpacity(
// //                         0.5,
// //                       ),
// //                     ),
// //                     child: isUpdating
// //                         ? SizedBox(
// //                             width: 16,
// //                             height: 16,
// //                             child: CircularProgressIndicator(
// //                               strokeWidth: 2,
// //                               valueColor: AlwaysStoppedAnimation<Color>(
// //                                 const Color.fromARGB(255, 0, 0, 0),
// //                               ),
// //                             ),
// //                           )
// //                         : Text(
// //                             'Update',
// //                             style: GoogleFonts.inter(
// //                               fontSize: 14,
// //                               fontWeight: FontWeight.w600,
// //                               color: const Color.fromARGB(255, 0, 0, 0),
// //                             ),
// //                           ),
// //                   ),
// //                 ],
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   String _formatPhoneNumber(String phone) {
// //     // IntlPhoneField already provides the complete number with country code
// //     // No additional formatting needed
// //     return phone;
// //   }

// //   Future<void> _handleUpdate() async {
// //     setState(() {
// //       isUpdating = true;
// //     });

// //     // PhoneController already has the complete international number from IntlPhoneField
// //     final phoneNumber = phoneController.text.trim();

// //     final result = await widget.viewModel.updateProfile(
// //       fullName: nameController.text.trim(),
// //       phoneNumber: phoneNumber,
// //       profilePicture: selectedImage,
// //     );

// //     if (!mounted) return;

// //     Navigator.pop(context);

// //     if (result['success'] == true) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text(result['message'] ?? 'Profile updated successfully'),
// //           backgroundColor: AppColors.success,
// //         ),
// //       );
// //     } else {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text(result['message'] ?? 'Failed to update profile'),
// //           backgroundColor: AppColors.error,
// //         ),
// //       );
// //     }
// //   }
// // }

// import 'package:apex_investment_project/Ui/screen/kyc_gate_screen.dart';
// import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:apex_investment_project/viewmodels/profile_view_model.dart';
// import 'package:apex_investment_project/Ui/screen/referrellevel.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:intl_phone_field/country_picker_dialog.dart';
// import 'dart:io';
// import '../../../core/theme/appcolors.dart';

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<ProfileViewModel>().fetchProfile();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final viewModel = context.watch<ProfileViewModel>();

//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       body: SafeArea(
//         child: viewModel.isLoading
//             ? const Center(
//                 child: CircularProgressIndicator(
//                   valueColor: AlwaysStoppedAnimation<Color>(
//                     AppColors.primaryYellow,
//                   ),
//                 ),
//               )
//             : RefreshIndicator(
//                 onRefresh: viewModel.refresh,
//                 color: AppColors.primaryYellow,
//                 child: SingleChildScrollView(
//                   physics: const AlwaysScrollableScrollPhysics(),
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     children: [
//                       _profileHeader(viewModel),
//                       const SizedBox(height: 20),
//                       _statsCards(viewModel),
//                       const SizedBox(height: 20),
//                       _referralCodeSection(viewModel, context),
//                       const SizedBox(height: 20),
//                       _userInfoSection(viewModel),
//                       const SizedBox(height: 20),
//                       _accountStatusSection(viewModel),
//                       const SizedBox(height: 20),
//                       _logoutSection(context),
//                       const SizedBox(height: 120),
//                     ],
//                   ),
//                 ),
//               ),
//       ),
//     );
//   }

//   // ── PROFILE HEADER (yellow gradient — matches selected wallet card) ──────────

//   Widget _profileHeader(ProfileViewModel viewModel) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             AppColors.primaryYellow,
//             AppColors.lightYellow,
//             AppColors.primaryYellow,
//           ],
//         ),
//         borderRadius: BorderRadius.circular(24),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primaryYellow.withOpacity(0.25),
//             blurRadius: 16,
//             spreadRadius: 0,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Stack(
//         children: [
//           Column(
//             children: [
//               CircleAvatar(
//                 radius: 50,
//                 backgroundColor: AppColors.black.withOpacity(0.15),
//                 backgroundImage: viewModel.profilePictureUrl.isNotEmpty
//                     ? NetworkImage(viewModel.profilePictureUrl)
//                     : null,
//                 child: viewModel.profilePictureUrl.isEmpty
//                     ? Text(
//                         viewModel.fullName.isNotEmpty
//                             ? viewModel.fullName[0].toUpperCase()
//                             : 'A',
//                         style: GoogleFonts.inter(
//                           fontSize: 40,
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.black,
//                         ),
//                       )
//                     : null,
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 viewModel.fullName,
//                 style: GoogleFonts.inter(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.black,
//                   letterSpacing: 0.3,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 viewModel.email,
//                 style: GoogleFonts.inter(
//                   fontSize: 13,
//                   color: AppColors.black.withOpacity(0.65),
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//           Positioned(
//             top: 0,
//             right: 0,
//             child: GestureDetector(
//               onTap: () => _showEditProfileDialog(context, viewModel),
//               child: Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: AppColors.black.withOpacity(0.15),
//                 ),
//                 child: const Icon(Icons.edit, color: AppColors.black, size: 18),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── STATS CARDS (surface2 — matches HomeScreen activity items) ───────────────

//   Widget _statsCards(ProfileViewModel viewModel) {
//     return Row(
//       children: [
//         Expanded(
//           child: _statCard(
//             'Total Balance',
//             '${viewModel.apexCoins.toStringAsFixed(2)} APEX',
//             Icons.account_balance_wallet_outlined,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: GestureDetector(
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => ChangeNotifierProvider(
//                   create: (_) => KycViewModel(),
//                   child: const KycGateScreen(),
//                 ),
//               ),
//             ),
//             child: _statCard(
//               'KYC Status',
//               viewModel.isKycVerified ? 'Verified' : 'Unverified',
//               viewModel.isKycVerified
//                   ? Icons.verified_outlined
//                   : Icons.pending_outlined,
//               isKyc: true,
//               kycVerified: viewModel.isKycVerified,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _statCard(
//     String label,
//     String value,
//     IconData icon, {
//     bool isKyc = false,
//     bool kycVerified = false,
//   }) {
//     final accentColor = isKyc
//         ? (kycVerified ? AppColors.success : AppColors.error)
//         : AppColors.primaryYellow;

//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: accentColor.withOpacity(0.25), width: 1.5),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, color: accentColor, size: 28),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: GoogleFonts.inter(
//               fontSize: 16,
//               fontWeight: FontWeight.w700,
//               color: Colors.white,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: GoogleFonts.inter(
//               fontSize: 12,
//               color: AppColors.textSecondary,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }

//   // ── REFERRAL CODE (yellow — same as HomeScreen action items) ─────────────────

//   Widget _referralCodeSection(
//     ProfileViewModel viewModel,
//     BuildContext context,
//   ) {
//     return GestureDetector(
//       onTap: () => Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => const ReferralLevelsScreen()),
//       ),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               AppColors.primaryYellow,
//               AppColors.lightYellow,
//               AppColors.primaryYellow,
//             ],
//           ),
//           borderRadius: BorderRadius.circular(20),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.primaryYellow.withOpacity(0.2),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: AppColors.black.withOpacity(0.12),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(
//                 Icons.card_giftcard_outlined,
//                 color: AppColors.black,
//                 size: 20,
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'YOUR REFERRAL CODE',
//                     style: GoogleFonts.inter(
//                       fontSize: 11,
//                       letterSpacing: 1.8,
//                       fontWeight: FontWeight.w700,
//                       color: AppColors.black.withOpacity(0.6),
//                     ),
//                   ),
//                   const SizedBox(height: 3),
//                   Text(
//                     viewModel.referralCode.isNotEmpty
//                         ? viewModel.referralCode
//                         : 'Loading...',
//                     style: GoogleFonts.inter(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w700,
//                       color: AppColors.black,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const Icon(
//               Icons.arrow_forward_ios,
//               color: AppColors.black,
//               size: 16,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── INFO SECTION (surface2 cards) ────────────────────────────────────────────

//   Widget _userInfoSection(ProfileViewModel viewModel) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.textSecondary.withOpacity(0.15),
//           width: 1,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _sectionTitle('Personal Information'),
//           const SizedBox(height: 16),
//           _infoRow(Icons.person_outline, 'Full Name', viewModel.fullName),
//           _infoDivider(),
//           _infoRow(Icons.email_outlined, 'Email', viewModel.email),
//           _infoDivider(),
//           _infoRow(Icons.phone_outlined, 'Phone', viewModel.phoneNumber),
//           _infoDivider(),
//           _infoRow(
//             Icons.credit_card_outlined,
//             'CNIC',
//             viewModel.userData?['cnic'] ?? 'N/A',
//           ),
//           _infoDivider(),
//           _infoRow(
//             Icons.admin_panel_settings_outlined,
//             'Role',
//             (viewModel.userData?['role'] ?? 'user').toString().toUpperCase(),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _sectionTitle(String title) {
//     return Row(
//       children: [
//         Container(
//           width: 4,
//           height: 20,
//           decoration: BoxDecoration(
//             color: AppColors.primaryYellow,
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         const SizedBox(width: 10),
//         Text(
//           title,
//           style: GoogleFonts.inter(
//             fontSize: 16,
//             fontWeight: FontWeight.w700,
//             color: AppColors.textPrimary,
//             letterSpacing: 0.3,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _infoRow(IconData icon, String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: AppColors.primaryYellow.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(icon, color: AppColors.primaryYellow, size: 18),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label,
//                   style: GoogleFonts.inter(
//                     fontSize: 11,
//                     color: AppColors.textSecondary,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   value,
//                   style: GoogleFonts.inter(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _infoDivider() =>
//       Divider(color: AppColors.textSecondary.withOpacity(0.12), height: 1);

//   // ── ACCOUNT STATUS ───────────────────────────────────────────────────────────

//   Widget _accountStatusSection(ProfileViewModel viewModel) {
//     final isVerified = viewModel.userData?['isVerified'] ?? false;
//     final createdAt = viewModel.userData?['createdAt'] ?? '';

//     bool hasActiveStaking = false;
//     final roiData = viewModel.userData?['roiData'];
//     if (roiData != null && roiData['lockedEntries'] is List) {
//       final entries = roiData['lockedEntries'] as List;
//       hasActiveStaking = entries.any((e) => e['status'] == 'active');
//     }

//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.textSecondary.withOpacity(0.15),
//           width: 1,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _sectionTitle('Account Status'),
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               _statusBadge(
//                 'Verified',
//                 isVerified,
//                 isVerified ? Icons.verified_outlined : Icons.cancel_outlined,
//               ),
//               const SizedBox(width: 10),
//               _statusBadge(
//                 'Staking Active',
//                 hasActiveStaking,
//                 hasActiveStaking
//                     ? Icons.check_circle_outline
//                     : Icons.block_outlined,
//               ),
//             ],
//           ),
//           if (createdAt.isNotEmpty) ...[
//             const SizedBox(height: 16),
//             _infoDivider(),
//             const SizedBox(height: 14),
//             Row(
//               children: [
//                 Icon(
//                   Icons.calendar_today_outlined,
//                   color: AppColors.textSecondary,
//                   size: 16,
//                 ),
//                 const SizedBox(width: 8),
//                 Text(
//                   'Member since ${_formatDate(createdAt)}',
//                   style: GoogleFonts.inter(
//                     fontSize: 13,
//                     color: AppColors.textSecondary,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _statusBadge(String label, bool isActive, IconData icon) {
//     final color = isActive ? AppColors.success : AppColors.textSecondary;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: color.withOpacity(0.3), width: 1),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, color: color, size: 15),
//           const SizedBox(width: 6),
//           Text(
//             label,
//             style: GoogleFonts.inter(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: color,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatDate(String dateStr) {
//     try {
//       final date = DateTime.parse(dateStr);
//       const months = [
//         'Jan',
//         'Feb',
//         'Mar',
//         'Apr',
//         'May',
//         'Jun',
//         'Jul',
//         'Aug',
//         'Sep',
//         'Oct',
//         'Nov',
//         'Dec',
//       ];
//       return '${months[date.month - 1]} ${date.year}';
//     } catch (_) {
//       return 'N/A';
//     }
//   }

//   // ── LOGOUT ───────────────────────────────────────────────────────────────────

//   Widget _logoutSection(BuildContext context) {
//     return GestureDetector(
//       onTap: () => _showLogoutConfirmation(context),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//         decoration: BoxDecoration(
//           color: AppColors.surface2,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(color: AppColors.error.withOpacity(0.3), width: 1),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.logout, color: AppColors.error, size: 20),
//             const SizedBox(width: 10),
//             Text(
//               'Logout',
//               style: GoogleFonts.inter(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.error,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _showLogoutConfirmation(BuildContext context) async {
//     showDialog(
//       context: context,
//       builder: (ctx) => Dialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         backgroundColor: AppColors.surface2,
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Logout',
//                 style: GoogleFonts.inter(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 'Are you sure you want to logout?',
//                 style: GoogleFonts.inter(
//                   fontSize: 14,
//                   color: AppColors.textSecondary,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   TextButton(
//                     onPressed: () => Navigator.pop(ctx),
//                     child: Text(
//                       'Cancel',
//                       style: GoogleFonts.inter(
//                         fontSize: 14,
//                         color: AppColors.textSecondary,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   GestureDetector(
//                     onTap: () async {
//                       Navigator.pop(ctx);
//                       await _performLogout(context);
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 20,
//                         vertical: 10,
//                       ),
//                       decoration: BoxDecoration(
//                         color: AppColors.error.withOpacity(0.15),
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(
//                           color: AppColors.error.withOpacity(0.4),
//                         ),
//                       ),
//                       child: Text(
//                         'Logout',
//                         style: GoogleFonts.inter(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w700,
//                           color: AppColors.error,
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

//   Future<void> _performLogout(BuildContext context) async {
//     try {
//       await ApiClient.clearToken();
//       if (mounted) context.read<ProfileViewModel>().clearProfile();
//       if (mounted) {
//         Navigator.of(
//           context,
//         ).pushNamedAndRemoveUntil('/login', (route) => false);
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Error during logout: $e'),
//             backgroundColor: AppColors.error,
//           ),
//         );
//       }
//     }
//   }

//   Future<void> _showEditProfileDialog(
//     BuildContext context,
//     ProfileViewModel viewModel,
//   ) async {
//     showDialog(
//       context: context,
//       builder: (ctx) => _EditProfileDialog(
//         viewModel: viewModel,
//         fullName: viewModel.fullName,
//         phoneNumber: viewModel.phoneNumber,
//       ),
//     );
//   }
// }

// // ── EDIT PROFILE DIALOG ──────────────────────────────────────────────────────

// class _EditProfileDialog extends StatefulWidget {
//   final ProfileViewModel viewModel;
//   final String fullName;
//   final String phoneNumber;

//   const _EditProfileDialog({
//     required this.viewModel,
//     required this.fullName,
//     required this.phoneNumber,
//   });

//   @override
//   State<_EditProfileDialog> createState() => _EditProfileDialogState();
// }

// class _EditProfileDialogState extends State<_EditProfileDialog> {
//   late TextEditingController nameController;
//   late TextEditingController phoneController;
//   File? selectedImage;
//   bool isUpdating = false;

//   @override
//   void initState() {
//     super.initState();
//     nameController = TextEditingController(text: widget.fullName);
//     phoneController = TextEditingController();
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     phoneController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       backgroundColor: AppColors.surface2,
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Edit Profile',
//               style: GoogleFonts.inter(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//             const SizedBox(height: 20),
//             // Avatar picker
//             Center(
//               child: GestureDetector(
//                 onTap: isUpdating
//                     ? null
//                     : () async {
//                         final picked = await ImagePicker().pickImage(
//                           source: ImageSource.gallery,
//                           imageQuality: 85,
//                         );
//                         if (picked != null) {
//                           setState(() => selectedImage = File(picked.path));
//                         }
//                       },
//                 child: Container(
//                   width: 90,
//                   height: 90,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: AppColors.primaryYellow.withOpacity(0.1),
//                     border: Border.all(
//                       color: AppColors.primaryYellow.withOpacity(0.5),
//                       width: 2,
//                     ),
//                   ),
//                   child: selectedImage != null
//                       ? ClipOval(
//                           child: Image.file(selectedImage!, fit: BoxFit.cover),
//                         )
//                       : (widget.viewModel.profilePictureUrl.isNotEmpty
//                             ? ClipOval(
//                                 child: Image.network(
//                                   widget.viewModel.profilePictureUrl,
//                                   fit: BoxFit.cover,
//                                 ),
//                               )
//                             : Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.camera_alt_outlined,
//                                     color: AppColors.primaryYellow,
//                                     size: 28,
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     'Change',
//                                     style: GoogleFonts.inter(
//                                       fontSize: 11,
//                                       color: AppColors.primaryYellow,
//                                     ),
//                                   ),
//                                 ],
//                               )),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             _fieldLabel('Full Name'),
//             const SizedBox(height: 8),
//             _textField(
//               controller: nameController,
//               hint: 'Enter your full name',
//               enabled: !isUpdating,
//             ),
//             const SizedBox(height: 16),
//             _fieldLabel('Phone Number'),
//             const SizedBox(height: 8),
//             IntlPhoneField(
//               style: const TextStyle(color: Colors.white, fontSize: 15),
//               initialCountryCode: 'PK',
//               dropdownTextStyle: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 15,
//                 fontWeight: FontWeight.w500,
//               ),
//               pickerDialogStyle: PickerDialogStyle(
//                 backgroundColor: AppColors.surface2,
//                 countryCodeStyle: const TextStyle(color: Colors.white),
//                 countryNameStyle: const TextStyle(color: Colors.white),
//                 searchFieldInputDecoration: InputDecoration(
//                   hintText: 'Search country',
//                   hintStyle: const TextStyle(color: Colors.white54),
//                   filled: true,
//                   fillColor: AppColors.backgroundDark,
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                     borderSide: BorderSide.none,
//                   ),
//                 ),
//               ),
//               decoration: InputDecoration(
//                 hintText: 'Phone number',
//                 hintStyle: GoogleFonts.inter(
//                   fontSize: 14,
//                   color: AppColors.textSecondary,
//                 ),
//                 filled: true,
//                 fillColor: AppColors.backgroundDark,
//                 contentPadding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 14,
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide(
//                     color: AppColors.textSecondary.withOpacity(0.2),
//                   ),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: const BorderSide(
//                     color: AppColors.primaryYellow,
//                     width: 1.5,
//                   ),
//                 ),
//                 counterText: '',
//               ),
//               onChanged: (phone) => phoneController.text = phone.completeNumber,
//               initialValue: widget.phoneNumber,
//             ),
//             const SizedBox(height: 8),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 TextButton(
//                   onPressed: isUpdating ? null : () => Navigator.pop(context),
//                   child: Text(
//                     'Cancel',
//                     style: GoogleFonts.inter(
//                       fontSize: 14,
//                       color: AppColors.textSecondary,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 GestureDetector(
//                   onTap: isUpdating ? null : _handleUpdate,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 20,
//                       vertical: 10,
//                     ),
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [
//                           AppColors.primaryYellow,
//                           AppColors.lightYellow,
//                         ],
//                       ),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: isUpdating
//                         ? const SizedBox(
//                             width: 16,
//                             height: 16,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               valueColor: AlwaysStoppedAnimation<Color>(
//                                 AppColors.black,
//                               ),
//                             ),
//                           )
//                         : Text(
//                             'Update',
//                             style: GoogleFonts.inter(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w700,
//                               color: AppColors.black,
//                             ),
//                           ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _fieldLabel(String text) => Text(
//     text,
//     style: GoogleFonts.inter(
//       fontSize: 12,
//       fontWeight: FontWeight.w600,
//       color: AppColors.textSecondary,
//     ),
//   );

//   Widget _textField({
//     required TextEditingController controller,
//     required String hint,
//     bool enabled = true,
//   }) {
//     return TextField(
//       controller: controller,
//       enabled: enabled,
//       style: GoogleFonts.inter(fontSize: 14, color: Colors.white),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: GoogleFonts.inter(
//           fontSize: 14,
//           color: AppColors.textSecondary,
//         ),
//         filled: true,
//         fillColor: AppColors.backgroundDark,
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 14,
//           vertical: 14,
//         ),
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
//       ),
//     );
//   }

//   Future<void> _handleUpdate() async {
//     setState(() => isUpdating = true);

//     final result = await widget.viewModel.updateProfile(
//       fullName: nameController.text.trim(),
//       phoneNumber: phoneController.text.trim(),
//       profilePicture: selectedImage,
//     );

//     if (!mounted) return;
//     Navigator.pop(context);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           result['message'] ??
//               (result['success'] == true ? 'Profile updated' : 'Update failed'),
//         ),
//         backgroundColor: result['success'] == true
//             ? AppColors.success
//             : AppColors.error,
//       ),
//     );
//   }
// }
import 'package:apex_investment_project/Ui/screen/kyc_gate_screen.dart';
import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:apex_investment_project/viewmodels/profile_view_model.dart';
import 'package:apex_investment_project/Ui/screen/referrellevel.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'dart:io';
import '../../../core/theme/appcolors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileViewModel>().fetchProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProfileViewModel>();

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: viewModel.isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.primaryYellow,
                  ),
                ),
              )
            : RefreshIndicator(
                onRefresh: viewModel.refresh,
                color: AppColors.primaryYellow,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _profileHeader(viewModel),
                      const SizedBox(height: 20),
                      _statsCards(viewModel),
                      const SizedBox(height: 20),
                      _referralCodeSection(viewModel, context),
                      const SizedBox(height: 20),
                      _userInfoSection(viewModel),
                      const SizedBox(height: 20),
                      _accountStatusSection(viewModel),
                      const SizedBox(height: 20),
                      _logoutSection(context),
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  // ── PROFILE HEADER (yellow gradient — matches selected wallet card) ──────────

  Widget _profileHeader(ProfileViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(24),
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
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryYellow.withOpacity(0.25),
            blurRadius: 16,
            spreadRadius: 0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: AppColors.black.withOpacity(0.15),
                backgroundImage: viewModel.profilePictureUrl.isNotEmpty
                    ? NetworkImage(viewModel.profilePictureUrl)
                    : null,
                child: viewModel.profilePictureUrl.isEmpty
                    ? Text(
                        viewModel.fullName.isNotEmpty
                            ? viewModel.fullName[0].toUpperCase()
                            : 'A',
                        style: GoogleFonts.inter(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      )
                    : null,
              ),
              const SizedBox(height: 16),
              Text(
                viewModel.fullName,
                style: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                  letterSpacing: 0.3,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                viewModel.email,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: AppColors.black.withOpacity(0.65),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              onTap: () => _showEditProfileDialog(context, viewModel),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.black.withOpacity(0.15),
                ),
                child: const Icon(Icons.edit, color: AppColors.black, size: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── STATS CARDS (surface2 — matches HomeScreen activity items) ───────────────

  Widget _statsCards(ProfileViewModel viewModel) {
    return Row(
      children: [
        Expanded(
          child: _statCard(
            'Total Balance',
            '${viewModel.apexCoins.toStringAsFixed(2)} APEX',
            Icons.account_balance_wallet_outlined,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChangeNotifierProvider(
                  create: (_) => KycViewModel(),
                  child: const KycGateScreen(),
                ),
              ),
            ),
            child: _statCard(
              'KYC Status',
              viewModel.isKycVerified ? 'Verified' : 'Unverified',
              viewModel.isKycVerified
                  ? Icons.verified_outlined
                  : Icons.pending_outlined,
              isKyc: true,
              kycVerified: viewModel.isKycVerified,
            ),
          ),
        ),
      ],
    );
  }

  Widget _statCard(
    String label,
    String value,
    IconData icon, {
    bool isKyc = false,
    bool kycVerified = false,
  }) {
    final accentColor = isKyc
        ? (kycVerified ? AppColors.success : AppColors.error)
        : AppColors.primaryYellow;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accentColor.withOpacity(0.25), width: 1.5),
      ),
      child: Column(
        children: [
          Icon(icon, color: accentColor, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ── REFERRAL CODE (yellow — same as HomeScreen action items) ─────────────────

  Widget _referralCodeSection(
    ProfileViewModel viewModel,
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ReferralLevelsScreen()),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
              color: AppColors.primaryYellow.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.black.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.card_giftcard_outlined,
                color: AppColors.black,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'YOUR REFERRAL CODE',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      letterSpacing: 1.8,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    viewModel.referralCode.isNotEmpty
                        ? viewModel.referralCode
                        : 'Loading...',
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: AppColors.black,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  // ── INFO SECTION (surface2 cards) ────────────────────────────────────────────

  Widget _userInfoSection(ProfileViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.textSecondary.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Personal Information'),
          const SizedBox(height: 16),
          _infoRow(Icons.person_outline, 'Full Name', viewModel.fullName),
          _infoDivider(),
          _infoRow(Icons.email_outlined, 'Email', viewModel.email),
          _infoDivider(),
          _infoRow(Icons.phone_outlined, 'Phone', viewModel.phoneNumber),
          _infoDivider(),
          _infoRow(
            Icons.credit_card_outlined,
            'CNIC',
            viewModel.userData?['cnic'] ?? 'N/A',
          ),
          _infoDivider(),
          _infoRow(
            Icons.admin_panel_settings_outlined,
            'Role',
            (viewModel.userData?['role'] ?? 'user').toString().toUpperCase(),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: AppColors.primaryYellow,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primaryYellow.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primaryYellow, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoDivider() =>
      Divider(color: AppColors.textSecondary.withOpacity(0.12), height: 1);

  // ── ACCOUNT STATUS ───────────────────────────────────────────────────────────

  Widget _accountStatusSection(ProfileViewModel viewModel) {
    final isKycVerified = viewModel.isKycVerified;
    final createdAt = viewModel.userData?['createdAt'] ?? '';

    bool hasActiveStaking = false;
    final roiData = viewModel.userData?['roiData'];
    if (roiData != null && roiData['lockedEntries'] is List) {
      final entries = roiData['lockedEntries'] as List;
      hasActiveStaking = entries.any((e) => e['status'] == 'active');
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.textSecondary.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Account Status'),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _statusBadge(
                isKycVerified ? 'Verified' : 'KYC Unverified',
                isKycVerified,
                isKycVerified ? Icons.verified_outlined : Icons.cancel_outlined,
                inactiveColor: AppColors.error,
              ),
              _statusBadge(
                'Staking Active',
                hasActiveStaking,
                hasActiveStaking
                    ? Icons.check_circle_outline
                    : Icons.block_outlined,
              ),
            ],
          ),
          if (createdAt.isNotEmpty) ...[
            const SizedBox(height: 16),
            _infoDivider(),
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  color: AppColors.textSecondary,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  'Member since ${_formatDate(createdAt)}',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _statusBadge(
    String label,
    bool isActive,
    IconData icon, {
    Color inactiveColor = AppColors.textSecondary,
  }) {
    final color = isActive ? AppColors.success : inactiveColor;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 15),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      return '${months[date.month - 1]} ${date.year}';
    } catch (_) {
      return 'N/A';
    }
  }

  // ── LOGOUT ───────────────────────────────────────────────────────────────────

  Widget _logoutSection(BuildContext context) {
    return GestureDetector(
      onTap: () => _showLogoutConfirmation(context),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.error.withOpacity(0.3), width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout, color: AppColors.error, size: 20),
            const SizedBox(width: 10),
            Text(
              'Logout',
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.error,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showLogoutConfirmation(BuildContext context) async {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: AppColors.surface2,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Logout',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Are you sure you want to logout?',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () async {
                      Navigator.pop(ctx);
                      await _performLogout(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.error.withOpacity(0.4),
                        ),
                      ),
                      child: Text(
                        'Logout',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.error,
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

  Future<void> _performLogout(BuildContext context) async {
    try {
      await ApiClient.clearToken();
      if (mounted) context.read<ProfileViewModel>().clearProfile();
      if (mounted) {
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil('/login', (route) => false);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error during logout: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _showEditProfileDialog(
    BuildContext context,
    ProfileViewModel viewModel,
  ) async {
    showDialog(
      context: context,
      builder: (ctx) => _EditProfileDialog(
        viewModel: viewModel,
        fullName: viewModel.fullName,
        phoneNumber: viewModel.phoneNumber,
      ),
    );
  }
}

// ── EDIT PROFILE DIALOG ──────────────────────────────────────────────────────

class _EditProfileDialog extends StatefulWidget {
  final ProfileViewModel viewModel;
  final String fullName;
  final String phoneNumber;

  const _EditProfileDialog({
    required this.viewModel,
    required this.fullName,
    required this.phoneNumber,
  });

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late TextEditingController nameController;
  // Pre-populated with the existing phone number so an untouched field
  // never submits an empty string (was causing "invalid international
  // number" errors / silently wiping the saved number).
  late TextEditingController phoneController;
  File? selectedImage;
  bool isUpdating = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.fullName);
    phoneController = TextEditingController(text: widget.phoneNumber);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: AppColors.surface2,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Edit Profile',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            // Avatar picker
            Center(
              child: GestureDetector(
                onTap: isUpdating
                    ? null
                    : () async {
                        final picked = await ImagePicker().pickImage(
                          source: ImageSource.gallery,
                          imageQuality: 85,
                        );
                        if (picked != null) {
                          setState(() => selectedImage = File(picked.path));
                        }
                      },
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryYellow.withOpacity(0.1),
                    border: Border.all(
                      color: AppColors.primaryYellow.withOpacity(0.5),
                      width: 2,
                    ),
                  ),
                  child: selectedImage != null
                      ? ClipOval(
                          child: Image.file(selectedImage!, fit: BoxFit.cover),
                        )
                      : (widget.viewModel.profilePictureUrl.isNotEmpty
                            ? ClipOval(
                                child: Image.network(
                                  widget.viewModel.profilePictureUrl,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.camera_alt_outlined,
                                    color: AppColors.primaryYellow,
                                    size: 28,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Change',
                                    style: GoogleFonts.inter(
                                      fontSize: 11,
                                      color: AppColors.primaryYellow,
                                    ),
                                  ),
                                ],
                              )),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _fieldLabel('Full Name'),
            const SizedBox(height: 8),
            _textField(
              controller: nameController,
              hint: 'Enter your full name',
              enabled: !isUpdating,
            ),
            const SizedBox(height: 16),
            _fieldLabel('Phone Number'),
            const SizedBox(height: 8),
            IntlPhoneField(
              style: const TextStyle(color: Colors.white, fontSize: 15),
              initialCountryCode: 'PK',
              // Stops the package from throwing "invalid international
              // number" while the user is mid-edit on an existing number.
              disableLengthCheck: true,
              dropdownTextStyle: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              pickerDialogStyle: PickerDialogStyle(
                backgroundColor: AppColors.surface2,
                countryCodeStyle: const TextStyle(color: Colors.white),
                countryNameStyle: const TextStyle(color: Colors.white),
                searchFieldInputDecoration: InputDecoration(
                  hintText: 'Search country',
                  hintStyle: const TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: AppColors.backgroundDark,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              decoration: InputDecoration(
                hintText: 'Phone number',
                hintStyle: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                filled: true,
                fillColor: AppColors.backgroundDark,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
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
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: AppColors.error,
                    width: 1.2,
                  ),
                ),
                counterText: '',
              ),
              // Always keep the controller in sync with whatever the user
              // types, valid or not — we let the backend do the final
              // validation instead of blocking keystrokes here.
              onChanged: (phone) {
                phoneController.text = phone.completeNumber;
              },
              // Avoid flashing a false "invalid number" error while the
              // user is still typing a partial number.
              validator: (phone) {
                if (phone == null || phone.number.isEmpty) return null;
                return null;
              },
              initialValue: widget.phoneNumber,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: isUpdating ? null : () => Navigator.pop(context),
                  child: Text(
                    'Cancel',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: isUpdating ? null : _handleUpdate,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.primaryYellow,
                          AppColors.lightYellow,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: isUpdating
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.black,
                              ),
                            ),
                          )
                        : Text(
                            'Update',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.black,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldLabel(String text) => Text(
    text,
    style: GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: AppColors.textSecondary,
    ),
  );

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      style: GoogleFonts.inter(fontSize: 14, color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.inter(
          fontSize: 14,
          color: AppColors.textSecondary,
        ),
        filled: true,
        fillColor: AppColors.backgroundDark,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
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
      ),
    );
  }

  Future<void> _handleUpdate() async {
    setState(() => isUpdating = true);

    // If the user never touched the phone field, phoneController already
    // holds widget.phoneNumber (set in initState), so this naturally falls
    // back to the original number instead of sending an empty string.
    final phoneToSend = phoneController.text.trim().isNotEmpty
        ? phoneController.text.trim()
        : widget.phoneNumber;

    final result = await widget.viewModel.updateProfile(
      fullName: nameController.text.trim(),
      phoneNumber: phoneToSend,
      profilePicture: selectedImage,
    );

    if (!mounted) return;
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result['message'] ??
              (result['success'] == true ? 'Profile updated' : 'Update failed'),
        ),
        backgroundColor: result['success'] == true
            ? AppColors.success
            : AppColors.error,
      ),
    );

    setState(() => isUpdating = false);
  }
}

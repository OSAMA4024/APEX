// import 'dart:io';

// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/Ui/screen/kyc_two_screen.dart';
// import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';

// class KycScreen extends StatefulWidget {
//   const KycScreen({super.key});

//   @override
//   State<KycScreen> createState() => _KycScreenState();
// }

// class _KycScreenState extends State<KycScreen> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _idController = TextEditingController();

//   final ImagePicker _picker = ImagePicker();
//   XFile? _frontId;
//   XFile? _backId;

//   late KycViewModel _kycViewModel;

//   @override
//   void initState() {
//     super.initState();
//     _kycViewModel = KycViewModel();
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _idController.dispose();
//     _kycViewModel.dispose();
//     super.dispose();
//   }

//   Future<void> _pickImage({required bool isFront}) async {
//     final picked = await _picker.pickImage(
//       source: ImageSource.gallery,
//       imageQuality: 80,
//     );

//     if (picked == null || !mounted) return;

//     // Validate file size (max 5MB) - image picker already filters file types
//     final fileSize = await File(picked.path).length();
//     const maxSizeBytes = 5 * 1024 * 1024; // 5MB
//     if (fileSize > maxSizeBytes) {
//       _showMessage('Image size must be less than 5MB');
//       return;
//     }

//     setState(() {
//       if (isFront) {
//         _frontId = picked;
//       } else {
//         _backId = picked;
//       }
//     });
//   }

//   Future<void> _submitKyc(BuildContext buildContext) async {
//     final fullName = _nameController.text.trim();
//     final idNumber = _idController.text.trim();

//     if (fullName.isEmpty) {
//       _showMessage('Please enter your full legal name.');
//       return;
//     }

//     if (idNumber.isEmpty) {
//       _showMessage('Please enter your ID / passport number.');
//       return;
//     }

//     if (_frontId == null || _backId == null) {
//       _showMessage('Please upload both front and back ID images.');
//       return;
//     }

//     if (!mounted) return;

//     final result = await _kycViewModel.submitKyc(
//       fullName: fullName,
//       idPassportNumber: idNumber,
//       frontImage: File(_frontId!.path),
//       backImage: File(_backId!.path),
//     );

//     if (!mounted) return;

//     if (result) {
//       _showMessage(
//         'KYC submitted successfully! Verification takes 24-48 hours.',
//       );
//       // Navigate to KYC Two Screen to show verification in progress
//       Future.delayed(const Duration(seconds: 1), () {
//         if (mounted) {
//           Navigator.of(context).pushReplacement(
//             MaterialPageRoute(
//               builder: (context) => ChangeNotifierProvider.value(
//                 value: _kycViewModel,
//                 child: const KycTwoScreen(),
//               ),
//             ),
//           );
//         }
//       });
//     } else {
//       _showMessage(_kycViewModel.errorMessage ?? 'Failed to submit KYC');
//     }
//   }

//   void _showMessage(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message, style: const TextStyle(color: Colors.white)),
//         backgroundColor: const Color(0xFF2862BA),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider.value(
//       value: _kycViewModel,
//       builder: (context, child) => Scaffold(
//         backgroundColor: AppColors.backgroundDark,
//         body: SafeArea(
//           child: Column(
//             children: [
//               _topBar(context),
//               _progressIndicator(),
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 6),
//                       const Text(
//                         'Identity Verification',
//                         style: TextStyle(
//                           fontSize: 26,
//                           fontWeight: FontWeight.w700,
//                           color: AppColors.textPrimary,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         'Please provide your legal information as it appears on your government-issued ID.',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: AppColors.textSecondary.withOpacity(0.82),
//                           height: 1.4,
//                         ),
//                       ),
//                       const SizedBox(height: 18),
//                       _inputSection(),
//                       const SizedBox(height: 14),
//                       _documentSection(),
//                       const SizedBox(height: 14),
//                       _friendlyNote(),
//                       const SizedBox(height: 18),
//                       _submitButton(),
//                       const SizedBox(height: 14),
//                       _secureBadge(),
//                       const SizedBox(height: 12),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _topBar(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
//       child: Row(
//         children: [
//           IconButton(
//             onPressed: () {
//               if (Navigator.of(context).canPop()) {
//                 Navigator.of(context).pop();
//               }
//             },
//             icon: const Icon(
//               Icons.arrow_back_ios,
//               size: 20,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const Expanded(
//             child: Text(
//               'KYC SUBMISSION',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 1.2,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//           ),
//           const SizedBox(width: 48),
//         ],
//       ),
//     );
//   }

//   Widget _progressIndicator() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           _progressBar(active: true),
//           const SizedBox(width: 10),
//           _progressBar(active: true),
//           const SizedBox(width: 10),
//           _progressBar(active: false),
//         ],
//       ),
//     );
//   }

//   Widget _progressBar({required bool active}) {
//     return Container(
//       width: 48,
//       height: 8,
//       decoration: BoxDecoration(
//         gradient: active ? AppColors.surfaceGradient : null,
//         color: active ? null : Colors.white.withOpacity(0.18),
//         borderRadius: BorderRadius.circular(99),
//       ),
//     );
//   }

//   Widget _inputSection() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: AppColors.surfaceGradient,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: Colors.white.withOpacity(0.08)),
//       ),
//       child: Column(
//         children: [
//           _textInputField(
//             label: 'Full Legal Name',
//             hint: 'e.g. John Doe',
//             controller: _nameController,
//           ),
//           const SizedBox(height: 14),
//           _textInputField(
//             label: 'ID / Passport Number',
//             hint: 'Enter identification number',
//             controller: _idController,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _textInputField({
//     required String label,
//     required String hint,
//     required TextEditingController controller,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: AppColors.textPrimary,
//           ),
//         ),
//         const SizedBox(height: 8),
//         TextField(
//           controller: controller,
//           style: const TextStyle(color: AppColors.textPrimary),
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(
//               color: AppColors.textSecondary.withOpacity(0.75),
//             ),
//             filled: true,
//             fillColor: Colors.white.withOpacity(0.08),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: Colors.white.withOpacity(0.12)),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: const BorderSide(color: AppColors.info),
//             ),
//             contentPadding: const EdgeInsets.symmetric(
//               horizontal: 14,
//               vertical: 16,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _documentSection() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: AppColors.surfaceGradient,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: Colors.white.withOpacity(0.08)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'ID Documents',
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 12),
//           Row(
//             children: [
//               Expanded(
//                 child: _uploadCard(
//                   title: 'Front of ID',
//                   file: _frontId,
//                   onTap: () => _pickImage(isFront: true),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _uploadCard(
//                   title: 'Back of ID',
//                   file: _backId,
//                   onTap: () => _pickImage(isFront: false),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           Text(
//             'Supported formats: JPG, PNG (Max 5MB)',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 11,
//               fontStyle: FontStyle.italic,
//               color: AppColors.textSecondary.withOpacity(0.78),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _uploadCard({
//     required String title,
//     required XFile? file,
//     required VoidCallback onTap,
//   }) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(12),
//         child: Ink(
//           height: 132,
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.06),
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(
//               color: Colors.white.withOpacity(0.2),
//               width: 1.4,
//             ),
//           ),
//           child: file == null
//               ? Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: const [
//                     Icon(Icons.add_a_photo, color: AppColors.info, size: 32),
//                     SizedBox(height: 8),
//                     Text(
//                       'Upload ID',
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                   ],
//                 )
//               : ClipRRect(
//                   borderRadius: BorderRadius.circular(10),
//                   child: Image.file(
//                     File(file.path),
//                     fit: BoxFit.cover,
//                     width: double.infinity,
//                     height: double.infinity,
//                   ),
//                 ),
//         ),
//       ),
//     );
//   }

//   Widget _friendlyNote() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: AppColors.info.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppColors.info.withOpacity(0.25)),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Padding(
//             padding: EdgeInsets.only(top: 2),
//             child: Icon(Icons.info, color: AppColors.info, size: 20),
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: RichText(
//               text: TextSpan(
//                 style: TextStyle(
//                   fontSize: 13,
//                   color: AppColors.textSecondary.withOpacity(0.92),
//                   height: 1.35,
//                 ),
//                 children: const [
//                   TextSpan(
//                     text: 'Friendly note: ',
//                     style: TextStyle(
//                       color: AppColors.info,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   TextSpan(
//                     text:
//                         'Only Active users can earn and withdraw. Verification usually takes 24-48 hours.',
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _submitButton() {
//     return Consumer<KycViewModel>(
//       builder: (context, viewModel, _) => SizedBox(
//         width: double.infinity,
//         height: 56,
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: AppColors.surfaceGradient,
//             borderRadius: BorderRadius.circular(14),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.info.withOpacity(0.28),
//                 blurRadius: 12,
//                 offset: const Offset(0, 6),
//               ),
//             ],
//           ),
//           child: ElevatedButton(
//             onPressed: viewModel.isSubmitting
//                 ? null
//                 : () => _submitKyc(context),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.transparent,
//               shadowColor: Colors.transparent,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               elevation: 0,
//             ),
//             child: viewModel.isSubmitting
//                 ? const SizedBox(
//                     width: 22,
//                     height: 22,
//                     child: CircularProgressIndicator(
//                       strokeWidth: 2.2,
//                       color: AppColors.textPrimary,
//                     ),
//                   )
//                 : const Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         'Submit for Verification',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: AppColors.textPrimary,
//                         ),
//                       ),
//                       SizedBox(width: 8),
//                       Icon(
//                         Icons.verified_user,
//                         size: 20,
//                         color: AppColors.textPrimary,
//                       ),
//                     ],
//                   ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _secureBadge() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(
//           Icons.lock,
//           size: 15,
//           color: AppColors.textSecondary.withOpacity(0.6),
//         ),
//         const SizedBox(width: 6),
//         Text(
//           'SECURE & ENCRYPTED',
//           style: TextStyle(
//             fontSize: 10,
//             letterSpacing: 1.1,
//             fontWeight: FontWeight.w700,
//             color: AppColors.textSecondary.withOpacity(0.6),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'dart:io';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/Ui/screen/kyc_two_screen.dart';
import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  State<KycScreen> createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  XFile? _frontId;
  XFile? _backId;
  late KycViewModel _kycViewModel;

  @override
  void initState() {
    super.initState();
    _kycViewModel = KycViewModel();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _kycViewModel.dispose();
    super.dispose();
  }

  Future<void> _pickImage({required bool isFront}) async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked == null || !mounted) return;
    final fileSize = await File(picked.path).length();
    if (fileSize > 5 * 1024 * 1024) {
      _showMessage('Image size must be less than 5MB');
      return;
    }
    setState(() {
      if (isFront)
        _frontId = picked;
      else
        _backId = picked;
    });
  }

  Future<void> _submitKyc(BuildContext buildContext) async {
    final fullName = _nameController.text.trim();
    final idNumber = _idController.text.trim();
    if (fullName.isEmpty) {
      _showMessage('Please enter your full legal name.');
      return;
    }
    if (idNumber.isEmpty) {
      _showMessage('Please enter your ID / passport number.');
      return;
    }
    if (_frontId == null || _backId == null) {
      _showMessage('Please upload both front and back ID images.');
      return;
    }
    if (!mounted) return;

    final result = await _kycViewModel.submitKyc(
      fullName: fullName,
      idPassportNumber: idNumber,
      frontImage: File(_frontId!.path),
      backImage: File(_backId!.path),
    );

    if (!mounted) return;
    if (result) {
      _showMessage('KYC submitted! Verification takes 24-48 hours.');
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider.value(
                value: _kycViewModel,
                child: const KycTwoScreen(),
              ),
            ),
          );
        }
      });
    } else {
      _showMessage(_kycViewModel.errorMessage ?? 'Failed to submit KYC');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: AppColors.surface2,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _kycViewModel,
      builder: (context, child) => Scaffold(
        backgroundColor: AppColors.backgroundDark,
        body: SafeArea(
          child: Column(
            children: [
              _topBar(context),
              _progressIndicator(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      // Section header (matches HomeScreen style)
                      Row(
                        children: [
                          Container(
                            width: 4,
                            height: 28,
                            decoration: BoxDecoration(
                              color: AppColors.primaryYellow,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'Identity Verification',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Provide your legal information as it appears on your government-issued ID.',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _inputSection(),
                      const SizedBox(height: 14),
                      _documentSection(),
                      const SizedBox(height: 14),
                      _friendlyNote(),
                      const SizedBox(height: 20),
                      _submitButton(),
                      const SizedBox(height: 14),
                      _secureBadge(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (Navigator.of(context).canPop()) Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_back_ios,
              size: 20,
              color: AppColors.textPrimary,
            ),
          ),
          const Expanded(
            child: Text(
              'KYC Submission',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  // Progress steps — yellow for active
  Widget _progressIndicator() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 20),
      child: Row(
        children: [
          _stepDot(label: '1', active: true, done: true),
          _stepLine(active: true),
          _stepDot(label: '2', active: true, done: false),
          _stepLine(active: false),
          _stepDot(label: '3', active: false, done: false),
        ],
      ),
    );
  }

  Widget _stepDot({
    required String label,
    required bool active,
    required bool done,
  }) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? AppColors.primaryYellow : AppColors.surface2,
        border: Border.all(
          color: active
              ? AppColors.primaryYellow
              : AppColors.textSecondary.withOpacity(0.2),
        ),
      ),
      child: Center(
        child: done
            ? const Icon(Icons.check, size: 16, color: AppColors.black)
            : Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: active ? AppColors.black : AppColors.textSecondary,
                ),
              ),
      ),
    );
  }

  Widget _stepLine({required bool active}) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: active
              ? AppColors.primaryYellow.withOpacity(0.5)
              : AppColors.textSecondary.withOpacity(0.15),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _inputSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 18,
                decoration: BoxDecoration(
                  color: AppColors.primaryYellow,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Personal Details',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _textInputField(
            label: 'Full Legal Name',
            hint: 'e.g. John Doe',
            controller: _nameController,
            icon: Icons.person_outline,
          ),
          const SizedBox(height: 14),
          _textInputField(
            label: 'ID / Passport Number',
            hint: 'Enter identification number',
            controller: _idController,
            icon: Icons.credit_card_outlined,
          ),
        ],
      ),
    );
  }

  Widget _textInputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.textSecondary),
            prefixIcon: Icon(icon, color: AppColors.primaryYellow, size: 20),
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
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _documentSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 18,
                decoration: BoxDecoration(
                  color: AppColors.primaryYellow,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'ID Documents',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _uploadCard(
                  title: 'Front of ID',
                  file: _frontId,
                  onTap: () => _pickImage(isFront: true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _uploadCard(
                  title: 'Back of ID',
                  file: _backId,
                  onTap: () => _pickImage(isFront: false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Center(
            child: Text(
              'JPG, PNG supported · Max 5MB each',
              style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _uploadCard({
    required String title,
    required XFile? file,
    required VoidCallback onTap,
  }) {
    final bool uploaded = file != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 130,
        decoration: BoxDecoration(
          color: uploaded ? Colors.transparent : AppColors.backgroundDark,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: uploaded
                ? AppColors.success.withOpacity(0.4)
                : AppColors.primaryYellow.withOpacity(0.25),
            width: uploaded ? 1.5 : 1,
          ),
        ),
        child: uploaded
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    Image.file(
                      File(file.path),
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.success,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primaryYellow.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add_a_photo_outlined,
                      color: AppColors.primaryYellow,
                      size: 26,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Tap to upload',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _friendlyNote() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primaryYellow.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primaryYellow.withOpacity(0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline,
            color: AppColors.primaryYellow,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.45,
                ),
                children: [
                  TextSpan(
                    text: 'Note: ',
                    style: TextStyle(
                      color: AppColors.primaryYellow,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text:
                        'Only active users can earn and withdraw. Verification usually takes 24-48 hours.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _submitButton() {
    return Consumer<KycViewModel>(
      builder: (context, viewModel, _) => GestureDetector(
        onTap: viewModel.isSubmitting ? null : () => _submitKyc(context),
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            gradient: viewModel.isSubmitting
                ? null
                : const LinearGradient(
                    colors: [AppColors.primaryYellow, AppColors.lightYellow],
                  ),
            color: viewModel.isSubmitting ? AppColors.surface2 : null,
            borderRadius: BorderRadius.circular(16),
            boxShadow: viewModel.isSubmitting
                ? null
                : [
                    BoxShadow(
                      color: AppColors.primaryYellow.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
          ),
          child: viewModel.isSubmitting
              ? const Center(
                  child: SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: AppColors.primaryYellow,
                    ),
                  ),
                )
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Submit for Verification',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.black,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(
                      Icons.verified_user_outlined,
                      size: 20,
                      color: AppColors.black,
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _secureBadge() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.lock_outline,
          size: 14,
          color: AppColors.textSecondary.withOpacity(0.5),
        ),
        const SizedBox(width: 6),
        Text(
          'SECURE & ENCRYPTED',
          style: TextStyle(
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondary.withOpacity(0.5),
          ),
        ),
      ],
    );
  }
}

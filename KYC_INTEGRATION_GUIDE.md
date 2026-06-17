/// KYC FLOW INTEGRATION GUIDE
/// 
/// This document shows how to integrate the KYC Gate Screen into your app.
/// The KYC Gate Screen automatically routes to the correct screen based on verification status.
/// 
/// ============================================================================
/// STEP 1: Update main.dart or router to use KycGateScreen
/// ============================================================================
/// 
/// When user navigates to KYC section, use:
///
///     Navigator.of(context).push(
///       MaterialPageRoute(
///         builder: (context) => ChangeNotifierProvider.value(
///           value: KycViewModel(), // Create fresh ViewModel
///           child: const KycGateScreen(),
///         ),
///       ),
///     );
///
/// Or if using named routes in main.dart:
///
///     'kyc': (context) => ChangeNotifierProvider(
///       create: (context) => KycViewModel(),
///       child: const KycGateScreen(),
///     ),
///
/// Then navigate:
///     Navigator.of(context).pushNamed('kyc');
///
/// ============================================================================
/// STEP 2: From Profile Screen (Example)
/// ============================================================================
///
/// In profile_screen.dart, update the KYC button:
///
///     GestureDetector(
///       onTap: () {
///         Navigator.of(context).push(
///           MaterialPageRoute(
///             builder: (context) => ChangeNotifierProvider(
///               create: (context) => KycViewModel(),
///               child: const KycGateScreen(),
///             ),
///           ),
///         );
///       },
///       child: Text('Verify Account'),
///     );
///
/// ============================================================================
/// STEP 3: KYC GATE FLOW LOGIC
/// ============================================================================
///
/// The KycGateScreen automatically routes based on API response:
///
/// 1. LOADING STATE
///    Shows spinner + "Checking your KYC status..."
/// 
/// 2. ERROR STATE
///    Shows error message + "Retry" button
///    If API fails, user can retry
/// 
/// 3. ROUTES TO APPROPRIATE SCREEN:
///
///    Case 1: hasSubmitted == false
///    → Show KycScreen (KYC Form)
///    → User fills form and submits
///
///    Case 2: hasSubmitted == true && status == "under_review"
///    → Show KycTwoScreen (Under Review)
///    → Polls API every 5 seconds for status change
///    → Auto-navigates to verified screen when complete
///
///    Case 3: isKycVerified == true
///    → Show KycVerifiedScreen (Success)
///    → Shows "Account Verified" with success message
///
///    Case 4: status == "rejected"
///    → Show KycRejectedScreen (Rejection)
///    → Shows rejection reason
///    → User can resubmit documents
///
/// ============================================================================
/// STEP 4: API RESPONSE HANDLING
/// ============================================================================
///
/// API: GET /api/kyc/myStatus
///
/// Response Examples:
///
/// Not Submitted:
/// {
///   "status": "not_submitted",
///   "hasSubmitted": false,
///   "isKycVerified": false,
///   "rejectionReason": null
/// }
/// → Routes to: KycScreen (form)
///
/// Under Review:
/// {
///   "status": "under_review",
///   "hasSubmitted": true,
///   "isKycVerified": false,
///   "rejectionReason": null,
///   "submittedAt": "2026-04-15T14:49:11.000Z"
/// }
/// → Routes to: KycTwoScreen (under review)
///
/// Verified:
/// {
///   "status": "verified",
///   "hasSubmitted": true,
///   "isKycVerified": true,
///   "rejectionReason": null,
///   "submittedAt": "2026-04-15T14:49:11.000Z",
///   "reviewedAt": "2026-04-17T10:30:00.000Z"
/// }
/// → Routes to: KycVerifiedScreen (success)
///
/// Rejected:
/// {
///   "status": "rejected",
///   "hasSubmitted": true,
///   "isKycVerified": false,
///   "rejectionReason": "ID image is not clear or readable",
///   "submittedAt": "2026-04-15T14:49:11.000Z",
///   "reviewedAt": "2026-04-16T15:20:00.000Z"
/// }
/// → Routes to: KycRejectedScreen (rejected, user can resubmit)
///
/// ============================================================================
/// STEP 5: COMPLETE USAGE EXAMPLE
/// ============================================================================
///
/// In your app's navigation structure:
///
///   class ProfileScreen extends StatelessWidget {
///     @override
///     Widget build(BuildContext context) {
///       return Scaffold(
///         body: Column(
///           children: [
///             // ... other profile widgets ...
///             
///             // Verify Account Button
///             ElevatedButton(
///               onPressed: () => _navigateToKyc(),
///               child: const Text('Verify Account'),
///             ),
///           ],
///         ),
///       );
///     }
///     
///     void _navigateToKyc() {
///       Navigator.of(context).push(
///         MaterialPageRoute(
///           builder: (context) => ChangeNotifierProvider(
///             create: (context) => KycViewModel(),
///             child: const KycGateScreen(),
///           ),
///         ),
///       );
///     }
///   }
///
/// ============================================================================
/// STEP 6: FEATURES
/// ============================================================================
///
/// ✓ Automatic state detection based on API response
/// ✓ Prevents form from showing if already submitted
/// ✓ Handles all 4 KYC states: Form, Under Review, Verified, Rejected
/// ✓ Loading and error states with retry
/// ✓ Auto-navigation when verification completes
/// ✓ Status polling in under review screen
/// ✓ Resubmission flow for rejected KYC
/// ✓ Clean separation of concerns
/// ✓ Production-ready error handling
/// ✓ Proper state management with Provider
///
/// ============================================================================
/// STEP 7: TEST SCENARIOS
/// ============================================================================
///
/// Test 1: New User (Not Submitted)
/// - Navigate to KYC
/// - Should see KYC Form
/// - Fill & submit
/// - Should navigate to Under Review Screen
///
/// Test 2: Under Review
/// - Start with under_review status
/// - Navigate to KYC
/// - Should show Under Review screen
/// - Should poll every 5 seconds
/// - When status changes to verified, should auto-navigate
///
/// Test 3: Already Verified
/// - Start with verified status
/// - Navigate to KYC
/// - Should immediately show Verified Screen
/// - Should show "Account Verified" message
///
/// Test 4: Rejected KYC
/// - Start with rejected status
/// - Navigate to KYC
/// - Should show Rejection screen with reason
/// - User clicks "Resubmit"
/// - Should show Form again
/// - User can resubmit
///
/// ============================================================================

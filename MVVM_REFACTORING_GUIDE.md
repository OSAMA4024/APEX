# APEX Investment Platform - MVVM Refactoring Guide

## Phase 1: Setup Complete ✅

### Files Created:
1. ✅ `lib/viewmodels/transaction_view_model.dart`
2. ✅ Updated `pubspec.yaml` with provider dependency
3. ✅ Updated `main.dart` with MultiProvider setup

### Provider Package Installed: ✅
- Version: 6.1.1

---

## Phase 2: TransactionDetailsScreen Refactoring

### Current State Structure to Migrate:

**State Variables (Move to ViewModel):**
```dart
bool _isLoading
bool _isPickingImage  
bool _showMessage
bool _isFormMode
bool _isGatewaySelectionMode
String? _transactionId
String? _amount
String? _screenshotUrl
String? _userId
String? _errorMessage
File? _selectedImage
List<Map<String, dynamic>> _gateways
Map<String, dynamic>? _selectedGateway
```

**Methods (Move to ViewModel):**
```dart
_fetchGateways() → fetchGateways()
_pickImage() → pickImage() 
_submitTransaction() → submitTransaction()
```

### Refactoring Steps:

#### Step 1: Update Screen Imports
```dart
import 'package:provider/provider.dart';
import 'package:apex_investment_project/viewmodels/transaction_view_model.dart';
```

#### Step 2: Convert StatefulWidget Structure
**Before:**
```dart
class _TransactionDetailsScreenState extends State<TransactionDetailsScreen> {
  bool _isLoading = false;
  // ... other state
  
  @override
  void initState() {
    super.initState();
    _fetchGateways();
  }
}
```

**After:**
```dart
class _TransactionDetailsScreenState extends State<TransactionDetailsScreen> {
  final _amountController = TextEditingController();
  final _transactionIdController = TextEditingController();
  final _depositNameController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = context.read<TransactionViewModel>();
      viewModel.initialize(
        transactionId: widget.transactionId,
        amount: widget.amount,
        screenshotUrl: widget.screenshotUrl,
        userId: widget.userId,
      );
      viewModel.fetchGateways();
    });
  }
}
```

#### Step 3: Replace State Access with Provider
**Before:**
```dart
if (_isLoading) {
  return CircularProgressIndicator();
}
```

**After:**
```dart
final viewModel = context.watch<TransactionViewModel>();
if (viewModel.isLoading) {
  return CircularProgressIndicator();
}
```

#### Step 4: Replace Method Calls
**Before:**
```dart
onPressed: () => _fetchGateways(),
onTap: _pickImage,
onPressed: _submitTransaction,
```

**After:**
```dart
onPressed: () => context.read<TransactionViewModel>().fetchGateways(),
onTap: () async {
  final viewModel = context.read<TransactionViewModel>();
  if (viewModel.isPickingImage) return;
  viewModel.setPickingImage(true);
  try {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (image != null) {
      viewModel.setSelectedImage(File(image.path));
    }
  } catch (e) {
    // Handle error
  } finally {
    viewModel.setPickingImage(false);
  }
},
onPressed: () async {
  final viewModel = context.read<TransactionViewModel>();
  final result = await viewModel.submitTransaction(
    depositName: _depositNameController.text.trim(),
    transactionId: _transactionIdController.text.trim(),
    amount: _amountController.text.trim(),
  );
  // Handle result
},
```

#### Step 5: Update Gateway Selection
**Before:**
```dart
onTap: () {
  setState(() {
    _selectedGateway = gateway;
  });
}
```

**After:**
```dart
onTap: () {
  context.read<TransactionViewModel>().selectGateway(gateway);
}
```

---

## Phase 3: Next Screens to Refactor

### 3.1 HomeViewModel
**File:** `lib/viewmodels/home_view_model.dart`

**State to Manage:**
```dart
int selectedIndex
int? roiRate
bool roiIsActive
bool isLoading
String? errorMessage
int apexCoins
List<String> amounts
List<String> subtitles
```

**Methods:**
```dart
fetchUserData()
fetchRoiDetails()
updateSelectedIndex(int index)
```

### 3.2 AuthViewModel  
**File:** `lib/viewmodels/auth_view_model.dart`

**Screens:** LoginScreen, SignupScreen, OtpVerificationScreen

**State:**
```dart
bool isLoading
String? errorMessage
bool isPasswordVisible
String? savedEmail
```

**Methods:**
```dart
login(String email, String password)
signup(UserData data)
verifyOtp(String email, String otp)
togglePasswordVisibility()
```

### 3.3 TransactionStatusViewModel
**File:** `lib/viewmodels/transaction_status_view_model.dart`

**State:**
```dart
bool isLoading
String? errorMessage
Map<String, dynamic>? transactionData
```

**Methods:**
```dart
fetchTransactionStatus(String transactionId)
refreshStatus()
```

---

## Phase 4: Provider Setup in main.dart

### Complete MultiProvider Configuration:

```dart
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => TransactionViewModel()),
        ChangeNotifierProvider(create: (_) => TransactionStatusViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}
```

---

## Best Practices

### 1. Reading vs Watching
```dart
// Use watch when UI needs to rebuild on state change
final viewModel = context.watch<TransactionViewModel>();

// Use read for one-time actions (button clicks)
context.read<TransactionViewModel>().submitTransaction();
```

### 2. Dispose Controllers in Screen
```dart
@override
void dispose() {
  _amountController.dispose();
  _transactionIdController.dispose();
  _depositNameController.dispose();
  super.dispose();
}
```

### 3. Error Handling Pattern
```dart
// In ViewModel
try {
  // API call
} catch (e) {
  _errorMessage = e.toString();
  notifyListeners();
}

// In View
if (viewModel.errorMessage != null) {
  SnackBarHelper.showError(context, viewModel.errorMessage!);
}
```

### 4. Loading States
```dart
// In ViewModel
_isLoading = true;
notifyListeners();
// ... async operation
_isLoading = false;
notifyListeners();

// In View
if (viewModel.isLoading) {
  return CircularProgressIndicator();
}
```

---

## Migration Checklist

### TransactionDetailsScreen ⏳
- [x] Create TransactionViewModel
- [ ] Update screen imports
- [ ] Convert initState
- [ ] Replace state variables with Provider
- [ ] Update method calls
- [ ] Test gateway selection
- [ ] Test image picking
- [ ] Test transaction submission
- [ ] Verify navigation flow

### HomeScreen ⏳
- [ ] Create HomeViewModel
- [ ] Migrate user data fetch
- [ ] Migrate ROI fetch
- [ ] Update wallet carousel
- [ ] Test loading states

### Auth Screens ⏳
- [ ] Create AuthViewModel
- [ ] Migrate LoginScreen
- [ ] Migrate SignupScreen
- [ ] Migrate OtpVerificationScreen
- [ ] Test complete auth flow

### TransactionStatusScreen ⏳
- [ ] Create TransactionStatusViewModel
- [ ] Migrate status fetch
- [ ] Test refresh functionality
- [ ] Test notification display

---

## Testing Protocol

After each screen refactoring:

1. ✅ App launches without errors
2. ✅ Screen loads correctly
3. ✅ Loading indicators work
4. ✅ Error states display properly
5. ✅ User interactions trigger correct ViewModel methods
6. ✅ Navigation flows remain intact
7. ✅ Snackbars show at correct times
8. ✅ API calls execute successfully
9. ✅ Data persists correctly
10. ✅ UI matches original design exactly

---

## Common Pitfalls to Avoid

❌ **Don't:**
- Use `setState()` in views after migration
- Access ViewModel directly without context
- Forget to call `notifyListeners()` after state changes
- Rebuild entire widget tree unnecessarily

✅ **Do:**
- Use `context.watch` for reactive updates
- Use `context.read` for one-time actions
- Call `notifyListeners()` after every state change
- Keep UI code in views, logic in ViewModels
- Test after each screen migration

---

## Next Steps

1. Complete TransactionDetailsScreen refactoring
2. Test thoroughly
3. Move to HomeScreen
4. Then Auth screens
5. Finally TransactionStatusScreen

The project structure will transform from:
```
lib/
└── Ui/screens/ (contains state + UI)
```

To:
```
lib/
├── viewmodels/ (contains state + logic)
└── Ui/screens/ (contains UI only)
```

---

**Status:** Provider setup complete. Ready to refactor TransactionDetailsScreen fully.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/transaction_service.dart';
import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
import 'package:apex_investment_project/models/user_model.dart';
import 'package:apex_investment_project/models/roi_data.dart';

class StakeScreen extends StatefulWidget {
  const StakeScreen({super.key});

  @override
  State<StakeScreen> createState() => _StakeScreenState();
}

class _StakeScreenState extends State<StakeScreen> {
  final RegExp _decimalInputPattern = RegExp(r'^\d*\.?\d{0,8}$');
  // UI State
  bool isLoading = true;
  String? errorMessage;
  String? profilePictureUrl;
  double earningsProgress = 0.0;
  int _activeTab = 0; // 0 = Contracts, 1 = Daily ROI

  // Data State
  num apexCoins = 0;
  num lockedApexCoins = 0;
  double totalRoiEarned = 0.0;
  RoiData? roiData;
  List<Map<String, dynamic>> pendingUnlockRequests = [];
  bool _isPendingUnlockExpanded = false;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final userId = await ApiClient.getUserId();
      final token = await ApiClient.getToken();

      if ((userId ?? '').isEmpty || (token ?? '').isEmpty) {
        if (mounted) {
          setState(() {
            errorMessage = 'Authentication required';
            isLoading = false;
          });
        }
        return;
      }

      final result = await TransactionService.fetchUserDetails(
        userId: userId!,
        token: token!,
      );

      if (!mounted) return;

      if (result['success'] == true) {
        final data = result['data'] ?? {};
        final user = data['user'] ?? data;

        // Parse UserModel from API response
        final userModel = UserModel.fromJson(user as Map<String, dynamic>);

        // ✅ UI MUST use roiData from backend, not lockedCoinsEntries
        // lockedCoinsEntries lacks profit info (dailyProfit, monthlyProfit, etc.)
        final resolvedRoiData = userModel.roiData;
        if (resolvedRoiData == null) {
          if (mounted) {
            setState(() {
              errorMessage = 'ROI data missing from backend response';
              isLoading = false;
            });
          }
          return;
        }

        // Calculate earnings progress (420 days = 14 months)
        double progress = 0.0;
        if (resolvedRoiData.activeEntries.isNotEmpty) {
          final activeEntry = resolvedRoiData.activeEntries.first;
          progress = (activeEntry.daysElapsed / 420).clamp(0.0, 1.0);
        }

        final pendingResult =
            await TransactionService.fetchMyUnlockRequestStatus(token: token);
        final pendingRequests = _extractPendingUnlockRequests(pendingResult);

        setState(() {
          apexCoins = userModel.apexCoins;
          lockedApexCoins = userModel.lockedApexCoins;
          totalRoiEarned = userModel.totalRoiEarned;
          roiData = resolvedRoiData;
          profilePictureUrl = userModel.profilePictureUrl;
          earningsProgress = progress;
          pendingUnlockRequests = pendingRequests;
          isLoading = false;
          errorMessage = null;
        });
      } else {
        setState(() {
          errorMessage = result['message'] ?? 'Failed to load wallet data';
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          errorMessage = 'Network error occurred: ${e.toString()}';
          isLoading = false;
        });
      }
    }
  }

  List<Map<String, dynamic>> _extractPendingUnlockRequests(
    Map<String, dynamic> result,
  ) {
    if (result['success'] != true) {
      return [];
    }

    final data = result['data'];
    if (data is! Map<String, dynamic>) {
      return [];
    }

    final requests = data['data'];
    if (requests is! List) {
      return [];
    }

    return requests.whereType<Map<String, dynamic>>().toList(growable: false);
  }

  Future<void> _lockApexCoins(num amount) async {
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid amount'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (amount > apexCoins) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Insufficient ApexTokens'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final token = await ApiClient.getToken();
      final result = await TransactionService.lockApexCoins(
        amount: amount,
        token: token,
      );

      if (!mounted) return;

      if (result['success'] == true) {
        final data = result['data'] ?? {};

        // Extract fields from staking response
        final lockedAmount = RoiData.parseDouble(data['lockedAmount']);
        final lockStartDate = LockedCoinsEntry.parseDate(data['lockStartDate']);
        final lockEndDate = LockedCoinsEntry.parseDate(data['lockEndDate']);
        final currentRoiRate = RoiData.parseDouble(data['currentRoiRate']);
        final dailyProfit = RoiData.parseDouble(data['dailyProfit']);
        final monthlyProfit = RoiData.parseDouble(data['monthlyProfit']);
        final remainingApexCoins = RoiData.parseDouble(
          data['remainingApexCoins'],
        );
        final totalLockedAmount = RoiData.parseDouble(
          data['totalLockedAmount'],
        );
        final totalClaimableAmount = RoiData.parseDouble(
          data['totalClaimableAmount'],
        );
        final apexCoinToDollarRate = RoiData.parseDouble(
          data['apexCoinToDollarRate'],
        );

        // Generate unique entry ID
        final entryId =
            data['entryId']?.toString() ??
            data['_id']?.toString() ??
            'entry-${DateTime.now().millisecondsSinceEpoch}';

        final newEntry = LockedCoinsEntry(
          id: entryId,
          amount: (lockedAmount > 0 ? lockedAmount : amount).round(),
          lockStartDate: lockStartDate,
          lockEndDate: lockEndDate,
          status: 'active',
          roiRate: currentRoiRate,
          dailyProfit: dailyProfit,
          monthlyProfit: monthlyProfit,
          // ✅ First entry has 0 earned, not estimated (estimatedTotalProfit is future value)
          totalEarned: 0.0,
          daysElapsedFromApi: 0,
        );

        // Update UI immediately with staking response
        if (mounted) {
          setState(() {
            apexCoins = remainingApexCoins > 0 ? remainingApexCoins : apexCoins;
            lockedApexCoins = totalLockedAmount > 0
                ? totalLockedAmount
                : lockedApexCoins;

            final existingEntries = List<LockedCoinsEntry>.from(
              roiData?.lockedEntries ?? [],
            );
            existingEntries.insert(0, newEntry);

            roiData = RoiData(
              lockedEntries: existingEntries,
              dailyRecords: roiData?.dailyRecords ?? <DailyRoiRecord>[],
              totalLockedAmount:
                  (totalLockedAmount > 0 ? totalLockedAmount : lockedApexCoins)
                      .round(),
              totalClaimableAmount: totalClaimableAmount > 0
                  ? totalClaimableAmount
                  : 0.0,
              currentRoiRate: currentRoiRate,
              apexCoinToDollarRate: apexCoinToDollarRate > 0
                  ? apexCoinToDollarRate
                  : 1.0,
            );
          });
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('ApexTokens staked successfully!'),
            backgroundColor: AppColors.success,
          ),
        );

        // Refresh user data from backend to sync
        await _fetchUserData();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Failed to stake ApexTokens'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> _confirmUnstake(LockedCoinsEntry contract, int index) async {
    setState(() => isLoading = true);

    try {
      final token = await ApiClient.getToken();

      final result = await TransactionService.unstakeApexCoins(
        amount: contract.amount,
        entryId: contract.id,
        token: token,
      );

      if (!mounted) return;

      if (result['success'] == true) {
        // ✅ Immediately update the entry status to unlock-pending
        if (roiData != null) {
          final updatedEntries = roiData!.lockedEntries.map((entry) {
            if (entry.id == contract.id) {
              // Create updated entry with unlock-pending status
              return LockedCoinsEntry(
                id: entry.id,
                amount: entry.amount,
                lockStartDate: entry.lockStartDate,
                lockEndDate: entry.lockEndDate,
                status: 'unlock-pending', // ✅ Update status
                roiRate: entry.roiRate,
                roiRateAtLock: entry.roiRateAtLock,
                dailyProfit: entry.dailyProfit,
                monthlyProfit: entry.monthlyProfit,
                totalEarned: entry.totalEarned,
                claimableProfit: entry.claimableProfit,
                totalClaimedProfit: entry.totalClaimedProfit,
                daysSinceLastClaim: entry.daysSinceLastClaim,
                lastClaimDate: entry.lastClaimDate,
                daysElapsedFromApi: entry.daysElapsedFromApi,
              );
            }
            return entry;
          }).toList();

          // Update roiData with new locked entries
          final updatedRoiData = RoiData(
            lockedEntries: updatedEntries,
            dailyRecords: roiData!.dailyRecords,
            totalLockedAmount: roiData!.totalLockedAmount,
            totalClaimableAmount: roiData!.totalClaimableAmount,
            currentRoiRate: roiData!.currentRoiRate,
            apexCoinToDollarRate: roiData!.apexCoinToDollarRate,
          );

          setState(() {
            roiData = updatedRoiData;
          });
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Unstake request submitted successfully'),
            backgroundColor: AppColors.success,
          ),
        );

        // Refresh data after a short delay to sync with backend
        await Future.delayed(const Duration(seconds: 1));
        if (mounted) {
          await _fetchUserData();
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Failed to unstake'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> _showUnstakeDialog(LockedCoinsEntry contract) async {
    final penalty = contract.getUnstakePenalty();
    final penaltyAmount = (contract.amount * penalty).toInt();
    final finalAmount = contract.getAmountAfterPenalty();

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Unstake Confirmation',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _dialogInfoRow('Original Amount', '${contract.amount} APEX'),
            const SizedBox(height: 12),
            _dialogInfoRow(
              'Penalty',
              '-$penaltyAmount APEX (${(penalty * 100).toStringAsFixed(0)}%)',
              AppColors.primary,
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'You Will Receive',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    '$finalAmount APEX',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Processing Information',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Unstake request will take 7 days. Tokens will be migrated to main wallet after approval.',
                    style: TextStyle(
                      color: AppColors.mutedText,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryYellow,
              foregroundColor: AppColors.black,
            ),
            onPressed: () {
              Navigator.pop(context);
              _confirmUnstake(contract, 0);
            },
            child: const Text(
              'Confirm Unstake',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showLockApexDialog() async {
    final amountController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface1,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Stake More Tokens',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Available: $apexCoins APEX',
                style: const TextStyle(
                  color: AppColors.mutedText,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '1 APEX = \$${roiData?.apexCoinToDollarRate ?? 1.0}',
                style: const TextStyle(color: AppColors.primary, fontSize: 11),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: amountController,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(_decimalInputPattern),
                ],
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Enter amount',
                  hintStyle: const TextStyle(color: AppColors.mutedText),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.textSecondary,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Lock period: 420 days (14 months)',
                style: const TextStyle(
                  color: AppColors.mutedText,
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryYellow,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryYellow.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryYellow,
                        foregroundColor: AppColors.black,
                        shadowColor: AppColors.primaryYellow.withOpacity(0.3),
                      ),
                      onPressed: () {
                        final amount =
                            num.tryParse(amountController.text.trim()) ?? 0;
                        Navigator.pop(context);
                        if (amount > 0) {
                          _lockApexCoins(amount);
                        }
                      },
                      child: const Text(
                        'Stake',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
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

  Widget _dialogInfoRow(String label, String value, [Color? valueColor]) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.mutedText, fontSize: 12),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading && roiData == null) {
      return Scaffold(
        backgroundColor: AppColors.backgroundDark,
        appBar: Coustomappbar(
          profilePictureUrl: profilePictureUrl,
          title: 'Staking & ROI',
        ),
        body: const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation(AppColors.primary),
          ),
        ),
      );
    }

    if (errorMessage != null && roiData == null) {
      return Scaffold(
        backgroundColor: AppColors.backgroundDark,
        appBar: Coustomappbar(
          profilePictureUrl: profilePictureUrl,
          title: 'Staking & ROI',
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                errorMessage ?? 'An error occurred',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                ),
                onPressed: _fetchUserData,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: Coustomappbar(
        profilePictureUrl: profilePictureUrl,
        title: 'Staking & ROI',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: _heroTotalStaked()),
            const SizedBox(height: 8),
            Center(child: _roiBadge()),
            const SizedBox(height: 20),
            _progressSection(),
            const SizedBox(height: 20),
            _buildTabButtons(),
            const SizedBox(height: 16),
            if (_activeTab == 0)
              _buildContractsView()
            else
              _buildDailyRoiView(),
            if (pendingUnlockRequests.isNotEmpty) ...[
              const SizedBox(height: 20),
              Divider(color: AppColors.textSecondary.withOpacity(0.3)),
              const SizedBox(height: 10),
              _pendingUnlockRequestsSection(),
            ],
            const SizedBox(height: 24),
            _bottomAction(),
            const SizedBox(height: 150),
          ],
        ),
      ),
    );
  }

  Widget _heroTotalStaked() => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Text(
              isLoading ? 'Loading...' : '$lockedApexCoins APEX',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Total Staked Balance',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.mutedText,
          ),
        ),
      ],
    ),
  );

  Widget _roiBadge() => Column(
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: AppColors.primaryYellow.withOpacity(0.4),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryYellow.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          roiData != null && roiData!.currentRoiRate > 0
              ? '+${roiData!.currentRoiRate.toStringAsFixed(2)}% ROI'
              : 'ROI Inactive',
          style: const TextStyle(
            color: AppColors.primaryYellow,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      const SizedBox(height: 8),
      const Text(
        'Monthly RETURN RATE',
        style: TextStyle(
          fontSize: 11,
          letterSpacing: 2,
          color: AppColors.textSecondary,
        ),
      ),
    ],
  );

  Widget _buildTabButtons() {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                color: _activeTab == 0
                    ? AppColors.primaryYellow
                    : AppColors.surface2,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _activeTab == 0
                      ? AppColors.primaryYellow
                      : AppColors.textSecondary.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => setState(() => _activeTab = 0),
                child: Text(
                  'Active Contracts',
                  style: TextStyle(
                    color: _activeTab == 0
                        ? AppColors.black
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                color: _activeTab == 1
                    ? AppColors.primaryYellow
                    : AppColors.surface2,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _activeTab == 1
                      ? AppColors.primaryYellow
                      : AppColors.textSecondary.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => setState(() => _activeTab = 1),
                child: Text(
                  'Daily ROI',
                  style: TextStyle(
                    color: _activeTab == 1
                        ? AppColors.black
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContractsView() {
    if (roiData != null && roiData!.activeEntries.isNotEmpty) {
      return Column(children: [..._buildContractsList()]);
    } else {
      return _emptyContractsCard();
    }
  }

  Widget _buildDailyRoiView() {
    if (roiData != null &&
        (roiData!.activeEntries.isNotEmpty ||
            roiData!.dailyRecords.isNotEmpty)) {
      return _buildDailyRoiTable();
    } else {
      return _emptyRecordsCard();
    }
  }

  Widget _progressSection() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Earnings Progress',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            '${(earningsProgress * 100).toStringAsFixed(0)}%',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryYellow,
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: LinearProgressIndicator(
          value: earningsProgress,
          minHeight: 14,
          backgroundColor: AppColors.surface2,
          valueColor: AlwaysStoppedAnimation(AppColors.primaryYellow),
        ),
      ),
      const SizedBox(height: 12),
      const Text(
        'ROI is calculated automatically based on staked tokens.',
        style: TextStyle(
          fontSize: 12,
          fontStyle: FontStyle.italic,
          color: AppColors.textSecondary,
        ),
        textAlign: TextAlign.center,
      ),
    ],
  );

  List<Widget> _buildContractsList() {
    if (roiData == null) return [];
    return roiData!.activeEntries.asMap().entries.map((entry) {
      final index = entry.key;
      final contract = entry.value;
      return _contractCard(index: index, contract: contract);
    }).toList();
  }

  Widget _pendingUnlockRequestsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            setState(() {
              _isPendingUnlockExpanded = !_isPendingUnlockExpanded;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.surface2,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.primaryYellow.withOpacity(0.3),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryYellow.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryYellow.withOpacity(0.15),
                  ),
                  child: const Icon(
                    Icons.hourglass_bottom_rounded,
                    color: AppColors.primaryYellow,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Pending Unlock Requests',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${pendingUnlockRequests.length} Request(s) Pending',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  _isPendingUnlockExpanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: AppColors.primaryYellow,
                  size: 28,
                ),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 220),
          crossFadeState: _isPendingUnlockExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: const SizedBox.shrink(),
          secondChild: Column(
            children: [
              const SizedBox(height: 12),
              ...pendingUnlockRequests.map(_pendingUnlockRequestCard),
            ],
          ),
        ),
      ],
    );
  }

  Widget _pendingUnlockRequestCard(Map<String, dynamic> request) {
    final entryId = request['entryId']?.toString() ?? '';
    final originalAmount = RoiData.parseDouble(request['originalAmount']);
    final penaltyPercentage = RoiData.parseDouble(request['penaltyPercentage']);
    final penaltyAmount = RoiData.parseDouble(request['penaltyAmount']);
    final amountAfterPenalty = RoiData.parseDouble(
      request['amountAfterPenalty'],
    );
    final daysRemaining = request['daysRemaining']?.toString() ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.primaryYellow.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryYellow.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  entryId.isNotEmpty ? 'UNSTAKE REQUEST' : 'Pending Unlock',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryYellow.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: AppColors.primaryYellow.withOpacity(0.3),
                    width: 0.5,
                  ),
                ),
                child: const Text(
                  'PENDING',
                  style: TextStyle(
                    color: AppColors.primaryYellow,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _pendingUnlockMetric('Original', '$originalAmount APEX'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _pendingUnlockMetric(
                  'After Penalty',
                  '$amountAfterPenalty APEX',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primaryYellow.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primaryYellow.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.schedule_rounded,
                  color: AppColors.primaryYellow,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '$daysRemaining days remaining',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _pendingUnlockMetric(
                  'Penalty',
                  '$penaltyPercentage% ($penaltyAmount)',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _pendingUnlockMetric('Wait', '$daysRemaining days'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pendingUnlockMetric(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.primaryYellow.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.primaryYellow,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _contractCard({
    required int index,
    required LockedCoinsEntry contract,
  }) {
    final daysElapsed = contract.daysElapsed;
    final lockDurationDays = contract.lockEndDate
        .difference(contract.lockStartDate)
        .inDays;
    final canUnstake = contract.isUnstakeAllowed;
    final statusColor = contract.status == 'active'
        ? AppColors.success
        : contract.status == 'unlock-pending'
        ? AppColors.highlight
        : AppColors.textSecondary;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.textSecondary.withOpacity(0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryYellow.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Contract #${index + 1}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: statusColor.withOpacity(0.3),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      contract.status.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${contract.roiRate.toStringAsFixed(2)}%',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryYellow,
                    ),
                  ),
                  const Text(
                    'ROI Rate',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _contractInfoItem('Locked', '${contract.amount} APEX'),
              _contractInfoItem(
                'Days Elapsed',
                '$daysElapsed / $lockDurationDays',
              ),
              _contractInfoItem(
                'Daily Profit',
                '\$${contract.dailyProfit.toStringAsFixed(2)}',
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _contractInfoItem(
                'Monthly Profit',
                '\$${contract.monthlyProfit.toStringAsFixed(2)}',
              ),
              _contractInfoItem(
                'Total Earned',
                '\$${contract.totalEarned.toStringAsFixed(2)}',
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (contract.status == 'active')
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: canUnstake
                      ? AppColors.primaryYellow
                      : AppColors.textSecondary.withOpacity(0.2),
                  foregroundColor: canUnstake
                      ? AppColors.black
                      : AppColors.textSecondary,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: canUnstake
                    ? () => _showUnstakeDialog(contract)
                    : null,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(canUnstake ? Icons.lock_open : Icons.lock, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      canUnstake
                          ? 'Unstake (${contract.remainingDays} days remaining)'
                          : 'Locked (${60 - daysElapsed} days remaining)',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            )
          else if (contract.status == 'unlock-pending')
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.primaryYellow.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.primaryYellow.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: const Center(
                child: Text(
                  'Unlock Pending (7 days processing)',
                  style: TextStyle(
                    color: AppColors.primaryYellow,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            )
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.success.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: const Center(
                child: Text(
                  'Unlocked',
                  style: TextStyle(
                    color: AppColors.success,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _contractInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildDailyRoiTable() {
    if (roiData == null) {
      return _emptyRecordsCard();
    }

    final activeEntries = roiData!.activeEntries;
    final computedRows = activeEntries.map((entry) {
      final displayDate = entry.lastClaimDate ?? entry.lockStartDate;
      final txNo = entry.id;

      return DataRow(
        cells: [
          DataCell(
            Text(
              txNo,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 11,
              ),
            ),
          ),
          DataCell(
            Text(
              '${entry.amount}',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 11,
              ),
            ),
          ),
          DataCell(
            Text(
              '\$${entry.dailyProfit.toStringAsFixed(2)}',
              style: const TextStyle(
                color: AppColors.success,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          DataCell(
            Text(
              '${entry.roiRate.toStringAsFixed(2)}%',
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          DataCell(
            Text(
              '${displayDate.month}/${displayDate.day}/${displayDate.year}',
              style: const TextStyle(color: AppColors.mutedText, fontSize: 10),
            ),
          ),
        ],
      );
    }).toList();

    final fallbackRecords = List<DailyRoiRecord>.from(roiData!.dailyRecords)
      ..sort((a, b) => b.date.compareTo(a.date));

    final rows = computedRows.isNotEmpty
        ? computedRows
        : fallbackRecords.take(10).map((record) {
            return DataRow(
              cells: [
                DataCell(
                  Text(
                    record.txNo,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 11,
                    ),
                  ),
                ),
                DataCell(
                  Text(
                    '${record.stakedTokens}',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 11,
                    ),
                  ),
                ),
                DataCell(
                  Text(
                    '\$${record.earnedTokens.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: AppColors.success,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                DataCell(
                  Text(
                    '${record.roiPercent.toStringAsFixed(2)}%',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                DataCell(
                  Text(
                    '${record.date.month}/${record.date.day}/${record.date.year}',
                    style: const TextStyle(
                      color: AppColors.mutedText,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            );
          }).toList();

    if (rows.isEmpty) {
      return _emptyRecordsCard();
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.textSecondary.withOpacity(0.12),
            width: 1,
          ),
        ),
        child: DataTable(
          border: TableBorder.all(
            color: AppColors.textSecondary.withOpacity(0.08),
            width: 1,
          ),
          horizontalMargin: 12,
          columnSpacing: 16,
          dataRowHeight: 48,
          headingRowHeight: 48,
          headingRowColor: MaterialStatePropertyAll(
            AppColors.primaryYellow.withOpacity(0.1),
          ),
          columns: const [
            DataColumn(
              label: Text(
                'TX No',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryYellow,
                ),
              ),
            ),
            DataColumn(
              label: Text(
                'Staked',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryYellow,
                ),
              ),
            ),
            DataColumn(
              label: Text(
                'Earned',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryYellow,
                ),
              ),
            ),
            DataColumn(
              label: Text(
                'ROI %',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryYellow,
                ),
              ),
            ),
            DataColumn(
              label: Text(
                'Date',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryYellow,
                ),
              ),
            ),
          ],
          rows: rows,
        ),
      ),
    );
  }

  Widget _emptyContractsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.textSecondary.withOpacity(0.12),
          width: 1,
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock_outline, color: AppColors.textSecondary, size: 48),
            SizedBox(height: 12),
            Text(
              'No Active Contracts',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Stake Token to start earning ROI',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyRecordsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.textSecondary.withOpacity(0.12),
          width: 1,
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.history_outlined,
              color: AppColors.textSecondary,
              size: 48,
            ),
            SizedBox(height: 12),
            Text(
              'No Daily ROI Records Yet',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'ROI records will appear after your first stake',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomAction() => Column(
    children: [
      ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryYellow,
          foregroundColor: AppColors.black,
          padding: const EdgeInsets.symmetric(vertical: 16),
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 8,
          shadowColor: AppColors.primaryYellow.withOpacity(0.4),
        ),
        onPressed: () {
          Navigator.pushNamed(context, '/purchaseApex');
        },
        icon: const Icon(Icons.shopping_cart),
        label: const Text(
          'Purchase Apex Token',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          minimumSize: const Size(double.infinity, 52),
          side: const BorderSide(color: AppColors.primaryYellow, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: _showLockApexDialog,
        icon: const Icon(Icons.add_circle, color: AppColors.primaryYellow),
        label: const Text(
          'Stake More Tokens',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryYellow,
          ),
        ),
      ),
    ],
  );
}

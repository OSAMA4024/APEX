import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/services/transaction_service.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/Ui/screen/profit_share_history_screen.dart';

class ProfitShareScreen extends StatefulWidget {
  const ProfitShareScreen({super.key});

  @override
  State<ProfitShareScreen> createState() => _ProfitShareScreenState();
}

class _ProfitShareScreenState extends State<ProfitShareScreen> {
  bool isLoading = true;
  Map<String, dynamic>? profitShareData;
  Map<String, dynamic>? lastClaimData;
  String? errorMessage;

  String _shortId(dynamic value, {int max = 8}) {
    final text = (value ?? '').toString().trim();
    if (text.isEmpty) return 'N/A';
    if (text.length <= max) return text;
    return '${text.substring(0, max)}...';
  }

  double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '0') ?? 0;
  }

  int _toInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '0') ?? 0;
  }

  @override
  void initState() {
    super.initState();
    _fetchProfitShares();
  }

  Future<void> _fetchProfitShares() async {
    try {
      final token = await ApiClient.getToken();
      if (token == null) {
        if (mounted) {
          setState(() {
            isLoading = false;
            errorMessage = 'Authentication required';
          });
        }
        return;
      }
      final result =
          await TransactionService.fetchAvailableDownchainProfitShares(
            token: token,
          );
      if (!mounted) return;
      if (result['success']) {
        setState(() {
          profitShareData = result['data'];
          errorMessage = null;
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = result['message'] ?? 'Failed to load profit shares';
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          errorMessage = 'Error: ${e.toString()}';
          isLoading = false;
        });
      }
    }
  }

  Future<void> _handleClaimProfitShares() async {
    try {
      final token = await ApiClient.getToken();
      if (token == null) {
        _showErrorSnackBar('Authentication required');
        return;
      }
      setState(() => isLoading = true);

      final result = await TransactionService.claimDownchainProfitShares(
        token: token,
      );
      if (!mounted) return;

      if (result['success']) {
        final claimData = result['data'] is Map<String, dynamic>
            ? result['data'] as Map<String, dynamic>
            : <String, dynamic>{};
        final totalClaimed = _toDouble(claimData['totalClaimedAmount']);
        setState(() => lastClaimData = claimData);
        _showSuccessSnackBar(
          'Successfully claimed \$${totalClaimed.toStringAsFixed(2)}',
        );
        await _fetchProfitShares();
      } else {
        setState(() => isLoading = false);
        _showErrorSnackBar(
          result['message'] ?? 'Failed to claim profit shares',
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
        _showErrorSnackBar('Failed to claim profit shares');
      }
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profit Share',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: AppColors.primaryYellow),
            tooltip: 'History',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ProfitShareHistoryScreen(),
              ),
            ),
          ),
        ],
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.textSecondary.withOpacity(0.1),
          ),
        ),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.primaryYellow,
                ),
              ),
            )
          : errorMessage != null
          ? _buildErrorState()
          : _buildContentState(),
    );
  }

  // ── Error state ────────────────────────────────────────────────────────────
  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 56,
            color: AppColors.error.withOpacity(0.7),
          ),
          const SizedBox(height: 16),
          Text(
            errorMessage ?? 'An error occurred',
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: _fetchProfitShares,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryYellow, AppColors.lightYellow],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text(
                'Retry',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Content state ──────────────────────────────────────────────────────────
  Widget _buildContentState() {
    final data = profitShareData ?? <String, dynamic>{};
    final double totalClaimable = _toDouble(data['totalClaimable']);
    final detailsRaw = data['details'];
    final List details = detailsRaw is List ? detailsRaw : const [];

    final claimedData = lastClaimData ?? <String, dynamic>{};
    final double totalClaimed = _toDouble(claimedData['totalClaimedAmount']);
    final double p2pWalletAmount = _toDouble(claimedData['p2pWalletAmount']);
    final double accountBalanceAmount = _toDouble(
      claimedData['accountBalanceAmount'],
    );
    final String claimedAt = (claimedData['claimedAt'] ?? '').toString();
    final claimDetailsRaw = claimedData['claimDetails'];
    final List claimDetails = claimDetailsRaw is List
        ? claimDetailsRaw
        : const [];

    final levelMap = <int, Map<String, dynamic>>{};
    for (final item in details) {
      if (item is Map<String, dynamic>) {
        final level = (item['level'] ?? 0) as num;
        levelMap[level.toInt()] = item;
      }
    }
    final levelBreakdown = levelMap.values.toList()
      ..sort((a, b) => (a['level'] ?? 0).compareTo(b['level'] ?? 0));

    return SingleChildScrollView(
      child: Column(
        children: [
          // ── Hero card ─────────────────────────────────────────────────────
          Container(
            margin: const EdgeInsets.all(16),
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
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryYellow.withOpacity(0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon + label
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.black.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.pie_chart_outline,
                        color: AppColors.black,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'PROFIT SHARE',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                        color: AppColors.black.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Big claimable amount
                Text(
                  '\$${totalClaimable.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w800,
                    color: AppColors.black,
                    height: 1.0,
                  ),
                ),
                Text(
                  'Total Claimable',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.black.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 20),

                // Stats row inside card
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.black.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _heroStat(
                          'Users',
                          '${details.length}',
                          Icons.group_outlined,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: AppColors.black.withOpacity(0.15),
                      ),
                      Expanded(
                        child: _heroStat(
                          'Claimable',
                          '\$${totalClaimable.toStringAsFixed(2)}',
                          Icons.account_balance_wallet_outlined,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Claim button ──────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: totalClaimable > 0 ? _handleClaimProfitShares : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: totalClaimable > 0
                        ? AppColors.primaryYellow
                        : AppColors.surface2,
                    borderRadius: BorderRadius.circular(14),
                    border: totalClaimable > 0
                        ? null
                        : Border.all(
                            color: AppColors.textSecondary.withOpacity(0.2),
                          ),
                  ),
                  child: Center(
                    child: Text(
                      totalClaimable > 0
                          ? 'Claim  \$${totalClaimable.toStringAsFixed(2)}'
                          : 'No Claimable Amounts',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: totalClaimable > 0
                            ? AppColors.black
                            : AppColors.textSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 28),

          // ── Level breakdown ───────────────────────────────────────────────
          if (levelBreakdown.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionHeader('Available by Level'),
                  const SizedBox(height: 12),
                  ...levelBreakdown.map(
                    (item) => _buildLevelCard(item, totalClaimable),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],

          // ── Last claimed ──────────────────────────────────────────────────
          if (claimDetails.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionHeader('Last Claimed'),
                  const SizedBox(height: 12),

                  // Summary of last claim
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface2,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.success.withOpacity(0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _kvRow(
                          'Total Claimed',
                          '\$${totalClaimed.toStringAsFixed(2)}',
                          valueColor: AppColors.success,
                        ),
                        _kvRow(
                          'P2P Wallet',
                          '\$${p2pWalletAmount.toStringAsFixed(2)}',
                        ),
                        _kvRow(
                          'Account Balance',
                          '\$${accountBalanceAmount.toStringAsFixed(2)}',
                        ),
                        _kvRow(
                          'Processed Users',
                          '${_toInt(claimedData['downchainUsersProcessed'])}',
                        ),
                        if (claimedAt.isNotEmpty)
                          _kvRow('Claimed At', claimedAt),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...claimDetails.map(
                    (item) => _buildClaimDetailCard(
                      item is Map<String, dynamic> ? item : <String, dynamic>{},
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],

          // ── Downchain sources ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: details.isNotEmpty
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionHeader('Downchain Sources'),
                      const SizedBox(height: 12),
                      ...details.map((item) => _buildProfitShareCard(item)),
                    ],
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Column(
                      children: [
                        Icon(
                          Icons.trending_down,
                          size: 56,
                          color: AppColors.textSecondary.withOpacity(0.25),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'No Profit Share Data Yet',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Build your downchain to earn profit shares',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),

          const SizedBox(height: 100),
        ],
      ),
    );
  }

  // ── Hero stat column ───────────────────────────────────────────────────────
  Widget _heroStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 18, color: AppColors.black.withOpacity(0.5)),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AppColors.black,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: AppColors.black.withOpacity(0.55),
          ),
        ),
      ],
    );
  }

  // ── Section header — matches HomeScreen "Recent Activity" style ────────────
  Widget _sectionHeader(String title) {
    return Row(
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
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  // ── Level card ─────────────────────────────────────────────────────────────
  Widget _buildLevelCard(
    Map<String, dynamic> levelData,
    double totalClaimable,
  ) {
    final level = levelData['level'] ?? 0;
    final totalAmount = (levelData['downchainClaimableAmount'] ?? 0.0) as num;
    final count = (levelData['activeEntries'] ?? 0) as num;
    final pct = totalClaimable > 0
        ? (totalAmount.toDouble() / totalClaimable) * 100
        : 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryYellow.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Badge
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primaryYellow.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primaryYellow.withOpacity(0.3),
                  ),
                ),
                child: Center(
                  child: Text(
                    'L$level',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryYellow,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Level $level Earnings',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$count active entr${count != 1 ? 'ies' : 'y'}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${totalAmount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.success,
                    ),
                  ),
                  Text(
                    '${pct.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: pct / 100,
              minHeight: 5,
              backgroundColor: AppColors.textSecondary.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(
                AppColors.primaryYellow.withOpacity(0.8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Profit share card (downchain sources) ──────────────────────────────────
  Widget _buildProfitShareCard(Map<String, dynamic> profitShare) {
    final userName = (profitShare['downchainUserName'] ?? 'Unknown User')
        .toString();
    final userEmail = (profitShare['downchainUserEmail'] ?? '').toString();
    final userId = profitShare['downchainUserId'] ?? '';
    final level = profitShare['level'] ?? 0;
    final sharePercentage = profitShare['sharePercentage'] ?? 0;
    final double downchainClaimable = _toDouble(
      profitShare['downchainClaimableAmount'],
    );
    final double uplineShare = _toDouble(profitShare['uplineShareAmount']);
    final activeEntries = profitShare['activeEntries'] ?? 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFCE93D8).withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User header
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFCE93D8).withOpacity(0.15),
                  border: Border.all(
                    color: const Color(0xFFCE93D8).withOpacity(0.3),
                    width: 0.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    userName.isNotEmpty ? userName[0].toUpperCase() : '?',
                    style: const TextStyle(
                      color: Color(0xFFCE93D8),
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      userEmail,
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary.withOpacity(0.7),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'ID: ${_shortId(userId)}  •  L$level',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.textSecondary.withOpacity(0.55),
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Container(height: 1, color: AppColors.textSecondary.withOpacity(0.1)),
          const SizedBox(height: 12),

          // Three stats
          Row(
            children: [
              Expanded(
                child: _earningsStat(
                  'Claimable',
                  '\$${downchainClaimable.toStringAsFixed(2)}',
                  AppColors.success,
                ),
              ),
              Expanded(
                child: _earningsStat(
                  'Upline Share',
                  '\$${uplineShare.toStringAsFixed(2)}',
                  const Color(0xFF4FC3F7),
                ),
              ),
              Expanded(
                child: _earningsStat(
                  'Active Entries',
                  '$activeEntries',
                  const Color(0xFFFFB74D),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Container(height: 1, color: AppColors.textSecondary.withOpacity(0.1)),
          const SizedBox(height: 10),

          _kvRow('Level', 'L$level'),
          _kvRow('Share %', '$sharePercentage%'),
          _kvRow('Claimable', '\$${downchainClaimable.toStringAsFixed(2)}'),
          _kvRow('Upline Share', '\$${uplineShare.toStringAsFixed(2)}'),
          _kvRow('Active Entries', '$activeEntries'),
        ],
      ),
    );
  }

  // ── Claim detail card ──────────────────────────────────────────────────────
  Widget _buildClaimDetailCard(Map<String, dynamic> claim) {
    final userName = (claim['downchainUserName'] ?? 'Unknown User').toString();
    final userId = claim['downchainUserId'] ?? '';
    final level = _toInt(claim['level']);
    final sharePercentage = _toDouble(claim['sharePercentage']);
    final downchainClaimable = _toDouble(claim['downchainClaimableAmount']);
    final shareAmount = _toDouble(claim['shareAmount']);
    final entriesRaw = claim['entries'];
    final List entries = entriesRaw is List ? entriesRaw : const [];

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.success.withOpacity(0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.success.withOpacity(0.12),
                  border: Border.all(
                    color: AppColors.success.withOpacity(0.25),
                    width: 0.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    userName.isNotEmpty ? userName[0].toUpperCase() : '?',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.success,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$userName  •  L$level',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      'ID: ${_shortId(userId)}',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _kvRow('Share %', '${sharePercentage.toStringAsFixed(0)}%'),
          _kvRow(
            'Downchain Claimable',
            '\$${downchainClaimable.toStringAsFixed(2)}',
          ),
          _kvRow('Claimed Share', '\$${shareAmount.toStringAsFixed(2)}'),
          _kvRow('Entries', '${entries.length}'),
        ],
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  Widget _earningsStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _kvRow(String key, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text(
              key,
              style: TextStyle(
                color: AppColors.textSecondary.withOpacity(0.7),
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: valueColor ?? AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

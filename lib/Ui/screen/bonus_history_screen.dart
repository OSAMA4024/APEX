import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:apex_investment_project/services/api_client.dart';

class BonusHistoryScreen extends StatefulWidget {
  const BonusHistoryScreen({Key? key}) : super(key: key);

  @override
  State<BonusHistoryScreen> createState() => _BonusHistoryScreenState();
}

class _BonusHistoryScreenState extends State<BonusHistoryScreen> {
  static const String _apiDomain = 'https://api.getapextoken.com';

  bool isLoading = true;
  List<dynamic> bonuses = [];
  Map<String, dynamic>? summary;
  Map<String, dynamic>? pagination;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchBonusHistory();
  }

  Future<void> fetchBonusHistory() async {
    setState(() {
      isLoading = true;
      error = null;
    });
    try {
      final headers = await ApiClient.authHeaders();
      final response = await http.get(
        Uri.parse('$_apiDomain/api/users/bonusHistory'),
        headers: headers,
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          bonuses = data['data']['bonuses'] ?? [];
          summary = data['data']['summary'];
          pagination = data['data']['pagination'];
          isLoading = false;
        });
      } else {
        setState(() {
          error = 'Failed to load bonus history.';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        error = 'Error: $e';
        isLoading = false;
      });
    }
  }

  String _formatAmount(dynamic value) {
    if (value is num) return value.toStringAsFixed(value % 1 == 0 ? 0 : 2);
    return value?.toString() ?? '0';
  }

  String _formatDate(dynamic isoDate) {
    if (isoDate == null) return 'N/A';
    final raw = isoDate.toString();
    if (!raw.contains('T')) return raw;
    return raw.split('T').first;
  }

  String _buildReferralPath(List<dynamic> path) {
    if (path.isEmpty) return 'N/A';
    return path
        .map(
          (item) =>
              '${item['fullName'] ?? 'Unknown'} (L${item['level'] ?? '-'})',
        )
        .join(' → ');
  }

  // ── Stat chip (dark bg, used inside bonus cards) ──────────────────────────
  Widget _statChip({
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.backgroundDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // ── Summary card — yellow gradient, matches HomeScreen wallet card ─────────
  Widget _summaryCard(BuildContext context) {
    final levelBreakdown = summary!['levelBreakdown'] as List<dynamic>? ?? [];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(20),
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
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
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
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'BONUS SUMMARY',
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

          // Big total
          Text(
            '\$${_formatAmount(summary!['totalBonusEarned'])}',
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w800,
              color: AppColors.black,
              height: 1.1,
            ),
          ),
          Text(
            'Total Earned',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.black.withOpacity(0.6),
            ),
          ),

          const SizedBox(height: 16),

          // Chips row
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _summaryChip(
                'Transactions',
                '${summary!['totalTransactions'] ?? 0}',
              ),
              _summaryChip(
                'Claimed',
                '\$${_formatAmount(summary!['claimed']?['amount'])}  •  ${summary!['claimed']?['count'] ?? 0}',
              ),
              _summaryChip(
                'Unclaimed',
                '\$${_formatAmount(summary!['unclaimed']?['amount'])}  •  ${summary!['unclaimed']?['count'] ?? 0}',
              ),
            ],
          ),

          // Level breakdown
          if (levelBreakdown.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              'LEVEL BREAKDOWN',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.black.withOpacity(0.55),
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: levelBreakdown
                  .map(
                    (item) => _summaryChip(
                      'Level ${item['_id']}',
                      '\$${_formatAmount(item['totalAmount'])}  •  ${item['count']} tx',
                    ),
                  )
                  .toList(),
            ),
          ],

          if (pagination != null) ...[
            const SizedBox(height: 12),
            Text(
              'Page ${pagination!['currentPage'] ?? 1} / ${pagination!['totalPages'] ?? 1}  •  ${pagination!['totalItems'] ?? 0} items',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.black.withOpacity(0.5),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _summaryChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.black.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: AppColors.black.withOpacity(0.55),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }

  // ── Bonus card — surface2, matches HomeScreen activity items ──────────────
  Widget _bonusCard(BuildContext context, Map<String, dynamic> bonus) {
    final fromUser = bonus['fromUserId'] ?? {};
    final referralPath = bonus['referralPath'] as List<dynamic>? ?? [];
    final transactions = bonus['transactions'] as List<dynamic>? ?? [];
    final totalBonus = transactions.fold<num>(
      0,
      (sum, tx) => sum + ((tx['bonusAmount'] as num?) ?? 0),
    );

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primaryYellow.withOpacity(0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          backgroundColor: AppColors.surface2,
          collapsedBackgroundColor: AppColors.surface2,
          textColor: AppColors.textPrimary,
          collapsedTextColor: AppColors.textPrimary,
          iconColor: AppColors.primaryYellow,
          collapsedIconColor: AppColors.textSecondary,

          // Leading avatar
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryYellow.withOpacity(0.15),
              border: Border.all(
                color: AppColors.primaryYellow.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Center(
              child: Text(
                ((fromUser['fullName'] ?? '?') as String).isNotEmpty
                    ? (fromUser['fullName'] as String)[0].toUpperCase()
                    : '?',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryYellow,
                ),
              ),
            ),
          ),

          title: Text(
            fromUser['fullName'] ?? 'Unknown',
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              fontSize: 15,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fromUser['email'] ?? 'N/A',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Path: ${_buildReferralPath(referralPath)}',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary.withOpacity(0.55),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _statChip(
                      label: 'Transactions',
                      value: '${transactions.length}',
                    ),
                    _statChip(
                      label: 'Total Bonus',
                      value: '\$${_formatAmount(totalBonus)}',
                      valueColor: AppColors.primaryYellow,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Transaction rows
          children: transactions.map((tx) {
            final isClaimed = tx['isClaimed'] == true;
            final statusColor = isClaimed
                ? AppColors.success
                : const Color(0xFFFFB74D); // amber for pending

            return Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.backgroundDark,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: statusColor.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: statusColor.withOpacity(0.12),
                      border: Border.all(
                        color: statusColor.withOpacity(0.25),
                        width: 0.5,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.card_giftcard_outlined,
                        color: statusColor,
                        size: 17,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Bonus  ${tx['bonusPercentage'] ?? 0}%  •  Level ${tx['level'] ?? '-'}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Text(
                              '+\$${_formatAmount(tx['bonusAmount'])}',
                              style: TextStyle(
                                color: statusColor,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _kvRow(
                          'Investment',
                          '\$${_formatAmount(tx['investmentAmount'])}',
                        ),
                        _kvRow(
                          'Direct Referrals',
                          '${tx['activeDirectReferralsAtTime'] ?? 0}',
                        ),
                        _kvRow('Claimed At', _formatDate(tx['claimedAt'])),
                        _kvRow(
                          'Stake ID',
                          tx['stakeEntryId']?.toString() ?? 'N/A',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _kvRow(String key, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              key,
              style: TextStyle(
                fontSize: 11,
                color: AppColors.textSecondary.withOpacity(0.7),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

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
          'Bonus History',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppColors.primaryYellow),
            onPressed: fetchBonusHistory,
          ),
        ],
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
          : error != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, color: AppColors.error, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    error!,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.error,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: fetchBonusHistory,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.primaryYellow,
                            AppColors.lightYellow,
                          ],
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
            )
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 100),
              itemCount: bonuses.length + (summary != null ? 1 : 0),
              itemBuilder: (context, index) {
                if (summary != null && index == 0) {
                  return _summaryCard(context);
                }
                final listIndex = summary != null ? index - 1 : index;
                return _bonusCard(
                  context,
                  bonuses[listIndex] as Map<String, dynamic>,
                );
              },
            ),
    );
  }
}

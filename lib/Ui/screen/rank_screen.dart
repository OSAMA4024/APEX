import 'package:apex_investment_project/Ui/widgets/coustomappbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:apex_investment_project/viewmodels/rank_view_model.dart';
import '../../core/theme/appcolors.dart';

class RankScreen extends StatefulWidget {
  const RankScreen({super.key});

  @override
  State<RankScreen> createState() => _RankScreenState();
}

class _RankScreenState extends State<RankScreen> {
  int? _expandedLeg;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RankViewModel>().fetchUserRank();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<RankViewModel>();

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: Coustomappbar(
        title: 'RANKINGS',
        profilePictureUrl: viewModel.profilePictureUrl,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // _topBar(context),
            Expanded(
              child: viewModel.isLoading && !viewModel.hasData
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    )
                  : viewModel.errorMessage != null && !viewModel.hasData
                  ? _errorState(viewModel)
                  : RefreshIndicator(
                      onRefresh: viewModel.refresh,
                      color: AppColors.primary,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 120),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _profileHeader(viewModel),
                            _progressCard(viewModel),
                            if (viewModel.hasRewardAt100)
                              _rewardsSection(viewModel),
                            _requirements(viewModel),
                            _legsOverview(viewModel),
                            _rankingLadder(viewModel),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _errorState(RankViewModel viewModel) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: AppColors.primary, size: 42),
            const SizedBox(height: 10),
            Text(
              viewModel.errorMessage ?? 'Unable to load rank data',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: viewModel.fetchUserRank,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.backgroundDark,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileHeader(RankViewModel viewModel) {
    final rankImagePath = _rankCharacterAsset(viewModel.rankLevel);
    const defaultRankImagePath = 'assets/images/ranksimage/1.jpeg';

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            width: 180,
            height: 180,
            padding: const EdgeInsets.all(05),
            decoration: BoxDecoration(
              gradient: AppColors.surfaceGradient,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: AppColors.primary.withOpacity(0.35)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.2),
                  blurRadius: 20,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(90),
              child: Image.asset(
                rankImagePath,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) {
                  return Image.asset(
                    defaultRankImagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) {
                      return const Center(
                        child: Icon(
                          Icons.military_tech,
                          color: AppColors.primary,
                          size: 64,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '${viewModel.currentRankDisplay} ',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(height: 6),
          const Text(
            'CURRENT TIER',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.mutedText,
              letterSpacing: 1.4,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Rank ${viewModel.rankLevel} of 7',
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.info,
            ),
          ),
          const SizedBox(height: 16),
          _primaryButton('View Rank Perks'),
        ],
      ),
    );
  }

  String _rankCharacterAsset(int rankLevel) {
    switch (rankLevel) {
      case 1:
        return 'assets/images/ranksimage/1.jpeg';
      case 2:
        return 'assets/images/ranksimage/2.jpeg';
      case 3:
        return 'assets/images/ranksimage/3.jpeg';
      case 4:
        return 'assets/images/ranksimage/4.jpeg';
      case 5:
        return 'assets/images/ranksimage/5.jpeg';
      case 6:
        return 'assets/images/ranksimage/6.jpeg';
      case 7:
        return 'assets/images/ranksimage/7.jpeg';
      default:
        return 'assets/images/ranksimage/1.jpeg';
    }
  }

  String _formatRank(String value) {
    return value
        .split('_')
        .where((part) => part.trim().isNotEmpty)
        .map(
          (part) =>
              '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}',
        )
        .join(' ');
  }

  int _parseInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '0') ?? 0;
  }

  String _formatCurrency(dynamic value) {
    final amount = value is num
        ? value.toDouble()
        : double.tryParse(value?.toString() ?? '0') ?? 0;
    if (amount == amount.roundToDouble()) {
      return '\$${amount.toInt()}';
    }
    return '\$${amount.toStringAsFixed(2)}';
  }

  Widget _progressCard(RankViewModel viewModel) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(20),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'UP NEXT',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.mutedText,
                        letterSpacing: 1.3,
                      ),
                    ),
                    Text(
                      viewModel.nextRankDisplay,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${viewModel.progressPercentage.toStringAsFixed(2)}%',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: viewModel.progressValue,
                minHeight: 10,
                backgroundColor: Colors.white.withOpacity(0.22),
                valueColor: AlwaysStoppedAnimation(AppColors.primary),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.trending_up, size: 16, color: AppColors.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    viewModel.progressLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.mutedText,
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

  Widget _rewardsSection(RankViewModel viewModel) {
    final rewards = viewModel.rewards;
    final claimableReward = viewModel.firstPendingReward;

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Rewards Unlocked'),
          if (rewards.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: AppColors.surfaceGradient,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Text(
                  'Reward is unlocked, but no reward records were returned yet.',
                  style: TextStyle(color: AppColors.textPrimary),
                ),
              ),
            )
          else
            for (final reward in rewards)
              _rewardCard(
                reward: reward,
                canClaim:
                    claimableReward != null &&
                    claimableReward['id'] == reward['id'],
                onClaim: () async {
                  final success = await context
                      .read<RankViewModel>()
                      .claimReward(reward['id'].toString());
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        success
                            ? 'Reward claimed successfully'
                            : context.read<RankViewModel>().errorMessage ??
                                  'Failed to claim reward',
                      ),
                    ),
                  );
                },
                isClaiming: viewModel.isClaimingReward,
              ),
        ],
      ),
    );
  }

  Widget _rewardCard({
    required Map<String, dynamic> reward,
    required bool canClaim,
    required Future<void> Function() onClaim,
    required bool isClaiming,
  }) {
    final status = (reward['status'] ?? '').toString().toLowerCase();
    final isClaimed = status == 'claimed';
    final rankName = _formatRank((reward['rank'] ?? '').toString());
    final period = (reward['rewardPeriod'] ?? '').toString();
    final amount = _formatCurrency(reward['amount']);
    final statusLabel = isClaimed ? 'Claimed' : 'Pending';
    final statusColor = isClaimed ? Colors.greenAccent : AppColors.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: canClaim
                ? AppColors.primaryYellow.withOpacity(0.3)
                : AppColors.textSecondary.withOpacity(0.1),
            width: 1,
          ),
          boxShadow: canClaim
              ? [
                  BoxShadow(
                    color: AppColors.primaryYellow.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.16),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: statusColor.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    isClaimed ? Icons.verified : Icons.card_giftcard,
                    color: statusColor,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        rankName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        period,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.mutedText,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    statusLabel.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  amount,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (canClaim && !isClaimed)
                  ElevatedButton(
                    onPressed: isClaiming ? null : onClaim,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.backgroundDark,
                    ),
                    child: isClaiming
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Claim Reward'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _requirements(RankViewModel viewModel) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Requirement Milestones'),
          _requirementTile(
            icon: Icons.account_balance_wallet,
            title: 'Team Volume',
            subtitle: 'Total team sales counted for rank',
            value: '\$${viewModel.totalSales}',
            target: 'Target: \$${viewModel.requiredSales}',
          ),
          _requirementTile(
            icon: Icons.groups,
            title: 'Minimum Directs',
            subtitle: 'Direct members with min active stake',
            value:
                '${viewModel.qualifyingDirects}/${viewModel.requiredDirects}',
            target: viewModel.meetsDirectRequirement
                ? 'Requirement met'
                : '${viewModel.requiredDirects - viewModel.qualifyingDirects} more needed',
            highlight: viewModel.meetsDirectRequirement,
          ),
        ],
      ),
    );
  }

  Widget _rankingLadder(RankViewModel viewModel) {
    final allRanks = List<Map<String, dynamic>>.from(viewModel.allRanks)
      ..sort((a, b) => _parseInt(a['level']).compareTo(_parseInt(b['level'])));
    final currentLevel = viewModel.rankLevel;

    return Padding(
      padding: const EdgeInsets.only(top: 32, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Ranking Ladder'),
          if (allRanks.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'No ranks available',
                style: TextStyle(color: AppColors.mutedText, fontSize: 14),
              ),
            )
          else
            for (final rank in allRanks)
              _rankLadderCard(rank: rank, currentLevel: currentLevel),
        ],
      ),
    );
  }

  Widget _rankLadderCard({
    required Map<String, dynamic> rank,
    required int currentLevel,
  }) {
    final level = _parseInt(rank['level']);
    final isCurrent = level == currentLevel;
    final isLocked = level > currentLevel;
    final rankName = _formatRank((rank['name'] ?? '').toString());
    final description = (rank['description'] ?? '').toString();
    final statusLabel = isCurrent
        ? 'Current'
        : isLocked
        ? 'Locked'
        : 'Completed';
    final statusColor = isCurrent
        ? Color(0xFF2196F3)
        : isLocked
        ? Colors.orange
        : Color(0xFF4CAF50);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isCurrent
              ? AppColors.primaryYellow.withOpacity(0.12)
              : AppColors.surface2,
          borderRadius: BorderRadius.circular(18),
          border: isCurrent
              ? Border.all(color: AppColors.primaryYellow, width: 2)
              : Border.all(
                  color: AppColors.textSecondary.withOpacity(0.12),
                  width: 1,
                ),
          boxShadow: isCurrent
              ? [
                  BoxShadow(
                    color: AppColors.primaryYellow.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: isCurrent
                        ? AppColors.primaryYellow.withOpacity(0.18)
                        : statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    isLocked
                        ? Icons.lock
                        : isCurrent
                        ? Icons.military_tech
                        : Icons.verified,
                    color: isCurrent ? AppColors.primaryYellow : statusColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              rankName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor.withOpacity(0.14),
                              borderRadius: BorderRadius.circular(99),
                              border: Border.all(
                                color: statusColor.withOpacity(0.25),
                              ),
                            ),
                            child: Text(
                              statusLabel.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: statusColor,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rank $level',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.mutedText,
                        ),
                      ),
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          description,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textPrimary,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _rankDetailChip(
                  'Sales',
                  _formatCurrency(rank['requiredSales']),
                ),
                _rankDetailChip(
                  'Reward',
                  _formatCurrency(rank['monthlyReward']),
                ),
                _rankDetailChip(
                  'Directs',
                  '${rank['minDirectRequirement'] ?? 0}',
                ),
                _rankDetailChip(
                  'Min Stake/Direct',
                  _formatCurrency(rank['minStakePerDirect']),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _rankDetailChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryYellow.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 9,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.primaryYellow,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _legsOverview(RankViewModel viewModel) {
    final legs = viewModel.legs;

    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Legs Overview',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: viewModel.isRecalculating
                      ? null
                      : () async {
                          final success = await context
                              .read<RankViewModel>()
                              .recalculateRank();
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                success
                                    ? context
                                              .read<RankViewModel>()
                                              .recalculateMessage ??
                                          'Rank recalculated'
                                    : context
                                              .read<RankViewModel>()
                                              .errorMessage ??
                                          'Failed to recalculate rank',
                              ),
                            ),
                          );
                        },
                  icon: viewModel.isRecalculating
                      ? const SizedBox(
                          width: 12,
                          height: 12,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.sync, size: 16),
                  label: const Text('Reshuffle'),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: AppColors.primary.withOpacity(0.45),
                    ),
                    foregroundColor: AppColors.primary,
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
          ),
          _requirementTile(
            icon: Icons.group,
            title: 'Total Members',
            subtitle: 'Members distributed in all legs',
            value: '${viewModel.totalLegMembers}',
            target: 'Active legs: ${legs.length}',
          ),
          _requirementTile(
            icon: Icons.account_balance,
            title: 'Total Staked (All Legs)',
            subtitle: 'Combined staked amount from legs',
            value: '\$${viewModel.totalLegStake}',
            target: 'Root network stake',
            highlight: true,
          ),

          // Tap any leg to view all users in that leg.
          for (final leg in legs) _legExpandableTile(leg),
        ],
      ),
    );
  }

  Widget _legExpandableTile(Map<String, dynamic> leg) {
    final legNo = _parseInt(leg['leg']);
    final isExpanded = _expandedLeg == legNo;
    final membersRaw = leg['members'];
    final members = membersRaw is List
        ? membersRaw.whereType<Map<String, dynamic>>().toList()
        : <Map<String, dynamic>>[];
    final completion = leg['completion'];
    final requiredAmount = completion is Map<String, dynamic>
        ? completion['requiredAmount']
        : null;
    final isCompleted = completion is Map<String, dynamic>
        ? completion['isCompleted'] == true
        : false;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isExpanded
                ? AppColors.primaryYellow.withOpacity(0.4)
                : AppColors.textSecondary.withOpacity(0.12),
            width: 1,
          ),
          boxShadow: isExpanded
              ? [
                  BoxShadow(
                    color: AppColors.primaryYellow.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                setState(() {
                  _expandedLeg = isExpanded ? null : legNo;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.primaryYellow.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.hub,
                        color: AppColors.primaryYellow,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Leg ${leg['leg'] ?? '-'}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            '${leg['memberCount'] ?? 0} members',
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '\$${leg['completion']?['currentAmount'] ?? 0}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryYellow,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          isExpanded ? 'Tap to hide' : 'Tap to view users',
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (requiredAmount != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            'Required: \$${requiredAmount}',
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppColors.primaryYellow,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                        const SizedBox(height: 2),
                        Text(
                          isCompleted ? 'Completed' : 'Incomplete',
                          style: TextStyle(
                            fontSize: 10,
                            color: isCompleted
                                ? Colors.greenAccent
                                : Colors.amber,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: AppColors.primaryYellow,
                    ),
                  ],
                ),
              ),
            ),
            if (isExpanded) ...[
              Divider(
                height: 1,
                thickness: 1,
                color: AppColors.primaryYellow.withOpacity(0.1),
              ),
              if (members.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(14),
                  child: Text(
                    'No users found in this leg.',
                    style: TextStyle(color: AppColors.mutedText, fontSize: 12),
                  ),
                )
              else
                ...members.map(_legMemberTile),
            ],
          ],
        ),
      ),
    );
  }

  Widget _legMemberTile(Map<String, dynamic> member) {
    final name = (member['name'] ?? 'Unknown User').toString();
    final email = (member['email'] ?? '').toString();
    final staked = member['totalStaked'] ?? 0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.primaryYellow.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.person,
              size: 18,
              color: AppColors.primaryYellow,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
                if (email.isNotEmpty)
                  Text(
                    email,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
          Text(
            '\$$staked',
            style: const TextStyle(
              color: AppColors.primaryYellow,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _primaryButton(String text) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryYellow,
          foregroundColor: AppColors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(99),
          ),
          elevation: 8,
          shadowColor: AppColors.primaryYellow.withOpacity(0.4),
        ),
        onPressed: () {},
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 14,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 24,
            decoration: BoxDecoration(
              color: AppColors.primaryYellow,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _requirementTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required String target,
    bool highlight = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: highlight
                ? AppColors.primaryYellow.withOpacity(0.3)
                : AppColors.textSecondary.withOpacity(0.1),
            width: 1,
          ),
          boxShadow: highlight
              ? [
                  BoxShadow(
                    color: AppColors.primaryYellow.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primaryYellow.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.primaryYellow),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      fontSize: 13,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: highlight
                        ? AppColors.primaryYellow
                        : AppColors.textPrimary,
                    fontSize: 14,
                  ),
                ),
                Text(
                  target,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

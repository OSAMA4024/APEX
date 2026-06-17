// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:apex_investment_project/services/transaction_service.dart';

// class ProfitShareHistoryScreen extends StatefulWidget {
//   const ProfitShareHistoryScreen({super.key});

//   @override
//   State<ProfitShareHistoryScreen> createState() =>
//       _ProfitShareHistoryScreenState();
// }

// class _ProfitShareHistoryScreenState extends State<ProfitShareHistoryScreen> {
//   static const int _pageSize = 10;

//   bool isLoading = true;
//   bool isLoadingMore = false;
//   bool hasMore = true;
//   String? errorMessage;

//   late DateTime _selectedDate;
//   final ScrollController _scrollController = ScrollController();
//   final List<Map<String, dynamic>> _allHistoryItems = [];

//   Map<String, dynamic>? _summary;
//   int _currentPage = 0;
//   int _totalPages = 1;

//   @override
//   void initState() {
//     super.initState();
//     _selectedDate = DateTime.now();
//     _scrollController.addListener(_onScroll);
//     _fetchHistory(reset: true);
//   }

//   @override
//   void dispose() {
//     _scrollController.removeListener(_onScroll);
//     _scrollController.dispose();
//     super.dispose();
//   }

//   void _onScroll() {
//     if (!_scrollController.hasClients) return;
//     if (_scrollController.position.extentAfter < 360) {
//       _loadMore();
//     }
//   }

//   double _toDouble(dynamic value) {
//     if (value is num) return value.toDouble();
//     return double.tryParse(value?.toString() ?? '0') ?? 0;
//   }

//   int _toInt(dynamic value, {int fallback = 0}) {
//     if (value is num) return value.toInt();
//     return int.tryParse(value?.toString() ?? '') ?? fallback;
//   }

//   String _formatDate(dynamic value) {
//     final raw = (value ?? '').toString();
//     if (raw.isEmpty) return '-';

//     try {
//       final dt = DateTime.parse(raw).toLocal();
//       final month = dt.month.toString().padLeft(2, '0');
//       final day = dt.day.toString().padLeft(2, '0');
//       final hour = dt.hour.toString().padLeft(2, '0');
//       final minute = dt.minute.toString().padLeft(2, '0');
//       return '${dt.year}-$month-$day $hour:$minute';
//     } catch (_) {
//       return raw;
//     }
//   }

//   String _formatSelectedDate(DateTime date) {
//     final month = date.month.toString().padLeft(2, '0');
//     final day = date.day.toString().padLeft(2, '0');
//     return '${date.year}-$month-$day';
//   }

//   bool _isSameDate(dynamic value, DateTime target) {
//     final raw = (value ?? '').toString();
//     if (raw.isEmpty) return false;

//     try {
//       final dt = DateTime.parse(raw).toLocal();
//       return dt.year == target.year &&
//           dt.month == target.month &&
//           dt.day == target.day;
//     } catch (_) {
//       return false;
//     }
//   }

//   bool _matchesSelectedDate(Map<String, dynamic> item) {
//     return _isSameDate(item['claimedAt'], _selectedDate) ||
//         _isSameDate(item['claimDate'], _selectedDate);
//   }

//   bool _hasItemsForSelectedDate() {
//     return _allHistoryItems.any(_matchesSelectedDate);
//   }

//   Future<void> _ensureSelectedDateLoaded() async {
//     // Keep loading pages until we find the selected date or data ends.
//     while (mounted && hasMore && !_hasItemsForSelectedDate()) {
//       await _fetchHistory();
//     }
//   }

//   Future<void> _pickDate() async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: _selectedDate,
//       firstDate: DateTime(2020),
//       lastDate: DateTime.now(),
//     );

//     if (picked == null || !mounted) return;

//     setState(() {
//       _selectedDate = picked;
//     });

//     if (!_hasItemsForSelectedDate() && hasMore) {
//       await _ensureSelectedDateLoaded();
//     }
//   }

//   Future<void> _loadMore() async {
//     if (isLoading || isLoadingMore || !hasMore) return;
//     await _fetchHistory();
//   }

//   Future<void> _fetchHistory({bool reset = false}) async {
//     try {
//       final token = await ApiClient.getToken();

//       if (token == null || token.isEmpty) {
//         if (!mounted) return;
//         setState(() {
//           isLoading = false;
//           isLoadingMore = false;
//           errorMessage = 'Authentication required';
//         });
//         return;
//       }

//       final nextPage = reset ? 1 : _currentPage + 1;

//       if (reset) {
//         setState(() {
//           isLoading = true;
//           isLoadingMore = false;
//           errorMessage = null;
//           hasMore = true;
//           _currentPage = 0;
//           _totalPages = 1;
//           _allHistoryItems.clear();
//           _summary = null;
//         });
//       } else {
//         setState(() {
//           isLoadingMore = true;
//         });
//       }

//       final result = await TransactionService.fetchProfitShareHistory(
//         token: token,
//         page: nextPage,
//         limit: _pageSize,
//       );

//       if (!mounted) return;

//       if (result['success'] == true) {
//         final data = result['data'];
//         final historyMap = data is Map<String, dynamic>
//             ? data
//             : <String, dynamic>{};

//         final newItems = _extractHistoryItems(historyMap['profitShares']);
//         final summary = historyMap['summary'] is Map<String, dynamic>
//             ? historyMap['summary'] as Map<String, dynamic>
//             : null;
//         final pagination = historyMap['pagination'] is Map<String, dynamic>
//             ? historyMap['pagination'] as Map<String, dynamic>
//             : <String, dynamic>{};

//         final currentPage = _toInt(
//           pagination['currentPage'],
//           fallback: nextPage,
//         );
//         final totalPages = _toInt(
//           pagination['totalPages'],
//           fallback: currentPage,
//         );
//         final reachedLastPage = currentPage >= totalPages || newItems.isEmpty;

//         setState(() {
//           _allHistoryItems.addAll(newItems);
//           if (summary != null) {
//             _summary = summary;
//           }
//           _currentPage = currentPage;
//           _totalPages = totalPages;
//           hasMore = !reachedLastPage;
//           errorMessage = null;
//           isLoading = false;
//           isLoadingMore = false;
//         });
//       } else {
//         setState(() {
//           errorMessage = (result['message'] ?? 'Failed to load history')
//               .toString();
//           isLoading = false;
//           isLoadingMore = false;
//         });
//       }
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         errorMessage = 'Error: ${e.toString()}';
//         isLoading = false;
//         isLoadingMore = false;
//       });
//     }
//   }

//   List<Map<String, dynamic>> _extractHistoryItems(dynamic raw) {
//     final items = <Map<String, dynamic>>[];
//     if (raw is! List) return items;

//     for (final entry in raw) {
//       if (entry is! Map<String, dynamic>) continue;

//       final fromUser = entry['fromUserId'] is Map<String, dynamic>
//           ? entry['fromUserId'] as Map<String, dynamic>
//           : <String, dynamic>{};
//       final txRaw = entry['transactions'];
//       final List txs = txRaw is List ? txRaw : const [];

//       if (txs.isEmpty) {
//         items.add({
//           'userName': (fromUser['fullName'] ?? 'Unknown User').toString(),
//           'userEmail': (fromUser['email'] ?? '').toString(),
//           'roiAmount': 0,
//           'sharePercentage': 0,
//           'shareAmount': 0,
//           'level': 0,
//           'isClaimed': false,
//           'claimedAt': '',
//           'claimDate': '',
//           'activeDirectReferralsAtTime': 0,
//         });
//         continue;
//       }

//       for (final tx in txs) {
//         if (tx is! Map<String, dynamic>) continue;

//         items.add({
//           'userName': (fromUser['fullName'] ?? 'Unknown User').toString(),
//           'userEmail': (fromUser['email'] ?? '').toString(),
//           'roiAmount': tx['roiAmount'],
//           'sharePercentage': tx['sharePercentage'],
//           'shareAmount': tx['shareAmount'],
//           'level': tx['level'],
//           'isClaimed': tx['isClaimed'],
//           'claimedAt': tx['claimedAt'],
//           'claimDate': tx['claimDate'],
//           'activeDirectReferralsAtTime': tx['activeDirectReferralsAtTime'],
//         });
//       }
//     }

//     return items;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final summary = _summary ?? <String, dynamic>{};
//     final levelBreakdownRaw = summary['levelBreakdown'];
//     final List levelBreakdown = levelBreakdownRaw is List
//         ? levelBreakdownRaw
//         : const [];

//     final filteredHistoryItems = _allHistoryItems
//         .where(_matchesSelectedDate)
//         .toList(growable: false);

//     final staticSections = _buildStaticSections(
//       summary: summary,
//       levelBreakdown: levelBreakdown,
//       totalHistoryCount: filteredHistoryItems.length,
//     );

//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       appBar: AppBar(
//         backgroundColor: const Color.fromARGB(255, 40, 98, 186),
//         elevation: 0,
//         centerTitle: true,
//         title: const Text(
//           'Profit Share History',
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         actions: [
//           IconButton(
//             onPressed: _pickDate,
//             icon: const Icon(Icons.calendar_month, color: Colors.white),
//             tooltip: 'Select date',
//           ),
//         ],
//       ),
//       body: isLoading && _allHistoryItems.isEmpty
//           ? const Center(
//               child: CircularProgressIndicator(
//                 valueColor: AlwaysStoppedAnimation<Color>(AppColors.highlight),
//               ),
//             )
//           : errorMessage != null && _allHistoryItems.isEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.error_outline,
//                     size: 64,
//                     color: Colors.red.withOpacity(0.7),
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     errorMessage ?? 'An error occurred',
//                     style: const TextStyle(
//                       fontSize: 18,
//                       color: AppColors.textPrimary,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 24),
//                   ElevatedButton(
//                     onPressed: () => _fetchHistory(reset: true),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color.fromARGB(255, 40, 98, 186),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 32,
//                         vertical: 12,
//                       ),
//                     ),
//                     child: const Text(
//                       'Retry',
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//             )
//           : RefreshIndicator(
//               onRefresh: () => _fetchHistory(reset: true),
//               child: ListView.builder(
//                 controller: _scrollController,
//                 physics: const AlwaysScrollableScrollPhysics(),
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
//                 itemCount:
//                     staticSections.length +
//                     filteredHistoryItems.length +
//                     (isLoadingMore ? 1 : 0),
//                 itemBuilder: (context, index) {
//                   if (index < staticSections.length) {
//                     if (index == staticSections.length - 1) {
//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           staticSections[index],
//                           const SizedBox(height: 6),
//                           Text(
//                             'Showing date: ${_formatSelectedDate(_selectedDate)}',
//                             style: const TextStyle(
//                               color: AppColors.textSecondary,
//                               fontSize: 12,
//                             ),
//                           ),
//                         ],
//                       );
//                     }
//                     return staticSections[index];
//                   }

//                   final historyIndex = index - staticSections.length;
//                   if (historyIndex < filteredHistoryItems.length) {
//                     return _historyCard(filteredHistoryItems[historyIndex]);
//                   }

//                   return _bottomLoader();
//                 },
//               ),
//             ),
//     );
//   }

//   List<Widget> _buildStaticSections({
//     required Map<String, dynamic> summary,
//     required List levelBreakdown,
//     required int totalHistoryCount,
//   }) {
//     final sections = <Widget>[
//       _summaryCard(summary),
//       const SizedBox(height: 16),
//     ];

//     if (levelBreakdown.isNotEmpty) {
//       sections.addAll([
//         const Text(
//           'Level Breakdown',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//         const SizedBox(height: 8),
//         ...levelBreakdown.map((item) {
//           final row = item is Map<String, dynamic> ? item : <String, dynamic>{};
//           return _levelRow(row);
//         }),
//         const SizedBox(height: 16),
//       ]);
//     }

//     sections.addAll([
//       Text(
//         'History ($totalHistoryCount)',
//         style: const TextStyle(
//           color: AppColors.textPrimary,
//           fontWeight: FontWeight.bold,
//           fontSize: 16,
//         ),
//       ),
//       const SizedBox(height: 8),
//       if (totalHistoryCount == 0 && !isLoadingMore)
//         const Padding(
//           padding: EdgeInsets.symmetric(vertical: 24),
//           child: Center(
//             child: Text(
//               'No history found',
//               style: TextStyle(color: AppColors.textSecondary),
//             ),
//           ),
//         ),
//       Text(
//         'Page ${_currentPage == 0 ? 1 : _currentPage} of $_totalPages',
//         style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
//       ),
//       const SizedBox(height: 12),
//     ]);

//     return sections;
//   }

//   Widget _summaryCard(Map<String, dynamic> summary) {
//     final claimed = summary['claimed'] is Map<String, dynamic>
//         ? summary['claimed'] as Map<String, dynamic>
//         : <String, dynamic>{};
//     final unclaimed = summary['unclaimed'] is Map<String, dynamic>
//         ? summary['unclaimed'] as Map<String, dynamic>
//         : <String, dynamic>{};

//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFF2862BA),
//             Color(0xFF2862BA),
//             Color(0xFF89C8FB),
//             Color(0xFF2862BA),
//             Color(0xFF2862BA),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Summary',
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//               fontSize: 16,
//             ),
//           ),
//           const SizedBox(height: 10),
//           _kv(
//             'Total Earned',
//             '\$${_toDouble(summary['totalProfitShareEarned']).toStringAsFixed(2)}',
//           ),
//           _kv('Total Transactions', '${_toInt(summary['totalTransactions'])}'),
//           _kv(
//             'Claimed',
//             '\$${_toDouble(claimed['amount']).toStringAsFixed(2)} (${_toInt(claimed['count'])})',
//           ),
//           _kv(
//             'Unclaimed',
//             '\$${_toDouble(unclaimed['amount']).toStringAsFixed(2)} (${_toInt(unclaimed['count'])})',
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _levelRow(Map<String, dynamic> row) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.05),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.white10),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               'Level ${_toInt(row['_id'])}',
//               style: const TextStyle(
//                 color: AppColors.textPrimary,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           Text(
//             '\$${_toDouble(row['totalAmount']).toStringAsFixed(2)}',
//             style: const TextStyle(
//               color: Colors.greenAccent,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(width: 10),
//           Text(
//             '(${_toInt(row['count'])})',
//             style: const TextStyle(color: AppColors.textSecondary),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _historyCard(Map<String, dynamic> row) {
//     final userName = (row['userName'] ?? 'Unknown User').toString();
//     final userEmail = (row['userEmail'] ?? '').toString();
//     final roiAmount = _toDouble(row['roiAmount']);
//     final sharePercentage = _toDouble(row['sharePercentage']);
//     final shareAmount = _toDouble(row['shareAmount']);
//     final level = _toInt(row['level']);
//     final isClaimed = row['isClaimed'] == true;
//     final claimedAt = (row['claimedAt'] ?? row['claimDate'] ?? '').toString();
//     final activeDirectReferralsAtTime = _toInt(
//       row['activeDirectReferralsAtTime'],
//     );

//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.04),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: Colors.white10),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       userName,
//                       style: const TextStyle(
//                         color: AppColors.textPrimary,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       userEmail,
//                       style: const TextStyle(
//                         color: AppColors.textSecondary,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 10,
//                   vertical: 6,
//                 ),
//                 decoration: BoxDecoration(
//                   color: isClaimed
//                       ? Colors.greenAccent.withOpacity(0.18)
//                       : Colors.amber.withOpacity(0.18),
//                   borderRadius: BorderRadius.circular(999),
//                 ),
//                 child: Text(
//                   isClaimed ? 'Claimed' : 'Pending',
//                   style: TextStyle(
//                     color: isClaimed ? Colors.greenAccent : Colors.amber,
//                     fontSize: 11,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           _kv('ROI', '\$${roiAmount.toStringAsFixed(2)}'),
//           _kv('Share Amount', '\$${shareAmount.toStringAsFixed(2)}'),
//           _kv('Share %', '${sharePercentage.toStringAsFixed(0)}%'),
//           _kv('Level', 'L$level'),
//           _kv('Active Referrals', '$activeDirectReferralsAtTime'),
//           _kv('Claimed At', _formatDate(claimedAt)),
//         ],
//       ),
//     );
//   }

//   Widget _bottomLoader() {
//     return const Padding(
//       padding: EdgeInsets.symmetric(vertical: 18),
//       child: Center(
//         child: SizedBox(
//           width: 22,
//           height: 22,
//           child: CircularProgressIndicator(
//             strokeWidth: 2.2,
//             valueColor: AlwaysStoppedAnimation<Color>(AppColors.highlight),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _kv(String key, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 6),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             key,
//             style: const TextStyle(
//               color: AppColors.textSecondary,
//               fontSize: 12,
//             ),
//           ),
//           Text(
//             value,
//             style: const TextStyle(
//               color: AppColors.textPrimary,
//               fontWeight: FontWeight.w600,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/transaction_service.dart';

class ProfitShareHistoryScreen extends StatefulWidget {
  const ProfitShareHistoryScreen({super.key});

  @override
  State<ProfitShareHistoryScreen> createState() =>
      _ProfitShareHistoryScreenState();
}

class _ProfitShareHistoryScreenState extends State<ProfitShareHistoryScreen> {
  static const int _pageSize = 10;

  bool isLoading = true;
  bool isLoadingMore = false;
  bool hasMore = true;
  String? errorMessage;

  late DateTime _selectedDate;
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, dynamic>> _allHistoryItems = [];

  Map<String, dynamic>? _summary;
  int _currentPage = 0;
  int _totalPages = 1;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _scrollController.addListener(_onScroll);
    _fetchHistory(reset: true);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.extentAfter < 360) _loadMore();
  }

  double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '0') ?? 0;
  }

  int _toInt(dynamic value, {int fallback = 0}) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }

  String _formatDate(dynamic value) {
    final raw = (value ?? '').toString();
    if (raw.isEmpty) return '-';
    try {
      final dt = DateTime.parse(raw).toLocal();
      final month = dt.month.toString().padLeft(2, '0');
      final day = dt.day.toString().padLeft(2, '0');
      final hour = dt.hour.toString().padLeft(2, '0');
      final minute = dt.minute.toString().padLeft(2, '0');
      return '${dt.year}-$month-$day $hour:$minute';
    } catch (_) {
      return raw;
    }
  }

  String _formatSelectedDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  bool _isSameDate(dynamic value, DateTime target) {
    final raw = (value ?? '').toString();
    if (raw.isEmpty) return false;
    try {
      final dt = DateTime.parse(raw).toLocal();
      return dt.year == target.year &&
          dt.month == target.month &&
          dt.day == target.day;
    } catch (_) {
      return false;
    }
  }

  bool _matchesSelectedDate(Map<String, dynamic> item) =>
      _isSameDate(item['claimedAt'], _selectedDate) ||
      _isSameDate(item['claimDate'], _selectedDate);

  bool _hasItemsForSelectedDate() => _allHistoryItems.any(_matchesSelectedDate);

  Future<void> _ensureSelectedDateLoaded() async {
    while (mounted && hasMore && !_hasItemsForSelectedDate()) {
      await _fetchHistory();
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primaryYellow,
            onPrimary: AppColors.black,
            surface: AppColors.surface2,
            onSurface: AppColors.textPrimary,
          ),
        ),
        child: child!,
      ),
    );
    if (picked == null || !mounted) return;
    setState(() => _selectedDate = picked);
    if (!_hasItemsForSelectedDate() && hasMore) {
      await _ensureSelectedDateLoaded();
    }
  }

  Future<void> _loadMore() async {
    if (isLoading || isLoadingMore || !hasMore) return;
    await _fetchHistory();
  }

  Future<void> _fetchHistory({bool reset = false}) async {
    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() {
          isLoading = false;
          isLoadingMore = false;
          errorMessage = 'Authentication required';
        });
        return;
      }

      final nextPage = reset ? 1 : _currentPage + 1;

      if (reset) {
        setState(() {
          isLoading = true;
          isLoadingMore = false;
          errorMessage = null;
          hasMore = true;
          _currentPage = 0;
          _totalPages = 1;
          _allHistoryItems.clear();
          _summary = null;
        });
      } else {
        setState(() => isLoadingMore = true);
      }

      final result = await TransactionService.fetchProfitShareHistory(
        token: token,
        page: nextPage,
        limit: _pageSize,
      );

      if (!mounted) return;

      if (result['success'] == true) {
        final data = result['data'];
        final historyMap = data is Map<String, dynamic>
            ? data
            : <String, dynamic>{};

        final newItems = _extractHistoryItems(historyMap['profitShares']);
        final summary = historyMap['summary'] is Map<String, dynamic>
            ? historyMap['summary'] as Map<String, dynamic>
            : null;
        final pagination = historyMap['pagination'] is Map<String, dynamic>
            ? historyMap['pagination'] as Map<String, dynamic>
            : <String, dynamic>{};

        final currentPage = _toInt(
          pagination['currentPage'],
          fallback: nextPage,
        );
        final totalPages = _toInt(
          pagination['totalPages'],
          fallback: currentPage,
        );
        final reachedLastPage = currentPage >= totalPages || newItems.isEmpty;

        setState(() {
          _allHistoryItems.addAll(newItems);
          if (summary != null) _summary = summary;
          _currentPage = currentPage;
          _totalPages = totalPages;
          hasMore = !reachedLastPage;
          errorMessage = null;
          isLoading = false;
          isLoadingMore = false;
        });
      } else {
        setState(() {
          errorMessage = (result['message'] ?? 'Failed to load history')
              .toString();
          isLoading = false;
          isLoadingMore = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = 'Error: ${e.toString()}';
        isLoading = false;
        isLoadingMore = false;
      });
    }
  }

  List<Map<String, dynamic>> _extractHistoryItems(dynamic raw) {
    final items = <Map<String, dynamic>>[];
    if (raw is! List) return items;
    for (final entry in raw) {
      if (entry is! Map<String, dynamic>) continue;
      final fromUser = entry['fromUserId'] is Map<String, dynamic>
          ? entry['fromUserId'] as Map<String, dynamic>
          : <String, dynamic>{};
      final txRaw = entry['transactions'];
      final List txs = txRaw is List ? txRaw : const [];
      if (txs.isEmpty) {
        items.add({
          'userName': (fromUser['fullName'] ?? 'Unknown User').toString(),
          'userEmail': (fromUser['email'] ?? '').toString(),
          'roiAmount': 0,
          'sharePercentage': 0,
          'shareAmount': 0,
          'level': 0,
          'isClaimed': false,
          'claimedAt': '',
          'claimDate': '',
          'activeDirectReferralsAtTime': 0,
        });
        continue;
      }
      for (final tx in txs) {
        if (tx is! Map<String, dynamic>) continue;
        items.add({
          'userName': (fromUser['fullName'] ?? 'Unknown User').toString(),
          'userEmail': (fromUser['email'] ?? '').toString(),
          'roiAmount': tx['roiAmount'],
          'sharePercentage': tx['sharePercentage'],
          'shareAmount': tx['shareAmount'],
          'level': tx['level'],
          'isClaimed': tx['isClaimed'],
          'claimedAt': tx['claimedAt'],
          'claimDate': tx['claimDate'],
          'activeDirectReferralsAtTime': tx['activeDirectReferralsAtTime'],
        });
      }
    }
    return items;
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final summary = _summary ?? <String, dynamic>{};
    final levelBreakdownRaw = summary['levelBreakdown'];
    final List levelBreakdown = levelBreakdownRaw is List
        ? levelBreakdownRaw
        : const [];

    final filteredItems = _allHistoryItems
        .where(_matchesSelectedDate)
        .toList(growable: false);

    final staticSections = _buildStaticSections(
      summary: summary,
      levelBreakdown: levelBreakdown,
      totalHistoryCount: filteredItems.length,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profit Share History',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _pickDate,
            icon: const Icon(
              Icons.calendar_month,
              color: AppColors.primaryYellow,
            ),
            tooltip: 'Select date',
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
      body: isLoading && _allHistoryItems.isEmpty
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.primaryYellow,
                ),
              ),
            )
          : errorMessage != null && _allHistoryItems.isEmpty
          ? _buildErrorState()
          : RefreshIndicator(
              color: AppColors.primaryYellow,
              backgroundColor: AppColors.surface2,
              onRefresh: () => _fetchHistory(reset: true),
              child: ListView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                itemCount:
                    staticSections.length +
                    filteredItems.length +
                    (isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index < staticSections.length) {
                    if (index == staticSections.length - 1) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          staticSections[index],
                          const SizedBox(height: 6),
                          // Date pill
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryYellow.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.primaryYellow.withOpacity(0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.calendar_today_outlined,
                                  size: 12,
                                  color: AppColors.primaryYellow,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  _formatSelectedDate(_selectedDate),
                                  style: const TextStyle(
                                    color: AppColors.primaryYellow,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                    return staticSections[index];
                  }

                  final historyIndex = index - staticSections.length;
                  if (historyIndex < filteredItems.length) {
                    return _historyCard(filteredItems[historyIndex]);
                  }
                  return _bottomLoader();
                },
              ),
            ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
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
            onTap: () => _fetchHistory(reset: true),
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

  List<Widget> _buildStaticSections({
    required Map<String, dynamic> summary,
    required List levelBreakdown,
    required int totalHistoryCount,
  }) {
    final sections = <Widget>[
      _summaryCard(summary),
      const SizedBox(height: 16),
    ];

    if (levelBreakdown.isNotEmpty) {
      sections.addAll([
        _sectionLabel('Level Breakdown'),
        const SizedBox(height: 8),
        ...levelBreakdown.map((item) {
          final row = item is Map<String, dynamic> ? item : <String, dynamic>{};
          return _levelRow(row);
        }),
        const SizedBox(height: 16),
      ]);
    }

    sections.addAll([
      _sectionLabel('History ($totalHistoryCount)'),
      const SizedBox(height: 4),
      Text(
        'Page ${_currentPage == 0 ? 1 : _currentPage} of $_totalPages',
        style: TextStyle(
          color: AppColors.textSecondary.withOpacity(0.6),
          fontSize: 11,
        ),
      ),
      const SizedBox(height: 12),
      if (totalHistoryCount == 0 && !isLoadingMore)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Center(
            child: Column(
              children: [
                Icon(
                  Icons.pie_chart_outline,
                  size: 48,
                  color: AppColors.textSecondary.withOpacity(0.3),
                ),
                const SizedBox(height: 12),
                const Text(
                  'No history for this date',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
    ]);

    return sections;
  }

  // ── Summary card — yellow gradient ────────────────────────────────────────
  Widget _summaryCard(Map<String, dynamic> summary) {
    final claimed = summary['claimed'] is Map<String, dynamic>
        ? summary['claimed'] as Map<String, dynamic>
        : <String, dynamic>{};
    final unclaimed = summary['unclaimed'] is Map<String, dynamic>
        ? summary['unclaimed'] as Map<String, dynamic>
        : <String, dynamic>{};

    return Container(
      width: double.infinity,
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
          // Header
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
                'PROFIT SHARE SUMMARY',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: AppColors.black.withOpacity(0.6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Big number
          Text(
            '\$${_toDouble(summary['totalProfitShareEarned']).toStringAsFixed(2)}',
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

          // Chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _summaryChip(
                'Transactions',
                '${_toInt(summary['totalTransactions'])}',
              ),
              _summaryChip(
                'Claimed',
                '\$${_toDouble(claimed['amount']).toStringAsFixed(2)}  •  ${_toInt(claimed['count'])}',
              ),
              _summaryChip(
                'Unclaimed',
                '\$${_toDouble(unclaimed['amount']).toStringAsFixed(2)}  •  ${_toInt(unclaimed['count'])}',
              ),
            ],
          ),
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

  // ── Level breakdown row ───────────────────────────────────────────────────
  Widget _levelRow(Map<String, dynamic> row) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.primaryYellow.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Level badge
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primaryYellow.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.primaryYellow.withOpacity(0.3),
              ),
            ),
            child: Center(
              child: Text(
                'L${_toInt(row['_id'])}',
                style: const TextStyle(
                  color: AppColors.primaryYellow,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Level ${_toInt(row['_id'])}',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
          Text(
            '\$${_toDouble(row['totalAmount']).toStringAsFixed(2)}',
            style: const TextStyle(
              color: AppColors.success,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '(${_toInt(row['count'])})',
            style: TextStyle(
              color: AppColors.textSecondary.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // ── History card ──────────────────────────────────────────────────────────
  Widget _historyCard(Map<String, dynamic> row) {
    final userName = (row['userName'] ?? 'Unknown User').toString();
    final userEmail = (row['userEmail'] ?? '').toString();
    final roiAmount = _toDouble(row['roiAmount']);
    final sharePercentage = _toDouble(row['sharePercentage']);
    final shareAmount = _toDouble(row['shareAmount']);
    final level = _toInt(row['level']);
    final isClaimed = row['isClaimed'] == true;
    final claimedAt = (row['claimedAt'] ?? row['claimDate'] ?? '').toString();
    final activeReferrals = _toInt(row['activeDirectReferralsAtTime']);

    final statusColor = isClaimed ? AppColors.success : const Color(0xFFFFB74D);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: statusColor.withOpacity(0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar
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
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFCE93D8),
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
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      userEmail,
                      style: TextStyle(
                        color: AppColors.textSecondary.withOpacity(0.7),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              // Status badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isClaimed
                          ? Icons.check_circle_outline
                          : Icons.hourglass_empty,
                      size: 12,
                      color: statusColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isClaimed ? 'Claimed' : 'Pending',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: AppColors.textSecondary.withOpacity(0.1)),
          const SizedBox(height: 10),
          _kvRow('ROI', '\$${roiAmount.toStringAsFixed(2)}'),
          _kvRow('Share Amount', '\$${shareAmount.toStringAsFixed(2)}'),
          _kvRow('Share %', '${sharePercentage.toStringAsFixed(0)}%'),
          _kvRow('Level', 'L$level'),
          _kvRow('Active Referrals', '$activeReferrals'),
          _kvRow('Claimed At', _formatDate(claimedAt)),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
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
          text,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 16,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _bottomLoader() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 18),
      child: Center(
        child: SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2.2,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
          ),
        ),
      ),
    );
  }

  Widget _kvRow(String key, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          SizedBox(
            width: 120,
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
              style: const TextStyle(
                color: AppColors.textPrimary,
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

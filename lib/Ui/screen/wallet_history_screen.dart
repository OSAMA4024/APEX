// import 'dart:convert';

// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:intl/intl.dart';

// enum WalletHistoryType { main, p2p }

// class WalletHistoryScreen extends StatefulWidget {
//   final WalletHistoryType initialType;
//   final bool enableTypeSwitch;

//   const WalletHistoryScreen({
//     super.key,
//     this.initialType = WalletHistoryType.main,
//     this.enableTypeSwitch = true,
//   });

//   @override
//   State<WalletHistoryScreen> createState() => _WalletHistoryScreenState();
// }

// class _WalletHistoryScreenState extends State<WalletHistoryScreen> {
//   static const String _endpoint =
//       'https://api.getapextoken.com/api/wallet-history/my';

//   bool _isLoading = true;
//   String? _errorMessage;
//   WalletHistoryType _selectedType = WalletHistoryType.main;
//   List<Map<String, dynamic>> _entries = [];

//   @override
//   void initState() {
//     super.initState();
//     _selectedType = widget.initialType;
//     _fetchWalletHistory();
//   }

//   Future<void> _fetchWalletHistory() async {
//     setState(() {
//       _isLoading = true;
//       _errorMessage = null;
//     });

//     try {
//       final token = await ApiClient.getToken();
//       if (token == null || token.isEmpty) {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = 'Authentication required';
//         });
//         return;
//       }

//       final headers = await ApiClient.authHeaders(token: token);
//       final response = await http
//           .get(Uri.parse(_endpoint), headers: headers)
//           .timeout(const Duration(seconds: 12));

//       final decoded = jsonDecode(response.body);
//       if (response.statusCode != 200 || decoded is! Map<String, dynamic>) {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = 'Failed to load wallet history';
//         });
//         return;
//       }

//       final data = decoded['data'];
//       final entriesRaw = data is Map<String, dynamic> ? data['entries'] : null;
//       final entries = entriesRaw is List
//           ? entriesRaw.whereType<Map<String, dynamic>>().toList()
//           : <Map<String, dynamic>>[];

//       setState(() {
//         _entries = entries;
//         _isLoading = false;
//       });
//     } catch (_) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'Failed to load wallet history';
//       });
//     }
//   }

//   List<Map<String, dynamic>> get _filteredEntries {
//     final walletType = _selectedType == WalletHistoryType.main
//         ? 'account_balance'
//         : 'p2p_wallet';
//     return _entries
//         .where((entry) => (entry['walletType'] ?? '').toString() == walletType)
//         .toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final title = _selectedType == WalletHistoryType.main
//         ? 'Main Wallet History'
//         : 'P2P Wallet History';

//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       appBar: AppBar(
//         title: Text(title),
//         backgroundColor: AppColors.backgroundDark,
//         foregroundColor: AppColors.textPrimary,
//       ),
//       body: Column(
//         children: [
//           if (widget.enableTypeSwitch)
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: _typeButton(
//                       label: 'Main Wallet',
//                       type: WalletHistoryType.main,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: _typeButton(
//                       label: 'P2P Wallet',
//                       type: WalletHistoryType.p2p,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           Expanded(child: _buildBody()),
//         ],
//       ),
//     );
//   }

//   Widget _typeButton({required String label, required WalletHistoryType type}) {
//     final selected = _selectedType == type;

//     return InkWell(
//       borderRadius: BorderRadius.circular(12),
//       onTap: () {
//         setState(() {
//           _selectedType = type;
//         });
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12),
//         decoration: BoxDecoration(
//           color: selected ? AppColors.primary.withOpacity(0.18) : null,
//           gradient: selected ? null : AppColors.surfaceGradient,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: selected
//                 ? AppColors.primary.withOpacity(0.6)
//                 : Colors.white.withOpacity(0.06),
//           ),
//         ),
//         child: Center(
//           child: Text(
//             label,
//             style: TextStyle(
//               color: selected ? AppColors.primary : AppColors.textPrimary,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildBody() {
//     if (_isLoading) {
//       return const Center(
//         child: CircularProgressIndicator(color: AppColors.primary),
//       );
//     }

//     if (_errorMessage != null) {
//       return Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               _errorMessage!,
//               style: const TextStyle(color: AppColors.textPrimary),
//             ),
//             const SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: _fetchWalletHistory,
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       );
//     }

//     final entries = _filteredEntries;
//     if (entries.isEmpty) {
//       return const Center(
//         child: Text(
//           'No history found',
//           style: TextStyle(color: AppColors.mutedText),
//         ),
//       );
//     }

//     return RefreshIndicator(
//       onRefresh: _fetchWalletHistory,
//       color: AppColors.primary,
//       child: ListView.separated(
//         padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
//         itemCount: entries.length,
//         separatorBuilder: (_, __) => const SizedBox(height: 10),
//         itemBuilder: (context, index) {
//           final entry = entries[index];
//           return _historyCard(entry);
//         },
//       ),
//     );
//   }

//   Widget _historyCard(Map<String, dynamic> entry) {
//     final isCredit =
//         (entry['entryType'] ?? '').toString().toLowerCase() == 'credit';
//     final amount = (entry['amount'] ?? 0).toString();
//     final description = (entry['description'] ?? '-').toString();
//     final sourceType = (entry['sourceType'] ?? '-').toString();
//     final happenedAt = _formatDate((entry['happenedAt'] ?? '').toString());
//     final balanceAfter = (entry['balanceAfter'] ?? '-').toString();

//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         gradient: AppColors.surfaceGradient,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: Colors.white.withOpacity(0.06)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(
//                 isCredit ? Icons.south_west : Icons.north_east,
//                 color: isCredit ? Colors.greenAccent : Colors.redAccent,
//                 size: 18,
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Text(
//                   description,
//                   style: const TextStyle(
//                     color: AppColors.textPrimary,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//               Text(
//                 '${isCredit ? '+' : '-'}\$$amount',
//                 style: TextStyle(
//                   color: isCredit ? Colors.greenAccent : Colors.redAccent,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'Source: $sourceType',
//             style: const TextStyle(fontSize: 11, color: AppColors.mutedText),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             'Balance After: \$$balanceAfter',
//             style: const TextStyle(fontSize: 11, color: AppColors.mutedText),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             happenedAt,
//             style: const TextStyle(fontSize: 11, color: AppColors.mutedText),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatDate(String value) {
//     if (value.isEmpty) return '-';
//     try {
//       final date = DateTime.parse(value).toLocal();
//       return DateFormat('dd MMM yyyy, hh:mm a').format(date);
//     } catch (_) {
//       return value;
//     }
//   }
// }
import 'dart:convert';

import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

enum WalletHistoryType { main, p2p }

class WalletHistoryScreen extends StatefulWidget {
  final WalletHistoryType initialType;
  final bool enableTypeSwitch;

  const WalletHistoryScreen({
    super.key,
    this.initialType = WalletHistoryType.main,
    this.enableTypeSwitch = true,
  });

  @override
  State<WalletHistoryScreen> createState() => _WalletHistoryScreenState();
}

class _WalletHistoryScreenState extends State<WalletHistoryScreen> {
  static const String _endpoint =
      'https://api.getapextoken.com/api/wallet-history/my';

  bool _isLoading = true;
  String? _errorMessage;
  WalletHistoryType _selectedType = WalletHistoryType.main;
  List<Map<String, dynamic>> _entries = [];

  @override
  void initState() {
    super.initState();
    _selectedType = widget.initialType;
    _fetchWalletHistory();
  }

  Future<void> _fetchWalletHistory() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Authentication required';
        });
        return;
      }

      final headers = await ApiClient.authHeaders(token: token);
      final response = await http
          .get(Uri.parse(_endpoint), headers: headers)
          .timeout(const Duration(seconds: 12));

      final decoded = jsonDecode(response.body);
      if (response.statusCode != 200 || decoded is! Map<String, dynamic>) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Failed to load wallet history';
        });
        return;
      }

      final data = decoded['data'];
      final entriesRaw = data is Map<String, dynamic> ? data['entries'] : null;
      final entries = entriesRaw is List
          ? entriesRaw.whereType<Map<String, dynamic>>().toList()
          : <Map<String, dynamic>>[];

      setState(() {
        _entries = entries;
        _isLoading = false;
      });
    } catch (_) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Failed to load wallet history';
      });
    }
  }

  List<Map<String, dynamic>> get _filteredEntries {
    final walletType = _selectedType == WalletHistoryType.main
        ? 'account_balance'
        : 'p2p_wallet';
    return _entries
        .where((entry) => (entry['walletType'] ?? '').toString() == walletType)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final title = _selectedType == WalletHistoryType.main
        ? 'Main Wallet History'
        : 'P2P Wallet History';

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,

      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        elevation: 0,
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),

      body: Column(
        children: [
          if (widget.enableTypeSwitch)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: _typeSwitch(),
            ),

          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  // ================= TYPE SWITCH (UPDATED UI ONLY) =================

  Widget _typeSwitch() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface2.withOpacity(0.7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryYellow.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _typeButton(
              label: 'Main Wallet',
              type: WalletHistoryType.main,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _typeButton(
              label: 'P2P Wallet',
              type: WalletHistoryType.p2p,
            ),
          ),
        ],
      ),
    );
  }

  Widget _typeButton({required String label, required WalletHistoryType type}) {
    final selected = _selectedType == type;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        setState(() {
          _selectedType = type;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
                  colors: [
                    AppColors.primaryYellow,
                    AppColors.lightYellow,
                    AppColors.primaryYellow,
                  ],
                )
              : null,
          color: selected ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: selected ? AppColors.black : AppColors.textSecondary,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  // ================= BODY =================

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryYellow),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _errorMessage!,
              style: const TextStyle(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _fetchWalletHistory,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final entries = _filteredEntries;

    if (entries.isEmpty) {
      return const Center(
        child: Text(
          'No history found',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchWalletHistory,
      color: AppColors.primaryYellow,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
        itemCount: entries.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          return _historyCard(entries[index]);
        },
      ),
    );
  }

  // ================= HISTORY CARD (UI ONLY UPDATED) =================

  Widget _historyCard(Map<String, dynamic> entry) {
    final isCredit =
        (entry['entryType'] ?? '').toString().toLowerCase() == 'credit';

    final amount = (entry['amount'] ?? 0).toString();
    final description = (entry['description'] ?? '-').toString();
    final sourceType = (entry['sourceType'] ?? '-').toString();
    final happenedAt = _formatDate((entry['happenedAt'] ?? '').toString());
    final balanceAfter = (entry['balanceAfter'] ?? '-').toString();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryYellow.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCredit
                    ? Icons.arrow_downward_rounded
                    : Icons.arrow_upward_rounded,
                color: isCredit ? AppColors.primaryYellow : Colors.redAccent,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '${isCredit ? '+' : '-'}\$$amount',
                style: TextStyle(
                  color: isCredit ? AppColors.primaryYellow : Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            'Source: $sourceType',
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            'Balance After: \$$balanceAfter',
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            happenedAt,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // ================= DATE FORMAT =================

  String _formatDate(String value) {
    if (value.isEmpty) return '-';
    try {
      final date = DateTime.parse(value).toLocal();
      return DateFormat('dd MMM yyyy, hh:mm a').format(date);
    } catch (_) {
      return value;
    }
  }
}

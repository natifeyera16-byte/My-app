import 'package:flutter/material.dart';
import 'package:telebirrbybr7/send_money_page.dart';

const Color _txGreen = Color(0xFF8CC63F);
const Color _txBlue = Color(0xFF0084D6);
const Color _txBg = Color(0xFFF3F5F7);

class TelebirrTxRecord {
  final String txNumber;
  final String txType;
  final String partyName;
  final String partyPhone;
  final double amount;
  final double serviceFee;
  final bool isCredit;
  final DateTime timestamp;

  const TelebirrTxRecord({
    required this.txNumber,
    required this.txType,
    required this.partyName,
    required this.partyPhone,
    required this.amount,
    required this.serviceFee,
    required this.isCredit,
    required this.timestamp,
  });
}

class TelebirrTxStore extends ChangeNotifier {
  TelebirrTxStore._();
  static final TelebirrTxStore instance = TelebirrTxStore._();

  final List<TelebirrTxRecord> _items = [
    TelebirrTxRecord(
      txNumber: 'DLA84K29P1',
      txType: 'Receive Money',
      partyName: 'Feyera',
      partyPhone: '251911986565',
      amount: 3500.00,
      serviceFee: 0.00,
      isCredit: true,
      timestamp: DateTime(2026, 12, 21, 14, 22, 18),
    ),
    TelebirrTxRecord(
      txNumber: 'DKB71M45C9',
      txType: 'Transfer Money',
      partyName: 'Metshet',
      partyPhone: '251957617162',
      amount: 252.00,
      serviceFee: 2.00,
      isCredit: false,
      timestamp: DateTime(2026, 12, 20, 18, 10, 44),
    ),
    TelebirrTxRecord(
      txNumber: 'DET59N12R4',
      txType: 'Airtime/Buy Package',
      partyName: 'Ethio telecom Package',
      partyPhone: '251968202653',
      amount: 100.00,
      serviceFee: 0.00,
      isCredit: false,
      timestamp: DateTime(2026, 12, 19, 11, 35, 09),
    ),
    TelebirrTxRecord(
      txNumber: 'DAB43W88V2',
      txType: 'Transfer Money',
      partyName: 'Chirstian',
      partyPhone: '251948817071',
      amount: 504.00,
      serviceFee: 4.00,
      isCredit: false,
      timestamp: DateTime(2026, 12, 18, 16, 48, 52),
    ),
    TelebirrTxRecord(
      txNumber: 'DLE30X67K8',
      txType: 'Pay for Merchant',
      partyName: 'Zemen GEBEYA',
      partyPhone: '408211',
      amount: 820.00,
      serviceFee: 0.00,
      isCredit: false,
      timestamp: DateTime(2026, 12, 17, 09, 14, 30),
    ),
  ];

  List<TelebirrTxRecord> get items => List.unmodifiable(_items);

  void addTransaction(TelebirrTxRecord record) {
    _items.insert(0, record);
    notifyListeners();
  }
}

class TransactionDetails extends StatelessWidget {
  const TransactionDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const TransactionDetailsScreen(),
              ),
            );
          },
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 3),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Transaction Details',
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    color: Color(0xFF0086D4),
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 2),
                Icon(
                  Icons.keyboard_arrow_right_rounded,
                  color: Color(0xFF0086D4),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class TransactionDetailsScreen extends StatefulWidget {
  const TransactionDetailsScreen({super.key});

  @override
  State<TransactionDetailsScreen> createState() =>
      _TransactionDetailsScreenState();
}

class _TransactionDetailsScreenState extends State<TransactionDetailsScreen> {
  // 0 = All, 1 = Expense, 2 = Income
  int _filter = 0;
  bool _showSearch = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _formatDateTime(DateTime dt) {
    return '${dt.year}/${dt.month.toString().padLeft(2, '0')}/${dt.day.toString().padLeft(2, '0')} '
        '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}:${dt.second.toString().padLeft(2, '0')}';
  }

  IconData _iconForType(String type, bool isCredit) {
    final lower = type.toLowerCase();
    if (isCredit) return Icons.south_west_rounded;
    if (lower.contains('airtime')) return Icons.card_giftcard_outlined;
    if (lower.contains('merchant')) return Icons.storefront_outlined;
    return Icons.north_east_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final store = TelebirrTxStore.instance;

    return Scaffold(
      backgroundColor: _txBg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1A1D21),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: _showSearch
            ? TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                style: const TextStyle(fontSize: 15),
                decoration: const InputDecoration(
                  hintText: 'Search name, type, or TX ID...',
                  border: InputBorder.none,
                ),
              )
            : const Text(
                'Transaction Details',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1D21),
                ),
              ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                if (_showSearch) {
                  _searchController.clear();
                }
                _showSearch = !_showSearch;
              });
            },
            icon: Icon(
              _showSearch ? Icons.close : Icons.search,
              color: const Color(0xFF1A1D21),
            ),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: store,
        builder: (context, _) {
          final allItems = store.items;
          double totalIn = 0;
          double totalOut = 0;
          for (final item in allItems) {
            if (item.isCredit) {
              totalIn += item.amount;
            } else {
              totalOut += item.amount;
            }
          }

          final query = _searchController.text.trim().toLowerCase();
          final filtered = allItems.where((tx) {
            if (_filter == 1 && tx.isCredit) return false;
            if (_filter == 2 && !tx.isCredit) return false;
            if (query.isNotEmpty) {
              final hay =
                  '${tx.partyName} ${tx.txType} ${tx.txNumber} ${tx.partyPhone}'
                      .toLowerCase();
              return hay.contains(query);
            }
            return true;
          }).toList();

          return Column(
            children: [
              // Filter bar + monthly summary
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(14, 6, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _filterChip('All', 0),
                        const SizedBox(width: 8),
                        _filterChip('Expense', 1),
                        const SizedBox(width: 8),
                        _filterChip('Income', 2),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6FAF0),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _txGreen.withOpacity(0.28),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Dec 2026',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1D21),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${filtered.length} transactions',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Out: ${formatEtbAmount(totalOut)} ETB',
                                style: const TextStyle(
                                  fontSize: 12.2,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF374151),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'In: ${formatEtbAmount(totalIn)} ETB',
                                style: const TextStyle(
                                  fontSize: 12.2,
                                  fontWeight: FontWeight.w600,
                                  color: _txGreen,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(
                        child: Text(
                          'No transactions found',
                          style: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 14.5,
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 18),
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final tx = filtered[index];
                          final sign = tx.isCredit ? '+' : '-';
                          return Material(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(11),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(11),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ReceiptPage(
                                      receiverName: tx.partyName,
                                      amount: formatEtbAmount(tx.amount),
                                      serviceFee:
                                          formatEtbAmount(tx.serviceFee),
                                      txNumber: tx.txNumber,
                                      timestamp: tx.timestamp,
                                      isCredit: tx.isCredit,
                                      txType: tx.txType,
                                    ),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 13,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: tx.isCredit
                                            ? _txGreen.withOpacity(0.15)
                                            : _txBlue.withOpacity(0.12),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        _iconForType(tx.txType, tx.isCredit),
                                        color: tx.isCredit ? _txGreen : _txBlue,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${tx.txType} - ${tx.partyName}',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 14.2,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF1A1D21),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            _formatDateTime(tx.timestamp),
                                            style: const TextStyle(
                                              fontSize: 12.0,
                                              color: Color(0xFF7A7E85),
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            'TX ID: ${tx.txNumber}',
                                            style: const TextStyle(
                                              fontSize: 11.2,
                                              color: Color(0xFF9CA3AF),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '$sign${formatEtbAmount(tx.amount)} ETB',
                                          style: TextStyle(
                                            fontSize: 14.2,
                                            fontWeight: FontWeight.w700,
                                            color: tx.isCredit
                                                ? _txGreen
                                                : const Color(0xFF1A1D21),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        const Text(
                                          'Successful',
                                          style: TextStyle(
                                            fontSize: 11.2,
                                            color: _txGreen,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _filterChip(String label, int index) {
    final active = _filter == index;
    return GestureDetector(
      onTap: () => setState(() => _filter = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: active ? _txGreen : const Color(0xFFF1F3F5),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: active ? Colors.white : const Color(0xFF4B5563),
          ),
        ),
      ),
    );
  }
}

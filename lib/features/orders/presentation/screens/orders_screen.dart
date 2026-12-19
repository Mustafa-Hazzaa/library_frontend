import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:page_turn_animation/page_turn_animation.dart';

import '../../domain/entities/order.dart';
import '../providers/orders_provider.dart';
import '../widgets/page.dart';
import '../widgets/orders_filter.dart';

const _bgTop = Color(0xFFE6EDE1);
const _bgBottom = Color(0xFFBFD0BC);
const _paper = Color(0xFFF4EFDF);
const _binder = Color(0xFF202923);
const _accent = Color(0xFF4F7A5A);

class OrdersScreen extends ConsumerStatefulWidget {
  const OrdersScreen({super.key});

  @override
  ConsumerState<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends ConsumerState<OrdersScreen> {
  late final PageTurnController _pageController;

  String? _orderStatus;
  String? _itemStatus;

  @override
  void initState() {
    super.initState();
    _pageController = PageTurnController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<Order> _filterOrders(List<Order> orders) {
    return orders.where((order) {
      final matchesOrderStatus =
          _orderStatus == null || order.status == _orderStatus;

      final matchesItemStatus =
          _itemStatus == null ||
          order.items.any((item) => item.status == _itemStatus);

      return matchesOrderStatus && matchesItemStatus;
    }).toList();
  }

  void _resetPage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _pageController.isAttached) {
        _pageController.jumpToPage(0);
      }
    });
  }

  Widget _buildBinder() {
    return Container(
      height: 38,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF2B362F), _binder],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          12,
          (_) => Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF0B0F0C),
              boxShadow: [
                BoxShadow(color: Color(0x33FFFFFF), offset: Offset(0, 1)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// A sheet of paper peeking out from underneath the notebook.
  Widget _stackedSheet({required double inset, required Color color}) {
    return Positioned(
      left: inset,
      right: inset,
      top: 24,
      bottom: -inset * 0.75,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(12),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotebook(List<Order> orders) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _stackedSheet(inset: 16, color: const Color(0xFFD6CFB8)),
        _stackedSheet(inset: 8, color: const Color(0xFFE5DEC8)),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x40000000),
                  blurRadius: 28,
                  offset: Offset(0, 14),
                ),
                BoxShadow(
                  color: Color(0x1F000000),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Column(
                children: [
                  _buildBinder(),
                  Expanded(
                    child: Stack(
                      children: [
                        PageTurnView.builder(
                          controller: _pageController,
                          edge: PageTurnEdge.top,
                          drag: const PageTurnDrag(maxLeanAngle: 45),
                          style: const PageTurnStyle(backgroundColor: _paper),
                          itemCount: orders.length,
                          itemBuilder: (context, index) {
                            return OrderPage(
                              index: index + 1,
                              order: orders[index],
                            );
                          },
                        ),
                        // Shadow cast by the binder onto the page
                        const Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: 10,
                          child: IgnorePointer(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Color(0x33000000),
                                    Color(0x00000000),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildFooter(orders.length),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final ordersAsync = ref.watch(ordersProvider);

    return Scaffold(
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [_bgTop, _bgBottom],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
              child: ordersAsync.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(color: _accent),
                ),
                error: (error, stackTrace) =>
                    Center(child: Text(error.toString())),
                data: (orders) {
                  final filteredOrders = _filterOrders(orders);

                  return Column(
                    children: [
                      OrdersFilter(
                        orderStatus: _orderStatus,
                        itemStatus: _itemStatus,
                        onOrderStatusChanged: (value) {
                          setState(() => _orderStatus = value);
                          _resetPage();
                        },
                        onItemStatusChanged: (value) {
                          setState(() => _itemStatus = value);
                          _resetPage();
                        },
                      ),
                      const SizedBox(height: 20),
                      if (filteredOrders.isEmpty)
                        const Expanded(
                          child: Center(child: Text('No orders found')),
                        )
                      else ...[
                        Expanded(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 400),
                              child: _buildNotebook(filteredOrders),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                      ],
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(int total) {
    return ListenableBuilder(
      listenable: _pageController,
      builder: (context, child) {
        final page = _pageController.isAttached ? _pageController.page : 0;

        return Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: const BoxDecoration(
            color: _paper,
            border: Border(top: BorderSide(color: Color(0x14000000))),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: _pageController.hasPreviousPage
                    ? _pageController.previousPage
                    : null,
                icon: const Icon(Icons.chevron_left_rounded),
                color: _accent,
                disabledColor: Colors.black26,
              ),
              Text(
                '${page + 1} / $total',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _binder,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: _pageController.hasNextPage
                    ? _pageController.nextPage
                    : null,
                icon: const Icon(Icons.chevron_right_rounded),
                color: _accent,
                disabledColor: Colors.black26,
              ),
            ],
          ),
        );
      },
    );
  }
}

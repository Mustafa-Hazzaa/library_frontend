
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:page_turn_animation/page_turn_animation.dart';

import '../../domain/entities/order.dart';
import '../providers/orders_provider.dart';
import '../widgets/page.dart';
import '../widgets/orders_filter.dart';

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

      final matchesItemStatus = _itemStatus == null ||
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ordersAsync = ref.watch(ordersProvider);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          child: ordersAsync.when(
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            error: (error, stackTrace) => Center(
              child: Text(error.toString()),
            ),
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
                      child: Center(
                        child: Text('No orders found'),
                      ),
                    )
                  else ...[
                    Container(
                      height: 34,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Color(0xFF202923),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(6),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(
                          12,
                          (_) => const Icon(
                            Icons.circle,
                            size: 12,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),

                    Expanded(
                      child: SizedBox(
                        width: 375,
                        child: PageTurnView.builder(
                          controller: _pageController,
                          edge: PageTurnEdge.top,
                          drag: const PageTurnDrag(
                            maxLeanAngle: 45,
                          ),
                          style: const PageTurnStyle(
                            backgroundColor: Color(0xFFF4EFDF),
                          ),
                          itemCount: filteredOrders.length,
                          itemBuilder: (context, index) {
                            return OrderPage(
                              index: index + 1,
                              order: filteredOrders[index],
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    ListenableBuilder(
                      listenable: _pageController,
                      builder: (context, child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              onPressed:
                                  _pageController.hasPreviousPage
                                      ? _pageController.previousPage
                                      : null,
                              icon: const Icon(Icons.arrow_back),
                            ),
                            Text(
                              'Page ${_pageController.page + 1} '
                              'of ${filteredOrders.length}',
                            ),
                            IconButton(
                              onPressed:
                                  _pageController.hasNextPage
                                      ? _pageController.nextPage
                                      : null,
                              icon: const Icon(Icons.arrow_forward),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

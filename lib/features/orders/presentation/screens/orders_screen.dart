import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:page_turn_animation/page_turn_animation.dart';

import '../providers/orders_provider.dart';
import '../widgets/page.dart';

class OrdersScreen extends ConsumerWidget  {
  OrdersScreen({super.key});

  final pages = [
    const OrderPage(index: 1),
    const OrderPage(index: 2),
    const OrderPage(index: 3),
    const OrderPage(index: 4),
  ];

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final theme = Theme.of(context);
    final ordersAsync = ref.watch(ordersProvider);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB( 24,24, 24, 0),
          child: SizedBox(
            width: 375,
            child: Column(
              children: [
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
                  child: PageTurnView.builder(
                    edge: PageTurnEdge.top,
                    drag: const PageTurnDrag(maxLeanAngle: 45),
                    style: const PageTurnStyle(
                      backgroundColor: Color(0xFFF4EFDF),
                    ),
                    itemCount: pages.length,
                    itemBuilder: (context, index) => pages[index],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

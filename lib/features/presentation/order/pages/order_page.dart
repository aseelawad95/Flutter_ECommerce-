import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/presentation/order/bloc/get_orders_cubit.dart';
import 'package:kashop/features/presentation/order/widgets/order_filter_sheet.dart';
import 'package:kashop/features/presentation/order/widgets/order_list.dart';
import 'package:kashop/features/presentation/order/widgets/order_search_bar.dart';
import 'package:kashop/service_locator.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  final _searchController = TextEditingController();
  late final GetOrdersCubit _ordersCubit;

  @override
  void initState() {
    super.initState();
    _ordersCubit = sl<GetOrdersCubit>()..getAllOrders();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() => _ordersCubit.search(_searchController.text);

  @override
  void dispose() {
    _searchController.dispose();
    _ordersCubit.close();
    super.dispose();
  }

  Future<void> _showFilterSheet() async {
    final choice = await OrderFilterSheet.show(
      context,
      selected: _ordersCubit.selectedStatus,
    );

    if (choice == null || !mounted) return;
    _setStatus(choice);
  }

  void _setStatus(OrderFilterChoice choice) {
    setState(() => _ordersCubit.filterByStatus(choice.status));
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = MediaQuery.sizeOf(context).width * 0.05;

    return BlocProvider.value(
      value: _ordersCubit,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8FA),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: 16,
                ),
                sliver: SliverToBoxAdapter(child: _header()),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  0,
                  horizontalPadding,
                  20,
                ),
                sliver: const SliverToBoxAdapter(child: OrdersList()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    final status = _ordersCubit.selectedStatus;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomText(
          text: 'Orders',
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: Colors.black,
        ),
        const SizedBox(height: 4),
        CustomText(
          text: 'Manage and track your recent purchases',
          fontSize: 13,
          color: AppColors.textColor,
        ),
        const SizedBox(height: 16),
        OrdersSearchBar(
          controller: _searchController,
          onFilterTap: _showFilterSheet,
        ),
        if (status != null) ...[
          const SizedBox(height: 10),
          InputChip(
            backgroundColor: Colors.white,
            label: Text(orderStatusLabel(status)),
            onDeleted: () => _setStatus((status: null)),
          ),
        ],
      ],
    );
  }
}
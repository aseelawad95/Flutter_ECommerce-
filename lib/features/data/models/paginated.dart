import 'package:equatable/equatable.dart';

class Paginated<T> extends Equatable {
  final List<T> items;
  final int totalCount;
  final int page;
  final int limit;

  const Paginated({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.limit,
  });

  Paginated<R> map<R>(R Function(T item) convert) {
    return Paginated<R>(
      items: items.map(convert).toList(),
      totalCount: totalCount,
      page: page,
      limit: limit,
    );
  }

  @override
  List<Object?> get props => [items, totalCount, page, limit];
}
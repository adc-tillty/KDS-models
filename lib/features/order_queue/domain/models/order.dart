import 'course.dart';
import 'order_item.dart';

enum OrderType {
  dineIn('dine-in'),
  counter('counter'),
  driveThru('drive-thru'),
  delivery('delivery'),
  mobile('mobile'),
  takeout('takeout');

  const OrderType(this.value);
  final String value;

  static OrderType fromString(String value) =>
      OrderType.values.firstWhere((e) => e.value == value);
}

enum OrderState {
  newOrder('new'),
  started('started'),
  completed('completed'),
  recalled('recalled');

  const OrderState(this.value);
  final String value;

  static OrderState fromString(String value) =>
      OrderState.values.firstWhere((e) => e.value == value);
}

enum OrderSource {
  pos('pos'),
  wolt('wolt'),
  uber('uber'),
  deliveroo('deliveroo'),
  bolt('bolt'),
  web('web');

  const OrderSource(this.value);
  final String value;

  static OrderSource fromString(String value) =>
      OrderSource.values.firstWhere((e) => e.value == value);
}

class Order {
  const Order({
    required this.id,
    required this.orderNumber,
    required this.shortId,
    required this.type,
    required this.source,
    required this.state,
    required this.createdAt,
    this.table,
    this.server,
    this.customer,
    this.note,
    this.readyBy,
    this.courses,
    this.items,
    this.struckItems = const {},
    this.startedAt,
    this.completedAt,
    this.recalledAt,
  });

  final String id;
  final int orderNumber;
  final String shortId;
  final OrderType type;
  final OrderSource source;
  final OrderState state;
  final String? table;
  final String? server;
  final String? customer;
  final String? note;
  final DateTime? readyBy;
  final List<Course>? courses;
  final List<OrderItem>? items;
  final Map<String, bool> struckItems;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final DateTime? recalledAt;

  bool get isCoursed => courses != null && courses!.isNotEmpty;

  List<OrderItem> get allItems {
    if (isCoursed) {
      return courses!.expand((c) => c.items).toList();
    }
    return items ?? [];
  }

  Order copyWith({
    String? id,
    int? orderNumber,
    String? shortId,
    OrderType? type,
    OrderSource? source,
    OrderState? state,
    String? table,
    String? server,
    String? customer,
    String? note,
    DateTime? readyBy,
    List<Course>? courses,
    List<OrderItem>? items,
    Map<String, bool>? struckItems,
    DateTime? createdAt,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? recalledAt,
  }) {
    return Order(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      shortId: shortId ?? this.shortId,
      type: type ?? this.type,
      source: source ?? this.source,
      state: state ?? this.state,
      table: table ?? this.table,
      server: server ?? this.server,
      customer: customer ?? this.customer,
      note: note ?? this.note,
      readyBy: readyBy ?? this.readyBy,
      courses: courses ?? this.courses,
      items: items ?? this.items,
      struckItems: struckItems ?? this.struckItems,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      recalledAt: recalledAt ?? this.recalledAt,
    );
  }
}

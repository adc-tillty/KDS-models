import 'package:flutter/material.dart';

import '../../domain/models/order.dart';
import '../../domain/models/course.dart';
import '../../domain/models/modifier.dart';

class TicketCard extends StatelessWidget {
  const TicketCard({
    super.key,
    required this.order,
    required this.onBump,
    required this.onStart,
    required this.onStrike,
  });

  final Order order;
  final VoidCallback onBump;
  final VoidCallback onStart;
  final ValueChanged<String> onStrike;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isStarted = order.state == OrderState.started;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          _TicketHeader(order: order),
          // Info row
          _InfoRow(order: order),
          // Items
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: order.isCoursed
                  ? _CoursedItems(order: order, onStrike: onStrike)
                  : _FlatItems(order: order, onStrike: onStrike),
            ),
          ),
          // Action button
          _ActionButton(
            isStarted: isStarted,
            onPressed: isStarted ? onBump : onStart,
          ),
        ],
      ),
    );
  }
}

class _TicketHeader extends StatelessWidget {
  const _TicketHeader({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      color: _headerColor(order.type),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            order.shortId,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.white,
            ),
          ),
          _TimerDisplay(createdAt: order.createdAt),
        ],
      ),
    );
  }

  static Color _headerColor(OrderType type) {
    return switch (type) {
      OrderType.dineIn => const Color(0xFF2196F3),
      OrderType.counter => const Color(0xFF4CAF50),
      OrderType.driveThru => const Color(0xFFFF9800),
      OrderType.delivery => const Color(0xFFF44336),
      OrderType.mobile => const Color(0xFF9C27B0),
      OrderType.takeout => const Color(0xFF009688),
    };
  }
}

class _TimerDisplay extends StatelessWidget {
  const _TimerDisplay({required this.createdAt});

  final DateTime createdAt;

  @override
  Widget build(BuildContext context) {
    final elapsed = DateTime.now().difference(createdAt);
    final minutes = elapsed.inMinutes;
    final seconds = elapsed.inSeconds % 60;

    return Text(
      '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 14,
        color: Colors.white,
        fontFeatures: [FontFeature.tabularFigures()],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final parts = <String>[
      if (order.table != null) 'T${order.table}',
      if (order.server != null) order.server!,
      if (order.customer != null) order.customer!,
      order.source.value.toUpperCase(),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Text(
        parts.join(' | '),
        style: Theme.of(context).textTheme.bodySmall,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _CoursedItems extends StatelessWidget {
  const _CoursedItems({required this.order, required this.onStrike});

  final Order order;
  final ValueChanged<String> onStrike;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var ci = 0; ci < order.courses!.length; ci++) ...[
          _CourseLabel(course: order.courses![ci]),
          for (var ii = 0; ii < order.courses![ci].items.length; ii++)
            _ItemRow(
              item: order.courses![ci].items[ii],
              strikeKey: 'c$ci-$ii',
              isStruck: order.struckItems.containsKey('c$ci-$ii'),
              onStrike: onStrike,
            ),
        ],
      ],
    );
  }
}

class _FlatItems extends StatelessWidget {
  const _FlatItems({required this.order, required this.onStrike});

  final Order order;
  final ValueChanged<String> onStrike;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < (order.items?.length ?? 0); i++)
          _ItemRow(
            item: order.items![i],
            strikeKey: '$i',
            isStruck: order.struckItems.containsKey('$i'),
            onStrike: onStrike,
          ),
      ],
    );
  }
}

class _CourseLabel extends StatelessWidget {
  const _CourseLabel({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 2),
      child: Text(
        '${course.name} ${course.state == CourseState.hold ? '(HOLD)' : ''}',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 11,
          color: course.state == CourseState.hold
              ? Colors.orange
              : Colors.grey[400],
        ),
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({
    required this.item,
    required this.strikeKey,
    required this.isStruck,
    required this.onStrike,
  });

  final dynamic item; // OrderItem
  final String strikeKey;
  final bool isStruck;
  final ValueChanged<String> onStrike;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onStrike(strikeKey),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${item.quantity}x ${item.name}',
              style: TextStyle(
                fontSize: 13,
                decoration: isStruck ? TextDecoration.lineThrough : null,
                color: isStruck ? Colors.grey : Colors.white,
              ),
            ),
            if (item.note != null)
              Text(
                item.note!,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.amber[300],
                  fontStyle: FontStyle.italic,
                ),
              ),
            if (item.modifiers != null)
              for (final mod in item.modifiers!)
                _ModifierRow(modifier: mod as Modifier),
          ],
        ),
      ),
    );
  }
}

class _ModifierRow extends StatelessWidget {
  const _ModifierRow({required this.modifier});

  final Modifier modifier;

  @override
  Widget build(BuildContext context) {
    final prefix = switch (modifier.type) {
      ModifierType.add => '+',
      ModifierType.remove => '-',
      ModifierType.info => '*',
    };
    final color = switch (modifier.type) {
      ModifierType.add => Colors.green[300],
      ModifierType.remove => Colors.red[300],
      ModifierType.info => Colors.blue[300],
    };

    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Text(
        '$prefix ${modifier.text}',
        style: TextStyle(fontSize: 11, color: color),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.isStarted,
    required this.onPressed,
  });

  final bool isStarted;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: MaterialButton(
        onPressed: onPressed,
        color: isStarted ? Colors.green : Colors.blue,
        child: Icon(
          isStarted ? Icons.check : Icons.play_arrow,
          color: Colors.white,
        ),
      ),
    );
  }
}

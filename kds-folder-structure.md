# KDS App — Folder Structure

MVVM three-layer architecture: **UI / Domain / Data**, organized by feature.

```
lib/
├── app.dart                                  # App entry point (ProviderScope, MaterialApp, AuthGate)
│
├── core/                                     # Shared infrastructure (no feature logic)
│   ├── providers/
│   │   └── core_providers.dart               # tickerProvider (1s stream), restaurantIdProvider
│   ├── services/
│   │   └── http_client.dart                  # Shared HTTP/WebSocket client
│   └── theme/
│       └── kds_theme.dart                    # Dark theme, timer colors, order-type badge colors
│
└── features/
    │
    ├── app_shell/                            # Top bar, navigation, clock
    │   └── ui/
    │       ├── app_shell_view.dart            # Scaffold: logo, mode tabs, clock, lock btn, content area
    │       └── app_shell_view_model.dart      # AppMode enum, currentTime, activeOrderCount, switchMode()
    │
    ├── auth/                                 # PIN login overlay
    │   ├── ui/
    │   │   ├── auth_view.dart                # Full-screen PIN pad with dot indicators + error
    │   │   └── auth_view_model.dart          # PIN entry state, pressKey/backspace/clear/submit/lock
    │   ├── domain/
    │   │   ├── models/
    │   │   │   └── staff_user.dart           # StaffUser (name, pin, role), StaffRole enum
    │   │   └── repositories/
    │   │       └── auth_repository.dart       # Interface: authenticate(pin), getCurrentUser(), logout()
    │   └── data/
    │       ├── repositories/
    │       │   └── auth_repository_impl.dart  # Delegates to AuthService, holds current user
    │       └── services/
    │           └── auth_service.dart          # Raw PIN validation (backend stub)
    │
    ├── order_queue/                          # Main KDS grid — the core feature
    │   ├── ui/
    │   │   ├── order_queue_view.dart          # Paginated grid of TicketCards + overlays
    │   │   ├── order_queue_view_model.dart    # Orders, pagination, grid size, struck items
    │   │   └── widgets/
    │   │       ├── ticket_card.dart           # Single order ticket (header, timer, items, FAB)
    │   │       ├── recall_panel.dart          # Slide-out list of completed orders
    │   │       ├── grid_settings_panel.dart   # Columns/rows sliders
    │   │       └── full_order_modal.dart      # Expanded order detail on long-press
    │   ├── domain/
    │   │   ├── models/                        # Canonical order models (used by product_overview too)
    │   │   │   ├── order.dart                # Order + OrderType, OrderState, OrderSource enums
    │   │   │   ├── course.dart               # Course + CourseState enum
    │   │   │   ├── order_item.dart           # OrderItem (name, qty, note, modifiers)
    │   │   │   └── modifier.dart             # Modifier + ModifierType enum (add/remove/info)
    │   │   ├── repositories/
    │   │   │   └── order_repository.dart      # Interface: watchActive/Completed, start/bump/recall
    │   │   └── use_cases/
    │   │       ├── bump_order_use_case.dart   # Move order active -> completed
    │   │       └── recall_order_use_case.dart # Move order completed -> active
    │   └── data/
    │       ├── repositories/
    │       │   └── order_repository_impl.dart # Delegates to OrderService, maps state transitions
    │       └── services/
    │           └── order_service.dart         # Firestore snapshot listeners + writes
    │
    ├── product_overview/                     # Timeslot table aggregating items from active orders
    │   ├── ui/
    │   │   ├── product_overview_view.dart     # Table: timeslot columns, grouped product rows
    │   │   ├── product_overview_view_model.dart # Timeslot count, groupBy mode, computed groups
    │   │   └── widgets/
    │   │       └── overview_settings_panel.dart # Timeslot count slider + group-by toggle
    │   ├── domain/
    │   │   ├── models/
    │   │   │   ├── product_slot.dart          # Product name, per-slot quantities, total
    │   │   │   └── timeslot.dart              # Label + isCurrent flag
    │   │   ├── repositories/
    │   │   │   └── product_overview_repository.dart # Interface + GroupByMode enum + ProductOverviewData
    │   │   └── use_cases/
    │   │       └── aggregate_products_use_case.dart # Tallies order items into timeslot buckets
    │   └── data/
    │       └── repositories/
    │           └── product_overview_repository_impl.dart # Watches OrderRepository, runs aggregation
    │
    ├── stock/                                # Stock management with search + filters
    │   ├── ui/
    │   │   ├── stock_view.dart               # Summary cards, search, filter chips, qty controls
    │   │   └── stock_view_model.dart         # Filtered categories, search, stock counts
    │   ├── domain/
    │   │   ├── models/
    │   │   │   ├── stock_item.dart           # name, quantity, isSoldOut, tags
    │   │   │   └── stock_category.dart       # name, items list
    │   │   └── repositories/
    │   │       └── stock_repository.dart      # Interface: watchStock, adjust/set qty, toggleSoldOut
    │   └── data/
    │       ├── repositories/
    │       │   └── stock_repository_impl.dart # Delegates to StockService
    │       └── services/
    │           └── stock_service.dart         # Firestore stock reads/writes
    │
    └── stats/                                # Analytics dashboard
        ├── ui/
        │   ├── stats_view.dart               # Scrollable dashboard layout
        │   ├── stats_view_model.dart         # All metrics state, stream subscriptions
        │   └── widgets/
        │       ├── metric_card.dart          # Label + value display card
        │       ├── speed_table.dart          # Reaction/prep/total time data table
        │       ├── heatmap.dart              # Hour-of-day order volume grid
        │       ├── source_chart.dart         # Orders-by-source bar chart
        │       └── top_items_chart.dart      # Most-ordered items horizontal bars
        ├── domain/
        │   ├── models/
        │   │   ├── kitchen_metrics.dart      # pending, inProgress, completed, total, throughput
        │   │   ├── speed_metric.dart         # Per order-type timing breakdown
        │   │   ├── on_time_metric.dart       # early/onTime/late counts, onTimeRate
        │   │   ├── source_metric.dart        # Per source: count, avgPrep, onTime%, avgItems
        │   │   ├── staff_metric.dart         # Per staff: orders, avgPrep, avgReaction, onTime%
        │   │   ├── item_metrics.dart         # Item totals, topItems, byCategory breakdown
        │   │   └── heatmap_data.dart         # hours, slotLabels, 2D grid of order counts
        │   └── repositories/
        │       └── stats_repository.dart     # Interface: 7 watch*() stream methods
        └── data/
            ├── repositories/
            │   └── stats_repository_impl.dart # Delegates to StatsService
            └── services/
                └── stats_service.dart        # Analytics API access
```

## Layer Responsibilities

| Layer | Contains | Depends On | Rule |
|-------|----------|------------|------|
| **UI** | Views (widgets), ViewModels (Notifiers), UI state | Domain | Watches ViewModel state via `ref.watch`. Never touches Services directly. |
| **Domain** | Models, Repository interfaces, Use Cases | Nothing | Pure Dart. No Flutter imports. No implementation details. |
| **Data** | Repository implementations, Services | Domain | Implements repository interfaces. Talks to Firestore/APIs. |

## Cross-Feature Dependencies

```
product_overview  ──depends on──>  order_queue/domain/models/
product_overview  ──depends on──>  order_queue/domain/repositories/
app_shell         ──routes to──>   all feature views
app.dart          ──overlays──>    auth/ui/auth_view.dart
```

All other features are fully independent.

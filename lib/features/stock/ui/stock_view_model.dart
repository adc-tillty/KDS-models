import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/stock_category.dart';
import '../domain/models/stock_item.dart';
import '../domain/repositories/stock_repository.dart';

class StockState {
  const StockState({
    this.categories = const [],
    this.searchQuery = '',
    this.activeFilterCategory,
    this.activeFilterTags = const {},
    this.showFilters = false,
  });

  final List<StockCategory> categories;
  final String searchQuery;
  final String? activeFilterCategory;
  final Set<String> activeFilterTags;
  final bool showFilters;

  int get totalProducts =>
      categories.fold(0, (sum, cat) => sum + cat.items.length);

  int get inStockCount => categories.fold(
      0,
      (sum, cat) =>
          sum + cat.items.where((i) => !i.isSoldOut && i.quantity > 0).length);

  int get lowStockCount => categories.fold(
      0,
      (sum, cat) =>
          sum +
          cat.items
              .where((i) => !i.isSoldOut && i.quantity > 0 && i.quantity <= 5)
              .length);

  int get soldOutCount => categories.fold(
      0, (sum, cat) => sum + cat.items.where((i) => i.isSoldOut).length);

  List<StockCategory> get filteredCategories {
    var result = categories;

    if (activeFilterCategory != null) {
      result = result
          .where((cat) => cat.name == activeFilterCategory)
          .toList();
    }

    if (searchQuery.isNotEmpty || activeFilterTags.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      result = result.map((cat) {
        final filtered = cat.items.where((item) {
          final matchesSearch =
              query.isEmpty || item.name.toLowerCase().contains(query);
          final matchesTags = activeFilterTags.isEmpty ||
              activeFilterTags.every((tag) => item.tags.contains(tag));
          return matchesSearch && matchesTags;
        }).toList();
        return cat.copyWith(items: filtered);
      }).where((cat) => cat.items.isNotEmpty).toList();
    }

    return result;
  }

  StockState copyWith({
    List<StockCategory>? categories,
    String? searchQuery,
    String? Function()? activeFilterCategory,
    Set<String>? activeFilterTags,
    bool? showFilters,
  }) {
    return StockState(
      categories: categories ?? this.categories,
      searchQuery: searchQuery ?? this.searchQuery,
      activeFilterCategory: activeFilterCategory != null
          ? activeFilterCategory()
          : this.activeFilterCategory,
      activeFilterTags: activeFilterTags ?? this.activeFilterTags,
      showFilters: showFilters ?? this.showFilters,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StockState &&
          runtimeType == other.runtimeType &&
          listEquals(categories, other.categories) &&
          searchQuery == other.searchQuery &&
          activeFilterCategory == other.activeFilterCategory &&
          setEquals(activeFilterTags, other.activeFilterTags) &&
          showFilters == other.showFilters;

  @override
  int get hashCode => Object.hash(
        Object.hashAll(categories),
        searchQuery,
        activeFilterCategory,
        Object.hashAll(activeFilterTags),
        showFilters,
      );
}

class StockViewModel extends Notifier<StockState> {
  @override
  StockState build() => const StockState();

  StockRepository get _repository => ref.read(_stockRepositoryProvider);

  void search(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setFilterCategory(String? category) {
    state = state.copyWith(activeFilterCategory: () => category);
  }

  void toggleFilterTag(String tag) {
    final tags = Set<String>.from(state.activeFilterTags);
    if (tags.contains(tag)) {
      tags.remove(tag);
    } else {
      tags.add(tag);
    }
    state = state.copyWith(activeFilterTags: tags);
  }

  void clearFilters() {
    state = state.copyWith(
      searchQuery: '',
      activeFilterCategory: () => null,
      activeFilterTags: const {},
      showFilters: false,
    );
  }

  Future<void> adjustStock(int catIndex, int itemIndex, int delta) =>
      _repository.adjustQuantity(catIndex, itemIndex, delta);

  Future<void> setStock(int catIndex, int itemIndex, int qty) =>
      _repository.setQuantity(catIndex, itemIndex, qty);

  Future<void> toggleSoldOut(int catIndex, int itemIndex) =>
      _repository.toggleSoldOut(catIndex, itemIndex);
}

/// Placeholder provider — replace with a real implementation.
final _stockRepositoryProvider = Provider<StockRepository>(
  (ref) => throw UnimplementedError('Provide a StockRepository'),
);

final stockViewModelProvider =
    NotifierProvider<StockViewModel, StockState>(StockViewModel.new);

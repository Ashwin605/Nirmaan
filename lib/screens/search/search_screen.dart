import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/models/category_item.dart';
import '../../core/models/search_models.dart';
import '../../core/models/shop.dart';
import '../../core/providers/search_provider.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/category_card.dart';
import '../../core/widgets/search/search_filter_sheet.dart';
import '../../core/widgets/search/search_state_views.dart';
import '../../core/widgets/shop_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.initialQuery});

  final String? initialQuery;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final FocusNode _focusNode;
  SearchProvider? _provider;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _focusNode = FocusNode();
    _tabController.addListener(_onTabChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _provider = context.read<SearchProvider>();
      _provider!.addListener(_syncTabFromProvider);
      _provider!.initialize(initialQuery: widget.initialQuery);
      _focusNode.requestFocus();
    });
  }

  void _syncTabFromProvider() {
    final provider = _provider;
    if (provider == null) return;
    if (_tabController.index != provider.tab.index) {
      _tabController.animateTo(provider.tab.index);
    }
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    context.read<SearchProvider>().setTab(
          SearchTab.values[_tabController.index],
        );
  }

  @override
  void dispose() {
    _provider?.removeListener(_syncTabFromProvider);
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _openFilters(SearchProvider provider) async {
    final result = await showModalBottomSheet<SearchFilterResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SearchFilterSheet(
        filters: provider.filters,
        sort: provider.sort,
        showPriceFilters: provider.tab == SearchTab.products,
      ),
    );

    if (result != null) {
      provider.updateFilters(result.filters);
      provider.updateSort(result.sort);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SearchProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
              onPressed: () => context.pop(),
            ),
            title: _SearchField(
              controller: provider.queryController,
              focusNode: _focusNode,
              onChanged: provider.onQueryChanged,
              onSubmitted: (_) => provider.runSearch(),
              onClear: provider.clearQuery,
            ),
            titleSpacing: 0,
            actions: [
              IconButton(
                onPressed: () => _openFilters(provider),
                tooltip: 'Filters',
                icon: Badge(
                  isLabelVisible: provider.hasActiveFilters,
                  label: Text('${provider.filters.activeCount}'),
                  child: const Icon(
                    Icons.tune_rounded,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
            bottom: provider.isQueryEmpty
                ? null
                : PreferredSize(
                    preferredSize: const Size.fromHeight(48),
                    child: TabBar(
                      controller: _tabController,
                      onTap: (index) =>
                          provider.setTab(SearchTab.values[index]),
                      labelColor: AppColors.primary,
                      unselectedLabelColor: AppColors.textMuted,
                      indicatorColor: AppColors.secondary,
                      indicatorWeight: 3,
                      labelStyle: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                      tabs: SearchTab.values.map((tab) {
                        final count = provider.results.countFor(tab);
                        final showCount = provider.viewState ==
                                SearchViewState.results ||
                            provider.viewState == SearchViewState.empty;
                        return Tab(
                          text: showCount ? '${tab.label} ($count)' : tab.label,
                        );
                      }).toList(),
                    ),
                  ),
          ),
          body: _SearchBody(
            provider: provider,
            tabController: _tabController,
            onOpenFilters: () => _openFilters(provider),
          ),
        );
      },
    );
  }
}

class _SearchField extends StatefulWidget {
  const _SearchField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      textInputAction: TextInputAction.search,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
      decoration: InputDecoration(
        hintText: 'Search materials, brands, suppliers...',
        hintStyle: TextStyle(color: AppColors.textMuted.withValues(alpha: 0.8)),
        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.primary),
        suffixIcon: widget.controller.text.isEmpty
            ? null
            : IconButton(
                onPressed: widget.onClear,
                icon: const Icon(Icons.close_rounded),
              ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

class _SearchBody extends StatelessWidget {
  const _SearchBody({
    required this.provider,
    required this.tabController,
    required this.onOpenFilters,
  });

  final SearchProvider provider;
  final TabController tabController;
  final VoidCallback onOpenFilters;

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.horizontalPadding(context);
    final maxWidth = Responsive.contentMaxWidth(context);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          child: _buildContent(context, horizontalPadding),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, double horizontalPadding) {
    switch (provider.viewState) {
      case SearchViewState.idle:
        return _SearchIdleView(
          key: const ValueKey('idle'),
          provider: provider,
          padding: horizontalPadding,
        );
      case SearchViewState.suggesting:
        return _SearchSuggestionsView(
          key: const ValueKey('suggesting'),
          provider: provider,
          padding: horizontalPadding,
        );
      case SearchViewState.loading:
        return const SearchLoadingView(key: ValueKey('loading'));
      case SearchViewState.empty:
        return SearchEmptyView(
          key: const ValueKey('empty'),
          query: provider.queryController.text.trim(),
          tabLabel: provider.tab.label.toLowerCase(),
          hasFilters: provider.hasActiveFilters,
          onClearFilters: () {
            provider.updateFilters(SearchFilters.none);
            provider.updateSort(SearchSort.relevance);
          },
        );
      case SearchViewState.results:
        return _SearchResultsView(
          key: ValueKey('results-${provider.tab.name}'),
          provider: provider,
          tabController: tabController,
          padding: horizontalPadding,
          onOpenFilters: onOpenFilters,
        );
    }
  }
}

class _SearchIdleView extends StatelessWidget {
  const _SearchIdleView({
    super.key,
    required this.provider,
    required this.padding,
  });

  final SearchProvider provider;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: EdgeInsets.fromLTRB(padding, 8, padding, 24),
      children: [
        if (provider.recentSearches.isNotEmpty) ...[
          Row(
            children: [
              Text(
                'Recent searches',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: provider.clearRecent,
                child: const Text('Clear'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: provider.recentSearches.map((term) {
              return _SearchChip(
                label: term,
                icon: Icons.history_rounded,
                onTap: () => provider.applyRecent(term),
                onDelete: () => provider.removeRecent(term),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
        ],
        Text(
          'Popular searches',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: provider.popularSearches.map((term) {
            return _SearchChip(
              label: term,
              icon: Icons.trending_up_rounded,
              iconColor: AppColors.secondary,
              onTap: () => provider.applyRecent(term),
            );
          }).toList(),
        ),
        const SizedBox(height: 28),
        _ExploreHint(),
      ],
    );
  }
}

class _SearchSuggestionsView extends StatelessWidget {
  const _SearchSuggestionsView({
    super.key,
    required this.provider,
    required this.padding,
  });

  final SearchProvider provider;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(padding, 8, padding, 24),
      children: [
        Text(
          'Suggestions',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
        ),
        const SizedBox(height: 8),
        ...provider.suggestions.map(
          (s) => _SuggestionTile(
            suggestion: s,
            onTap: () => provider.applySuggestion(s),
          ),
        ),
        const SizedBox(height: 16),
        ListTile(
          leading: const Icon(Icons.search_rounded, color: AppColors.secondary),
          title: Text(
            'Search for "${provider.queryController.text.trim()}"',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          onTap: provider.runSearch,
        ),
      ],
    );
  }
}

class _SearchResultsView extends StatelessWidget {
  const _SearchResultsView({
    super.key,
    required this.provider,
    required this.tabController,
    required this.padding,
    required this.onOpenFilters,
  });

  final SearchProvider provider;
  final TabController tabController;
  final double padding;
  final VoidCallback onOpenFilters;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ResultsToolbar(
          sort: provider.sort,
          filterCount: provider.filters.activeCount,
          onFilterTap: onOpenFilters,
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: [
              _ProductResults(
                hits: provider.results.products,
                padding: padding,
              ),
              _ShopResults(
                shops: provider.results.shops,
                padding: padding,
              ),
              _CategoryResults(
                categories: provider.results.categories,
                padding: padding,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ResultsToolbar extends StatelessWidget {
  const _ResultsToolbar({
    required this.sort,
    required this.filterCount,
    required this.onFilterTap,
  });

  final SearchSort sort;
  final int filterCount;
  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(Icons.sort_rounded, size: 18, color: AppColors.textMuted),
          const SizedBox(width: 6),
          Text(
            sort.label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: onFilterTap,
            icon: Badge(
              isLabelVisible: filterCount > 0,
              label: Text('$filterCount'),
              child: const Icon(Icons.tune_rounded, size: 18),
            ),
            label: const Text('Filters'),
          ),
        ],
      ),
    );
  }
}

class _ProductResults extends StatelessWidget {
  const _ProductResults({required this.hits, required this.padding});

  final List<ProductSearchHit> hits;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(padding, 0, padding, 24),
      itemCount: hits.length,
      separatorBuilder: (_, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final hit = hits[index];
        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            onTap: () => context.push(
              '/supplier/${hit.supplierId}/products/${hit.product.id}',
            ),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: hit.product.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(hit.product.icon, color: hit.product.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hit.product.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hit.supplierName,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textMuted,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Text(
                              '₹${hit.product.price.toStringAsFixed(0)} / ${hit.product.unit}',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                    color: AppColors.secondary,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            const Spacer(),
                            const Icon(Icons.star_rounded,
                                size: 14, color: AppColors.secondary),
                            Text(
                              ' ${hit.rating}',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${hit.distanceKm} km',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.textMuted,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded,
                      color: AppColors.textMuted),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ShopResults extends StatelessWidget {
  const _ShopResults({required this.shops, required this.padding});

  final List<Shop> shops;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(padding, 0, padding, 24),
      itemCount: shops.length,
      separatorBuilder: (_, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final shop = shops[index];
        return ShopCard(
          shop: shop,
          compact: true,
          onTap: () => context.push('/supplier/${shop.id}'),
        );
      },
    );
  }
}

class _CategoryResults extends StatelessWidget {
  const _CategoryResults({required this.categories, required this.padding});

  final List<CategoryItem> categories;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(padding, 0, padding, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return CategoryCard(
          category: category,
          onTap: () => context.push('/category/${category.id}'),
        );
      },
    );
  }
}

class _SuggestionTile extends StatelessWidget {
  const _SuggestionTile({required this.suggestion, required this.onTap});

  final SearchSuggestion suggestion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(suggestion.icon, color: AppColors.primary, size: 20),
      ),
      title: Text(
        suggestion.label,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: suggestion.subtitle != null ? Text(suggestion.subtitle!) : null,
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          suggestion.tab.label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.textMuted,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}

class _SearchChip extends StatelessWidget {
  const _SearchChip({
    required this.label,
    required this.onTap,
    this.icon = Icons.search_rounded,
    this.iconColor = AppColors.primary,
    this.onDelete,
  });

  final String label;
  final VoidCallback onTap;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: EdgeInsets.fromLTRB(12, 8, onDelete != null ? 4 : 12, 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              if (onDelete != null) ...[
                const SizedBox(width: 4),
                InkWell(
                  onTap: onDelete,
                  borderRadius: BorderRadius.circular(12),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(Icons.close_rounded, size: 14),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ExploreHint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.lightbulb_outline_rounded, color: AppColors.secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Search products, nearby shops, or material categories. Use filters for distance, rating and price.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.text,
                    height: 1.4,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

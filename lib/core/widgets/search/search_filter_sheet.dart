import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../models/search_models.dart';

typedef SearchFilterResult = ({SearchFilters filters, SearchSort sort});

class SearchFilterSheet extends StatefulWidget {
  const SearchFilterSheet({
    super.key,
    required this.filters,
    required this.sort,
    required this.showPriceFilters,
  });

  final SearchFilters filters;
  final SearchSort sort;
  final bool showPriceFilters;

  @override
  State<SearchFilterSheet> createState() => _SearchFilterSheetState();
}

class _SearchFilterSheetState extends State<SearchFilterSheet> {
  late double? _maxDistance;
  late double? _minRating;
  late double? _minPrice;
  late double? _maxPrice;
  late SearchSort _sort;

  @override
  void initState() {
    super.initState();
    _maxDistance = widget.filters.maxDistanceKm;
    _minRating = widget.filters.minRating;
    _minPrice = widget.filters.minPrice;
    _maxPrice = widget.filters.maxPrice;
    _sort = widget.sort;
  }

  void _setPriceRange(double? min, double? max) {
    setState(() {
      _minPrice = min;
      _maxPrice = max;
    });
  }

  bool _priceSelected(double? min, double? max) =>
      _minPrice == min && _maxPrice == max;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 12,
          bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Filters & Sort',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 20),
              _SectionTitle(title: 'Sort by'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: SearchSort.values.map((sort) {
                  final selected = _sort == sort;
                  return FilterChip(
                    label: Text(sort.label),
                    selected: selected,
                    onSelected: (_) => setState(() => _sort = sort),
                    selectedColor: AppColors.primary,
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.text,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              _SectionTitle(
                title:
                    'Max distance (${_maxDistance?.toStringAsFixed(1) ?? 'Any'} km)',
              ),
              Slider(
                value: _maxDistance ?? 10,
                min: 0.5,
                max: 10,
                divisions: 19,
                activeColor: AppColors.secondary,
                label: '${(_maxDistance ?? 10).toStringAsFixed(1)} km',
                onChanged: (v) => setState(() => _maxDistance = v),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => setState(() => _maxDistance = null),
                  child: const Text('Any distance'),
                ),
              ),
              const SizedBox(height: 8),
              _SectionTitle(title: 'Minimum rating'),
              Wrap(
                spacing: 8,
                children: [null, 3.0, 4.0, 4.5].map((rating) {
                  final selected = _minRating == rating;
                  final label = rating == null ? 'Any' : '$rating+ ★';
                  return FilterChip(
                    label: Text(label),
                    selected: selected,
                    onSelected: (_) => setState(() => _minRating = rating),
                    selectedColor: AppColors.primary,
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.text,
                    ),
                  );
                }).toList(),
              ),
              if (widget.showPriceFilters) ...[
                const SizedBox(height: 20),
                _SectionTitle(title: 'Price range'),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _PriceChip(
                      label: 'Any price',
                      selected: _priceSelected(null, null),
                      onTap: () => _setPriceRange(null, null),
                    ),
                    _PriceChip(
                      label: 'Under ₹500',
                      selected: _priceSelected(null, 500),
                      onTap: () => _setPriceRange(null, 500),
                    ),
                    _PriceChip(
                      label: '₹500 – ₹2,000',
                      selected: _priceSelected(500, 2000),
                      onTap: () => _setPriceRange(500, 2000),
                    ),
                    _PriceChip(
                      label: 'Above ₹2,000',
                      selected: _priceSelected(2000, null),
                      onTap: () => _setPriceRange(2000, null),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(
                        context,
                        (
                          filters: SearchFilters.none,
                          sort: SearchSort.relevance,
                        ),
                      ),
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: () => Navigator.pop(
                        context,
                        (
                          filters: SearchFilters(
                            maxDistanceKm: _maxDistance,
                            minRating: _minRating,
                            minPrice: _minPrice,
                            maxPrice: _maxPrice,
                          ),
                          sort: _sort,
                        ),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        minimumSize: const Size(0, 48),
                      ),
                      child: const Text('Apply'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
      ),
    );
  }
}

class _PriceChip extends StatelessWidget {
  const _PriceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppColors.primary,
      checkmarkColor: Colors.white,
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.text,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

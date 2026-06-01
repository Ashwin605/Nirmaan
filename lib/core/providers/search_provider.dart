import 'dart:async';

import 'package:flutter/material.dart';

import '../data/search_history_storage.dart';
import '../data/search_repository.dart';
import '../models/search_models.dart';

enum SearchViewState { idle, suggesting, loading, results, empty }

class SearchProvider extends ChangeNotifier {
  SearchProvider({
    SearchRepository? repository,
    SearchHistoryStorage? historyStorage,
  })  : _repository = repository ?? SearchRepository(),
        _history = historyStorage ?? SearchHistoryStorage();

  final SearchRepository _repository;
  final SearchHistoryStorage _history;

  final TextEditingController queryController = TextEditingController();

  SearchTab _tab = SearchTab.products;
  SearchFilters _filters = SearchFilters.none;
  SearchSort _sort = SearchSort.relevance;
  SearchViewState _viewState = SearchViewState.idle;
  SearchResults _results = SearchResults.empty;
  List<String> _recentSearches = [];
  List<SearchSuggestion> _suggestions = [];
  Timer? _debounce;
  int _searchGeneration = 0;

  SearchTab get tab => _tab;
  SearchFilters get filters => _filters;
  SearchSort get sort => _sort;
  SearchViewState get viewState => _viewState;
  SearchResults get results => _results;
  List<String> get recentSearches => _recentSearches;
  List<SearchSuggestion> get suggestions => _suggestions;
  List<String> get popularSearches => SearchRepository.popularSearches;

  bool get isQueryEmpty => queryController.text.trim().isEmpty;
  bool get hasActiveFilters => _filters.hasActiveFilters;

  Future<void> initialize({String? initialQuery}) async {
    _recentSearches = await _history.loadRecent();
    if (initialQuery != null && initialQuery.isNotEmpty) {
      queryController.text = initialQuery;
      await runSearch();
    }
    notifyListeners();
  }

  void setTab(SearchTab tab) {
    if (_tab == tab) return;
    _tab = tab;
    notifyListeners();
  }

  void onQueryChanged(String value) {
    _debounce?.cancel();
    final trimmed = value.trim();

    if (trimmed.isEmpty) {
      _suggestions = [];
      _viewState = SearchViewState.idle;
      _results = SearchResults.empty;
      notifyListeners();
      return;
    }

    _suggestions = _repository.getSuggestions(trimmed);
    _viewState =
        _suggestions.isEmpty ? SearchViewState.loading : SearchViewState.suggesting;
    notifyListeners();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      runSearch();
    });
  }

  Future<void> runSearch({String? query}) async {
    if (query != null) {
      queryController.text = query;
    }

    final trimmed = queryController.text.trim();
    if (trimmed.isEmpty) {
      _viewState = SearchViewState.idle;
      _results = SearchResults.empty;
      notifyListeners();
      return;
    }

    final generation = ++_searchGeneration;
    _viewState = SearchViewState.loading;
    notifyListeners();

    final searchResults = await _repository.search(
      query: trimmed,
      filters: _filters,
      sort: _sort,
    );

    if (generation != _searchGeneration) return;

    await _history.addRecent(trimmed);
    _recentSearches = await _history.loadRecent();

    _results = searchResults;
    final tabCount = searchResults.countFor(_tab);
    _viewState = tabCount == 0 ? SearchViewState.empty : SearchViewState.results;
    notifyListeners();
  }

  void applySuggestion(SearchSuggestion suggestion) {
    queryController.text = suggestion.label;
    _tab = suggestion.tab;
    runSearch();
  }

  void applyRecent(String term) {
    queryController.text = term;
    runSearch();
  }

  Future<void> clearRecent() async {
    await _history.clearRecent();
    _recentSearches = [];
    notifyListeners();
  }

  Future<void> removeRecent(String term) async {
    await _history.removeRecent(term);
    _recentSearches = await _history.loadRecent();
    notifyListeners();
  }

  void updateFilters(SearchFilters filters) {
    _filters = filters;
    notifyListeners();
    if (!isQueryEmpty) runSearch();
  }

  void updateSort(SearchSort sort) {
    _sort = sort;
    notifyListeners();
    if (!isQueryEmpty) runSearch();
  }

  void clearQuery() {
    queryController.clear();
    _suggestions = [];
    _results = SearchResults.empty;
    _viewState = SearchViewState.idle;
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    queryController.dispose();
    super.dispose();
  }
}

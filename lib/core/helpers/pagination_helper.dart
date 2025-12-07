import 'package:untitled/core/response/pagination_response.dart';

/// Helper class for managing pagination state
/// Can be reused across different APIs that support pagination
class PaginationHelper {
  int _currentPage = 1;
  final int defaultLimit;
  bool _isLoading = false;
  bool _hasMore = true;
  PaginationResponse? _pagination;

  PaginationHelper({this.defaultLimit = 20});

  /// Get current page number
  int get currentPage => _currentPage;

  /// Check if currently loading data
  bool get isLoading => _isLoading;

  /// Check if there are more pages to load
  bool get hasMore => _hasMore;

  /// Get pagination response
  PaginationResponse? get pagination => _pagination;

  /// Get total items count
  int get totalItems => _pagination?.total ?? 0;

  /// Get total pages
  int get totalPages => _pagination?.totalPages ?? 0;

  /// Check if has next page
  bool get hasNextPage {
    if (_pagination == null) return false;
    return _pagination!.totalPages != null && _currentPage < _pagination!.totalPages!;
  }

  /// Load next page (increment page number)
  int loadNextPage() {
    if (!_isLoading && _hasMore) {
      _currentPage++;
    }
    return _currentPage;
  }

  /// Update pagination state from response
  void updatePagination(PaginationResponse? pagination) {
    _pagination = pagination;
    if (pagination != null) {
      _hasMore = hasNextPage;
    } else {
      _hasMore = false;
    }
  }

  /// Set loading state
  void setLoading(bool loading) {
    _isLoading = loading;
  }

  /// Reset pagination to initial state
  void reset() {
    _currentPage = 1;
    _isLoading = false;
    _hasMore = true;
    _pagination = null;
  }

  /// Check if should load more based on scroll position
  bool shouldLoadMore(double scrollPosition, double maxScrollExtent) {
    // Load more when user scrolls to 80% of the list
    return scrollPosition >= maxScrollExtent * 0.8 && !_isLoading && _hasMore;
  }
}







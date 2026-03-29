/// Domain entity representing the set of filters for movie discovery.
///
/// Maps to OPhim's /danh-sach/{type}, /the-loai/{slug}, /quoc-gia/{slug}
/// query parameters.
class DiscoverFilter {
  final String? categorySlug;
  final String? countrySlug;
  final String? year;
  final String sortField;
  final String sortType;
  final String typeSlug;
  final int page;

  const DiscoverFilter({
    this.categorySlug,
    this.countrySlug,
    this.year,
    this.sortField = 'modified.time',
    this.sortType = 'desc',
    this.typeSlug = 'phim-moi-cap-nhat',
    this.page = 1,
  });

  DiscoverFilter copyWith({
    String? categorySlug,
    String? countrySlug,
    String? year,
    String? sortField,
    String? sortType,
    String? typeSlug,
    int? page,
    bool clearCategory = false,
    bool clearCountry = false,
    bool clearYear = false,
  }) {
    return DiscoverFilter(
      categorySlug:
          clearCategory ? null : (categorySlug ?? this.categorySlug),
      countrySlug: clearCountry ? null : (countrySlug ?? this.countrySlug),
      year: clearYear ? null : (year ?? this.year),
      sortField: sortField ?? this.sortField,
      sortType: sortType ?? this.sortType,
      typeSlug: typeSlug ?? this.typeSlug,
      page: page ?? this.page,
    );
  }

  DiscoverFilter resetPage() => copyWith(page: 1);

  static const DiscoverFilter defaultFilter = DiscoverFilter();

  bool get hasActiveFilters =>
      categorySlug != null || countrySlug != null || year != null;

  String get sortByLabel {
    switch (sortField) {
      case 'modified.time':
        return sortType == 'desc' ? 'Mới cập nhật' : 'Cũ nhất';
      case 'year':
        return sortType == 'desc' ? 'Năm (Mới nhất)' : 'Năm (Cũ nhất)';
      case '_id':
        return sortType == 'desc' ? 'Mới nhất' : 'Cũ nhất';
      default:
        return '$sortField ($sortType)';
    }
  }
}

/// Available sort options for the discover endpoint.
class DiscoverSortOptions {
  DiscoverSortOptions._();

  static const List<DiscoverSortOption> all = [
    DiscoverSortOption('modified.time', 'desc', 'Mới cập nhật'),
    DiscoverSortOption('modified.time', 'asc', 'Cũ cập nhật'),
    DiscoverSortOption('year', 'desc', 'Năm (Mới nhất)'),
    DiscoverSortOption('year', 'asc', 'Năm (Cũ nhất)'),
    DiscoverSortOption('_id', 'desc', 'Mới thêm'),
    DiscoverSortOption('_id', 'asc', 'Cũ thêm'),
  ];
}

class DiscoverSortOption {
  final String field;
  final String type;
  final String label;

  const DiscoverSortOption(this.field, this.type, this.label);
}

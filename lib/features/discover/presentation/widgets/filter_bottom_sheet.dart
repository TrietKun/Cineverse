import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/features/discover/domain/entities/discover_filter_entity.dart';
import 'package:cineverse/features/discover/presentation/providers/discover_provider.dart';
import 'package:cineverse/features/home/domain/entities/movie_entity.dart';

class FilterBottomSheet extends ConsumerStatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  ConsumerState<FilterBottomSheet> createState() => _FilterBottomSheetState();

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FilterBottomSheet(),
    );
  }
}

class _FilterBottomSheetState extends ConsumerState<FilterBottomSheet> {
  late String? _selectedCategorySlug;
  late String? _selectedCountrySlug;
  late String? _selectedYear;
  late String _sortField;
  late String _sortType;

  @override
  void initState() {
    super.initState();
    final filter = ref.read(discoverFilterProvider);
    _selectedCategorySlug = filter.categorySlug;
    _selectedCountrySlug = filter.countrySlug;
    _selectedYear = filter.year;
    _sortField = filter.sortField;
    _sortType = filter.sortType;
  }

  @override
  Widget build(BuildContext context) {
    final genresAsync = ref.watch(discoverGenresProvider);
    final countriesAsync = ref.watch(discoverCountriesProvider);

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF141428),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Column(
            children: [
              // Handle bar
              Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 4),
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Bộ lọc',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    TextButton(
                      onPressed: _resetFilters,
                      child: Text(
                        'Đặt lại',
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                height: 1,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      AppColors.gold.withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              // Scrollable content
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                  children: [
                    // Thể loại
                    _buildSectionTitle('Thể loại', Icons.category_rounded),
                    const SizedBox(height: 12),
                    genresAsync.when(
                      loading: () => const SizedBox(height: 40),
                      error: (_, __) => const SizedBox(height: 40),
                      data: (genres) => _buildChipGrid<Category>(
                        items: genres,
                        selectedSlug: _selectedCategorySlug,
                        nameOf: (item) => item.name,
                        slugOf: (item) => item.slug,
                        onSelected: (slug) =>
                            setState(() => _selectedCategorySlug = slug),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Quốc gia
                    _buildSectionTitle('Quốc gia', Icons.public_rounded),
                    const SizedBox(height: 12),
                    countriesAsync.when(
                      loading: () => const SizedBox(height: 40),
                      error: (_, __) => const SizedBox(height: 40),
                      data: (countries) => _buildChipGrid<Country>(
                        items: countries,
                        selectedSlug: _selectedCountrySlug,
                        nameOf: (item) => item.name,
                        slugOf: (item) => item.slug,
                        onSelected: (slug) =>
                            setState(() => _selectedCountrySlug = slug),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Sắp xếp
                    _buildSectionTitle('Sắp xếp', Icons.sort_rounded),
                    const SizedBox(height: 12),
                    _buildSortOptions(),

                    const SizedBox(height: 28),

                    // Năm
                    _buildSectionTitle('Năm phát hành', Icons.calendar_month_rounded),
                    const SizedBox(height: 12),
                    _buildYearSelector(),

                    const SizedBox(height: 32),
                  ],
                ),
              ),

              // Apply button
              _buildApplyButton(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.gold),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.dmSans(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildChipGrid<T>({
    required List<T> items,
    required String? selectedSlug,
    required String Function(T) nameOf,
    required String Function(T) slugOf,
    required void Function(String?) onSelected,
  }) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) {
        final slug = slugOf(item);
        final isSelected = selectedSlug == slug;
        return GestureDetector(
          onTap: () => onSelected(isSelected ? null : slug),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              gradient: isSelected ? AppColors.goldGradient : null,
              color: isSelected ? null : AppColors.darkInk,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected
                    ? Colors.transparent
                    : AppColors.gold.withValues(alpha: 0.12),
              ),
            ),
            child: Text(
              nameOf(item),
              style: GoogleFonts.dmSans(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? const Color(0xFF070710) : Colors.white60,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSortOptions() {
    final currentSort = '$_sortField|$_sortType';
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: DiscoverSortOptions.all.map((option) {
        final value = '${option.field}|${option.type}';
        final isSelected = currentSort == value;
        return GestureDetector(
          onTap: () => setState(() {
            _sortField = option.field;
            _sortType = option.type;
          }),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              gradient: isSelected ? AppColors.goldGradient : null,
              color: isSelected ? null : AppColors.darkInk,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected
                    ? Colors.transparent
                    : AppColors.gold.withValues(alpha: 0.12),
              ),
            ),
            child: Text(
              option.label,
              style: GoogleFonts.dmSans(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? const Color(0xFF070710) : Colors.white60,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildYearSelector() {
    final currentYear = DateTime.now().year;
    final years =
        List.generate(30, (index) => (currentYear + 1 - index).toString());

    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: years.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            final isSelected = _selectedYear == null;
            return GestureDetector(
              onTap: () => setState(() => _selectedYear = null),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.goldGradient : null,
                  color: isSelected ? null : AppColors.darkInk,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : AppColors.gold.withValues(alpha: 0.12),
                  ),
                ),
                child: Text(
                  'Tất cả',
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFF070710)
                        : Colors.white60,
                  ),
                ),
              ),
            );
          }

          final year = years[index - 1];
          final isSelected = _selectedYear == year;
          return GestureDetector(
            onTap: () => setState(() => _selectedYear = year),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.goldGradient : null,
                color: isSelected ? null : AppColors.darkInk,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : AppColors.gold.withValues(alpha: 0.12),
                ),
              ),
              child: Text(
                year,
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color:
                      isSelected ? const Color(0xFF070710) : Colors.white60,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildApplyButton() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: AppColors.gold.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: _applyFilters,
                child: Center(
                  child: Text(
                    'Áp dụng',
                    style: GoogleFonts.dmSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF070710),
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _applyFilters() {
    final notifier = ref.read(discoverFilterProvider.notifier);
    notifier.setCategorySlug(_selectedCategorySlug);
    notifier.setCountrySlug(_selectedCountrySlug);
    notifier.setYear(_selectedYear);
    notifier.setSort(_sortField, _sortType);
    Navigator.of(context).pop();
  }

  void _resetFilters() {
    setState(() {
      _selectedCategorySlug = null;
      _selectedCountrySlug = null;
      _selectedYear = null;
      _sortField = 'modified.time';
      _sortType = 'desc';
    });
  }
}

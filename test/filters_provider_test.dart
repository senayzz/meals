import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/provider/filters_provider.dart';

void main() {
  late ProviderContainer container;

  setUp(() => container = ProviderContainer());
  tearDown(() => container.dispose());

  void enable(Filter filter) {
    container.read(filtersProvider.notifier).setFilter(filter, true);
  }

  List<String> visibleTitles() =>
      container.read(filteredMealsProvider).map((meal) => meal.title).toList();

  test('shows every meal when no filter is active', () {
    expect(visibleTitles(), hasLength(dummyMeals.length));
  });

  test('vegan filter only keeps vegan meals', () {
    enable(Filter.vegan);

    expect(visibleTitles(), [
      'Spaghetti with Tomato Sauce',
      'Asparagus Salad with Cherry Tomatoes',
    ]);
  });

  test('active filters are combined', () {
    enable(Filter.vegan);
    enable(Filter.glutenFree);

    expect(visibleTitles(), ['Asparagus Salad with Cherry Tomatoes']);
  });

  test('turning a filter off restores the full list', () {
    enable(Filter.vegan);
    container.read(filtersProvider.notifier).setFilter(Filter.vegan, false);

    expect(visibleTitles(), hasLength(dummyMeals.length));
  });

  test('vegetarian filter hides meals with fish or gelatine', () {
    enable(Filter.vegetarian);

    expect(visibleTitles(), isNot(contains('Salad with Smoked Salmon')));
    expect(visibleTitles(), isNot(contains('Delicious Orange Mousse')));
  });

  test('gluten-free filter hides meals made with flour', () {
    enable(Filter.glutenFree);

    expect(visibleTitles(), isNot(contains('Pancakes')));
    expect(visibleTitles(), isNot(contains('Chocolate Souffle')));
  });
}

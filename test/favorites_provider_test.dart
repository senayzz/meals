import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/provider/favorites_provider.dart';

void main() {
  late ProviderContainer container;
  final meal = dummyMeals.first;

  setUp(() => container = ProviderContainer());
  tearDown(() => container.dispose());

  bool toggle() => container
      .read(favoriteMealsProvider.notifier)
      .toggleMealFavoriteStatus(meal);

  test('starts empty', () {
    expect(container.read(favoriteMealsProvider), isEmpty);
  });

  test('adds a meal and reports it as added', () {
    expect(toggle(), isTrue);
    expect(container.read(favoriteMealsProvider), [meal]);
  });

  test('removes a meal that is already a favorite', () {
    toggle();

    expect(toggle(), isFalse);
    expect(container.read(favoriteMealsProvider), isEmpty);
  });
}

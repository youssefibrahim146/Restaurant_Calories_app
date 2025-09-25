import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum RestaurantType {
  @JsonValue('LUXURY')
  luxury,
  @JsonValue('FAST_FOOD')
  fastFood,
  @JsonValue('COFFEE_SHOP')
  coffeeShop,
}

extension RestaurantTypeJson on RestaurantType {
  String toJson() {
    switch (this) {
      case RestaurantType.luxury:
        return 'LUXURY';
      case RestaurantType.fastFood:
        return 'FAST_FOOD';
      case RestaurantType.coffeeShop:
        return 'COFFEE_SHOP';
    }
  }
}
// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'match_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MatchState {

 List<String> get mealTypes; List<String> get customizations; RangeValues get calories; RangeValues get price; List<Meal>? get meals; bool get isLoading; String? get error;
/// Create a copy of MatchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatchStateCopyWith<MatchState> get copyWith => _$MatchStateCopyWithImpl<MatchState>(this as MatchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MatchState&&const DeepCollectionEquality().equals(other.mealTypes, mealTypes)&&const DeepCollectionEquality().equals(other.customizations, customizations)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.price, price) || other.price == price)&&const DeepCollectionEquality().equals(other.meals, meals)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(mealTypes),const DeepCollectionEquality().hash(customizations),calories,price,const DeepCollectionEquality().hash(meals),isLoading,error);

@override
String toString() {
  return 'MatchState(mealTypes: $mealTypes, customizations: $customizations, calories: $calories, price: $price, meals: $meals, isLoading: $isLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class $MatchStateCopyWith<$Res>  {
  factory $MatchStateCopyWith(MatchState value, $Res Function(MatchState) _then) = _$MatchStateCopyWithImpl;
@useResult
$Res call({
 List<String> mealTypes, List<String> customizations, RangeValues calories, RangeValues price, List<Meal>? meals, bool isLoading, String? error
});




}
/// @nodoc
class _$MatchStateCopyWithImpl<$Res>
    implements $MatchStateCopyWith<$Res> {
  _$MatchStateCopyWithImpl(this._self, this._then);

  final MatchState _self;
  final $Res Function(MatchState) _then;

/// Create a copy of MatchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mealTypes = null,Object? customizations = null,Object? calories = null,Object? price = null,Object? meals = freezed,Object? isLoading = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
mealTypes: null == mealTypes ? _self.mealTypes : mealTypes // ignore: cast_nullable_to_non_nullable
as List<String>,customizations: null == customizations ? _self.customizations : customizations // ignore: cast_nullable_to_non_nullable
as List<String>,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as RangeValues,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as RangeValues,meals: freezed == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as List<Meal>?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MatchState].
extension MatchStatePatterns on MatchState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MatchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MatchState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MatchState value)  $default,){
final _that = this;
switch (_that) {
case _MatchState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MatchState value)?  $default,){
final _that = this;
switch (_that) {
case _MatchState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> mealTypes,  List<String> customizations,  RangeValues calories,  RangeValues price,  List<Meal>? meals,  bool isLoading,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MatchState() when $default != null:
return $default(_that.mealTypes,_that.customizations,_that.calories,_that.price,_that.meals,_that.isLoading,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> mealTypes,  List<String> customizations,  RangeValues calories,  RangeValues price,  List<Meal>? meals,  bool isLoading,  String? error)  $default,) {final _that = this;
switch (_that) {
case _MatchState():
return $default(_that.mealTypes,_that.customizations,_that.calories,_that.price,_that.meals,_that.isLoading,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> mealTypes,  List<String> customizations,  RangeValues calories,  RangeValues price,  List<Meal>? meals,  bool isLoading,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _MatchState() when $default != null:
return $default(_that.mealTypes,_that.customizations,_that.calories,_that.price,_that.meals,_that.isLoading,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _MatchState implements MatchState {
  const _MatchState({required final  List<String> mealTypes, required final  List<String> customizations, required this.calories, required this.price, final  List<Meal>? meals, this.isLoading = false, this.error}): _mealTypes = mealTypes,_customizations = customizations,_meals = meals;
  

 final  List<String> _mealTypes;
@override List<String> get mealTypes {
  if (_mealTypes is EqualUnmodifiableListView) return _mealTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mealTypes);
}

 final  List<String> _customizations;
@override List<String> get customizations {
  if (_customizations is EqualUnmodifiableListView) return _customizations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customizations);
}

@override final  RangeValues calories;
@override final  RangeValues price;
 final  List<Meal>? _meals;
@override List<Meal>? get meals {
  final value = _meals;
  if (value == null) return null;
  if (_meals is EqualUnmodifiableListView) return _meals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  bool isLoading;
@override final  String? error;

/// Create a copy of MatchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MatchStateCopyWith<_MatchState> get copyWith => __$MatchStateCopyWithImpl<_MatchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MatchState&&const DeepCollectionEquality().equals(other._mealTypes, _mealTypes)&&const DeepCollectionEquality().equals(other._customizations, _customizations)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.price, price) || other.price == price)&&const DeepCollectionEquality().equals(other._meals, _meals)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_mealTypes),const DeepCollectionEquality().hash(_customizations),calories,price,const DeepCollectionEquality().hash(_meals),isLoading,error);

@override
String toString() {
  return 'MatchState(mealTypes: $mealTypes, customizations: $customizations, calories: $calories, price: $price, meals: $meals, isLoading: $isLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MatchStateCopyWith<$Res> implements $MatchStateCopyWith<$Res> {
  factory _$MatchStateCopyWith(_MatchState value, $Res Function(_MatchState) _then) = __$MatchStateCopyWithImpl;
@override @useResult
$Res call({
 List<String> mealTypes, List<String> customizations, RangeValues calories, RangeValues price, List<Meal>? meals, bool isLoading, String? error
});




}
/// @nodoc
class __$MatchStateCopyWithImpl<$Res>
    implements _$MatchStateCopyWith<$Res> {
  __$MatchStateCopyWithImpl(this._self, this._then);

  final _MatchState _self;
  final $Res Function(_MatchState) _then;

/// Create a copy of MatchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mealTypes = null,Object? customizations = null,Object? calories = null,Object? price = null,Object? meals = freezed,Object? isLoading = null,Object? error = freezed,}) {
  return _then(_MatchState(
mealTypes: null == mealTypes ? _self._mealTypes : mealTypes // ignore: cast_nullable_to_non_nullable
as List<String>,customizations: null == customizations ? _self._customizations : customizations // ignore: cast_nullable_to_non_nullable
as List<String>,calories: null == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as RangeValues,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as RangeValues,meals: freezed == meals ? _self._meals : meals // ignore: cast_nullable_to_non_nullable
as List<Meal>?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

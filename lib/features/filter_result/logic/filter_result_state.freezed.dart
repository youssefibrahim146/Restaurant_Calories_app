// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filter_result_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FilterResultState {

 Set<String> get selectedCategories; List<Meal> get filteredMeals;
/// Create a copy of FilterResultState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterResultStateCopyWith<FilterResultState> get copyWith => _$FilterResultStateCopyWithImpl<FilterResultState>(this as FilterResultState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterResultState&&const DeepCollectionEquality().equals(other.selectedCategories, selectedCategories)&&const DeepCollectionEquality().equals(other.filteredMeals, filteredMeals));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(selectedCategories),const DeepCollectionEquality().hash(filteredMeals));

@override
String toString() {
  return 'FilterResultState(selectedCategories: $selectedCategories, filteredMeals: $filteredMeals)';
}


}

/// @nodoc
abstract mixin class $FilterResultStateCopyWith<$Res>  {
  factory $FilterResultStateCopyWith(FilterResultState value, $Res Function(FilterResultState) _then) = _$FilterResultStateCopyWithImpl;
@useResult
$Res call({
 Set<String> selectedCategories, List<Meal> filteredMeals
});




}
/// @nodoc
class _$FilterResultStateCopyWithImpl<$Res>
    implements $FilterResultStateCopyWith<$Res> {
  _$FilterResultStateCopyWithImpl(this._self, this._then);

  final FilterResultState _self;
  final $Res Function(FilterResultState) _then;

/// Create a copy of FilterResultState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedCategories = null,Object? filteredMeals = null,}) {
  return _then(_self.copyWith(
selectedCategories: null == selectedCategories ? _self.selectedCategories : selectedCategories // ignore: cast_nullable_to_non_nullable
as Set<String>,filteredMeals: null == filteredMeals ? _self.filteredMeals : filteredMeals // ignore: cast_nullable_to_non_nullable
as List<Meal>,
  ));
}

}


/// Adds pattern-matching-related methods to [FilterResultState].
extension FilterResultStatePatterns on FilterResultState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilterResultState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilterResultState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilterResultState value)  $default,){
final _that = this;
switch (_that) {
case _FilterResultState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilterResultState value)?  $default,){
final _that = this;
switch (_that) {
case _FilterResultState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<String> selectedCategories,  List<Meal> filteredMeals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilterResultState() when $default != null:
return $default(_that.selectedCategories,_that.filteredMeals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<String> selectedCategories,  List<Meal> filteredMeals)  $default,) {final _that = this;
switch (_that) {
case _FilterResultState():
return $default(_that.selectedCategories,_that.filteredMeals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<String> selectedCategories,  List<Meal> filteredMeals)?  $default,) {final _that = this;
switch (_that) {
case _FilterResultState() when $default != null:
return $default(_that.selectedCategories,_that.filteredMeals);case _:
  return null;

}
}

}

/// @nodoc


class _FilterResultState implements FilterResultState {
  const _FilterResultState({required final  Set<String> selectedCategories, required final  List<Meal> filteredMeals}): _selectedCategories = selectedCategories,_filteredMeals = filteredMeals;
  

 final  Set<String> _selectedCategories;
@override Set<String> get selectedCategories {
  if (_selectedCategories is EqualUnmodifiableSetView) return _selectedCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedCategories);
}

 final  List<Meal> _filteredMeals;
@override List<Meal> get filteredMeals {
  if (_filteredMeals is EqualUnmodifiableListView) return _filteredMeals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredMeals);
}


/// Create a copy of FilterResultState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilterResultStateCopyWith<_FilterResultState> get copyWith => __$FilterResultStateCopyWithImpl<_FilterResultState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilterResultState&&const DeepCollectionEquality().equals(other._selectedCategories, _selectedCategories)&&const DeepCollectionEquality().equals(other._filteredMeals, _filteredMeals));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_selectedCategories),const DeepCollectionEquality().hash(_filteredMeals));

@override
String toString() {
  return 'FilterResultState(selectedCategories: $selectedCategories, filteredMeals: $filteredMeals)';
}


}

/// @nodoc
abstract mixin class _$FilterResultStateCopyWith<$Res> implements $FilterResultStateCopyWith<$Res> {
  factory _$FilterResultStateCopyWith(_FilterResultState value, $Res Function(_FilterResultState) _then) = __$FilterResultStateCopyWithImpl;
@override @useResult
$Res call({
 Set<String> selectedCategories, List<Meal> filteredMeals
});




}
/// @nodoc
class __$FilterResultStateCopyWithImpl<$Res>
    implements _$FilterResultStateCopyWith<$Res> {
  __$FilterResultStateCopyWithImpl(this._self, this._then);

  final _FilterResultState _self;
  final $Res Function(_FilterResultState) _then;

/// Create a copy of FilterResultState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedCategories = null,Object? filteredMeals = null,}) {
  return _then(_FilterResultState(
selectedCategories: null == selectedCategories ? _self._selectedCategories : selectedCategories // ignore: cast_nullable_to_non_nullable
as Set<String>,filteredMeals: null == filteredMeals ? _self._filteredMeals : filteredMeals // ignore: cast_nullable_to_non_nullable
as List<Meal>,
  ));
}


}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nearby_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NearbyState {

 bool get showLocationButton; PointAnnotation? get lastMarker; PointAnnotation? get defaultMarker;
/// Create a copy of NearbyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NearbyStateCopyWith<NearbyState> get copyWith => _$NearbyStateCopyWithImpl<NearbyState>(this as NearbyState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NearbyState&&(identical(other.showLocationButton, showLocationButton) || other.showLocationButton == showLocationButton)&&(identical(other.lastMarker, lastMarker) || other.lastMarker == lastMarker)&&(identical(other.defaultMarker, defaultMarker) || other.defaultMarker == defaultMarker));
}


@override
int get hashCode => Object.hash(runtimeType,showLocationButton,lastMarker,defaultMarker);

@override
String toString() {
  return 'NearbyState(showLocationButton: $showLocationButton, lastMarker: $lastMarker, defaultMarker: $defaultMarker)';
}


}

/// @nodoc
abstract mixin class $NearbyStateCopyWith<$Res>  {
  factory $NearbyStateCopyWith(NearbyState value, $Res Function(NearbyState) _then) = _$NearbyStateCopyWithImpl;
@useResult
$Res call({
 bool showLocationButton, PointAnnotation? lastMarker, PointAnnotation? defaultMarker
});




}
/// @nodoc
class _$NearbyStateCopyWithImpl<$Res>
    implements $NearbyStateCopyWith<$Res> {
  _$NearbyStateCopyWithImpl(this._self, this._then);

  final NearbyState _self;
  final $Res Function(NearbyState) _then;

/// Create a copy of NearbyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? showLocationButton = null,Object? lastMarker = freezed,Object? defaultMarker = freezed,}) {
  return _then(_self.copyWith(
showLocationButton: null == showLocationButton ? _self.showLocationButton : showLocationButton // ignore: cast_nullable_to_non_nullable
as bool,lastMarker: freezed == lastMarker ? _self.lastMarker : lastMarker // ignore: cast_nullable_to_non_nullable
as PointAnnotation?,defaultMarker: freezed == defaultMarker ? _self.defaultMarker : defaultMarker // ignore: cast_nullable_to_non_nullable
as PointAnnotation?,
  ));
}

}


/// Adds pattern-matching-related methods to [NearbyState].
extension NearbyStatePatterns on NearbyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NearbyState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NearbyState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NearbyState value)  $default,){
final _that = this;
switch (_that) {
case _NearbyState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NearbyState value)?  $default,){
final _that = this;
switch (_that) {
case _NearbyState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool showLocationButton,  PointAnnotation? lastMarker,  PointAnnotation? defaultMarker)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NearbyState() when $default != null:
return $default(_that.showLocationButton,_that.lastMarker,_that.defaultMarker);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool showLocationButton,  PointAnnotation? lastMarker,  PointAnnotation? defaultMarker)  $default,) {final _that = this;
switch (_that) {
case _NearbyState():
return $default(_that.showLocationButton,_that.lastMarker,_that.defaultMarker);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool showLocationButton,  PointAnnotation? lastMarker,  PointAnnotation? defaultMarker)?  $default,) {final _that = this;
switch (_that) {
case _NearbyState() when $default != null:
return $default(_that.showLocationButton,_that.lastMarker,_that.defaultMarker);case _:
  return null;

}
}

}

/// @nodoc


class _NearbyState implements NearbyState {
  const _NearbyState({this.showLocationButton = true, this.lastMarker, this.defaultMarker});
  

@override@JsonKey() final  bool showLocationButton;
@override final  PointAnnotation? lastMarker;
@override final  PointAnnotation? defaultMarker;

/// Create a copy of NearbyState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NearbyStateCopyWith<_NearbyState> get copyWith => __$NearbyStateCopyWithImpl<_NearbyState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NearbyState&&(identical(other.showLocationButton, showLocationButton) || other.showLocationButton == showLocationButton)&&(identical(other.lastMarker, lastMarker) || other.lastMarker == lastMarker)&&(identical(other.defaultMarker, defaultMarker) || other.defaultMarker == defaultMarker));
}


@override
int get hashCode => Object.hash(runtimeType,showLocationButton,lastMarker,defaultMarker);

@override
String toString() {
  return 'NearbyState(showLocationButton: $showLocationButton, lastMarker: $lastMarker, defaultMarker: $defaultMarker)';
}


}

/// @nodoc
abstract mixin class _$NearbyStateCopyWith<$Res> implements $NearbyStateCopyWith<$Res> {
  factory _$NearbyStateCopyWith(_NearbyState value, $Res Function(_NearbyState) _then) = __$NearbyStateCopyWithImpl;
@override @useResult
$Res call({
 bool showLocationButton, PointAnnotation? lastMarker, PointAnnotation? defaultMarker
});




}
/// @nodoc
class __$NearbyStateCopyWithImpl<$Res>
    implements _$NearbyStateCopyWith<$Res> {
  __$NearbyStateCopyWithImpl(this._self, this._then);

  final _NearbyState _self;
  final $Res Function(_NearbyState) _then;

/// Create a copy of NearbyState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? showLocationButton = null,Object? lastMarker = freezed,Object? defaultMarker = freezed,}) {
  return _then(_NearbyState(
showLocationButton: null == showLocationButton ? _self.showLocationButton : showLocationButton // ignore: cast_nullable_to_non_nullable
as bool,lastMarker: freezed == lastMarker ? _self.lastMarker : lastMarker // ignore: cast_nullable_to_non_nullable
as PointAnnotation?,defaultMarker: freezed == defaultMarker ? _self.defaultMarker : defaultMarker // ignore: cast_nullable_to_non_nullable
as PointAnnotation?,
  ));
}


}

// dart format on

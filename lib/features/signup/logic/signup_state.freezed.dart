// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signup_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignupState<T> {

 bool get agree;
/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupStateCopyWith<T, SignupState<T>> get copyWith => _$SignupStateCopyWithImpl<T, SignupState<T>>(this as SignupState<T>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupState<T>&&(identical(other.agree, agree) || other.agree == agree));
}


@override
int get hashCode => Object.hash(runtimeType,agree);

@override
String toString() {
  return 'SignupState<$T>(agree: $agree)';
}


}

/// @nodoc
abstract mixin class $SignupStateCopyWith<T,$Res>  {
  factory $SignupStateCopyWith(SignupState<T> value, $Res Function(SignupState<T>) _then) = _$SignupStateCopyWithImpl;
@useResult
$Res call({
 bool agree
});




}
/// @nodoc
class _$SignupStateCopyWithImpl<T,$Res>
    implements $SignupStateCopyWith<T, $Res> {
  _$SignupStateCopyWithImpl(this._self, this._then);

  final SignupState<T> _self;
  final $Res Function(SignupState<T>) _then;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? agree = null,}) {
  return _then(_self.copyWith(
agree: null == agree ? _self.agree : agree // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SignupState].
extension SignupStatePatterns<T> on SignupState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial<T> value)?  initial,TResult Function( Loading<T> value)?  loading,TResult Function( Loaded<T> value)?  loaded,TResult Function( Error<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial<T> value)  initial,required TResult Function( Loading<T> value)  loading,required TResult Function( Loaded<T> value)  loaded,required TResult Function( Error<T> value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial<T> value)?  initial,TResult? Function( Loading<T> value)?  loading,TResult? Function( Loaded<T> value)?  loaded,TResult? Function( Error<T> value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool agree)?  initial,TResult Function( bool agree)?  loading,TResult Function( bool agree)?  loaded,TResult Function( String message,  bool agree)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.agree);case Loading() when loading != null:
return loading(_that.agree);case Loaded() when loaded != null:
return loaded(_that.agree);case Error() when error != null:
return error(_that.message,_that.agree);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool agree)  initial,required TResult Function( bool agree)  loading,required TResult Function( bool agree)  loaded,required TResult Function( String message,  bool agree)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.agree);case Loading():
return loading(_that.agree);case Loaded():
return loaded(_that.agree);case Error():
return error(_that.message,_that.agree);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool agree)?  initial,TResult? Function( bool agree)?  loading,TResult? Function( bool agree)?  loaded,TResult? Function( String message,  bool agree)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.agree);case Loading() when loading != null:
return loading(_that.agree);case Loaded() when loaded != null:
return loaded(_that.agree);case Error() when error != null:
return error(_that.message,_that.agree);case _:
  return null;

}
}

}

/// @nodoc


class _Initial<T> implements SignupState<T> {
  const _Initial({this.agree = false});
  

@override@JsonKey() final  bool agree;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<T, _Initial<T>> get copyWith => __$InitialCopyWithImpl<T, _Initial<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial<T>&&(identical(other.agree, agree) || other.agree == agree));
}


@override
int get hashCode => Object.hash(runtimeType,agree);

@override
String toString() {
  return 'SignupState<$T>.initial(agree: $agree)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<T,$Res> implements $SignupStateCopyWith<T, $Res> {
  factory _$InitialCopyWith(_Initial<T> value, $Res Function(_Initial<T>) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool agree
});




}
/// @nodoc
class __$InitialCopyWithImpl<T,$Res>
    implements _$InitialCopyWith<T, $Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial<T> _self;
  final $Res Function(_Initial<T>) _then;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? agree = null,}) {
  return _then(_Initial<T>(
agree: null == agree ? _self.agree : agree // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class Loading<T> implements SignupState<T> {
  const Loading({this.agree = false});
  

@override@JsonKey() final  bool agree;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingCopyWith<T, Loading<T>> get copyWith => _$LoadingCopyWithImpl<T, Loading<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>&&(identical(other.agree, agree) || other.agree == agree));
}


@override
int get hashCode => Object.hash(runtimeType,agree);

@override
String toString() {
  return 'SignupState<$T>.loading(agree: $agree)';
}


}

/// @nodoc
abstract mixin class $LoadingCopyWith<T,$Res> implements $SignupStateCopyWith<T, $Res> {
  factory $LoadingCopyWith(Loading<T> value, $Res Function(Loading<T>) _then) = _$LoadingCopyWithImpl;
@override @useResult
$Res call({
 bool agree
});




}
/// @nodoc
class _$LoadingCopyWithImpl<T,$Res>
    implements $LoadingCopyWith<T, $Res> {
  _$LoadingCopyWithImpl(this._self, this._then);

  final Loading<T> _self;
  final $Res Function(Loading<T>) _then;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? agree = null,}) {
  return _then(Loading<T>(
agree: null == agree ? _self.agree : agree // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class Loaded<T> implements SignupState<T> {
  const Loaded({this.agree = false});
  

@override@JsonKey() final  bool agree;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<T, Loaded<T>> get copyWith => _$LoadedCopyWithImpl<T, Loaded<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded<T>&&(identical(other.agree, agree) || other.agree == agree));
}


@override
int get hashCode => Object.hash(runtimeType,agree);

@override
String toString() {
  return 'SignupState<$T>.loaded(agree: $agree)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<T,$Res> implements $SignupStateCopyWith<T, $Res> {
  factory $LoadedCopyWith(Loaded<T> value, $Res Function(Loaded<T>) _then) = _$LoadedCopyWithImpl;
@override @useResult
$Res call({
 bool agree
});




}
/// @nodoc
class _$LoadedCopyWithImpl<T,$Res>
    implements $LoadedCopyWith<T, $Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded<T> _self;
  final $Res Function(Loaded<T>) _then;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? agree = null,}) {
  return _then(Loaded<T>(
agree: null == agree ? _self.agree : agree // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class Error<T> implements SignupState<T> {
  const Error(this.message, {this.agree = false});
  

 final  String message;
@override@JsonKey() final  bool agree;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<T, Error<T>> get copyWith => _$ErrorCopyWithImpl<T, Error<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error<T>&&(identical(other.message, message) || other.message == message)&&(identical(other.agree, agree) || other.agree == agree));
}


@override
int get hashCode => Object.hash(runtimeType,message,agree);

@override
String toString() {
  return 'SignupState<$T>.error(message: $message, agree: $agree)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,$Res> implements $SignupStateCopyWith<T, $Res> {
  factory $ErrorCopyWith(Error<T> value, $Res Function(Error<T>) _then) = _$ErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, bool agree
});




}
/// @nodoc
class _$ErrorCopyWithImpl<T,$Res>
    implements $ErrorCopyWith<T, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<T> _self;
  final $Res Function(Error<T>) _then;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? agree = null,}) {
  return _then(Error<T>(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,agree: null == agree ? _self.agree : agree // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

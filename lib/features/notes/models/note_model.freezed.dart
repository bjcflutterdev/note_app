// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Notefilter {

 String get search; NoteSortType get sort; bool? get completed; int? get priority; String? get category;
/// Create a copy of Notefilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotefilterCopyWith<Notefilter> get copyWith => _$NotefilterCopyWithImpl<Notefilter>(this as Notefilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Notefilter&&(identical(other.search, search) || other.search == search)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,search,sort,completed,priority,category);

@override
String toString() {
  return 'Notefilter(search: $search, sort: $sort, completed: $completed, priority: $priority, category: $category)';
}


}

/// @nodoc
abstract mixin class $NotefilterCopyWith<$Res>  {
  factory $NotefilterCopyWith(Notefilter value, $Res Function(Notefilter) _then) = _$NotefilterCopyWithImpl;
@useResult
$Res call({
 String search, NoteSortType sort, bool? completed, int? priority, String? category
});




}
/// @nodoc
class _$NotefilterCopyWithImpl<$Res>
    implements $NotefilterCopyWith<$Res> {
  _$NotefilterCopyWithImpl(this._self, this._then);

  final Notefilter _self;
  final $Res Function(Notefilter) _then;

/// Create a copy of Notefilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? sort = null,Object? completed = freezed,Object? priority = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as NoteSortType,completed: freezed == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool?,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Notefilter].
extension NotefilterPatterns on Notefilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Notefilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Notefilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Notefilter value)  $default,){
final _that = this;
switch (_that) {
case _Notefilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Notefilter value)?  $default,){
final _that = this;
switch (_that) {
case _Notefilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String search,  NoteSortType sort,  bool? completed,  int? priority,  String? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Notefilter() when $default != null:
return $default(_that.search,_that.sort,_that.completed,_that.priority,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String search,  NoteSortType sort,  bool? completed,  int? priority,  String? category)  $default,) {final _that = this;
switch (_that) {
case _Notefilter():
return $default(_that.search,_that.sort,_that.completed,_that.priority,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String search,  NoteSortType sort,  bool? completed,  int? priority,  String? category)?  $default,) {final _that = this;
switch (_that) {
case _Notefilter() when $default != null:
return $default(_that.search,_that.sort,_that.completed,_that.priority,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _Notefilter implements Notefilter {
  const _Notefilter({this.search = '', this.sort = NoteSortType.newest, this.completed, this.priority, this.category});
  

@override@JsonKey() final  String search;
@override@JsonKey() final  NoteSortType sort;
@override final  bool? completed;
@override final  int? priority;
@override final  String? category;

/// Create a copy of Notefilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotefilterCopyWith<_Notefilter> get copyWith => __$NotefilterCopyWithImpl<_Notefilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Notefilter&&(identical(other.search, search) || other.search == search)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,search,sort,completed,priority,category);

@override
String toString() {
  return 'Notefilter(search: $search, sort: $sort, completed: $completed, priority: $priority, category: $category)';
}


}

/// @nodoc
abstract mixin class _$NotefilterCopyWith<$Res> implements $NotefilterCopyWith<$Res> {
  factory _$NotefilterCopyWith(_Notefilter value, $Res Function(_Notefilter) _then) = __$NotefilterCopyWithImpl;
@override @useResult
$Res call({
 String search, NoteSortType sort, bool? completed, int? priority, String? category
});




}
/// @nodoc
class __$NotefilterCopyWithImpl<$Res>
    implements _$NotefilterCopyWith<$Res> {
  __$NotefilterCopyWithImpl(this._self, this._then);

  final _Notefilter _self;
  final $Res Function(_Notefilter) _then;

/// Create a copy of Notefilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? sort = null,Object? completed = freezed,Object? priority = freezed,Object? category = freezed,}) {
  return _then(_Notefilter(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as NoteSortType,completed: freezed == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool?,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

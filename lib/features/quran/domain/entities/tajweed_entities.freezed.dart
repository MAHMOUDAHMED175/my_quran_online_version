// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tajweed_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TajweedResponseEntity {
  List<TajweedVerseEntity> get verses => throw _privateConstructorUsedError;
  TajweedMetaEntity get meta => throw _privateConstructorUsedError;

  /// Create a copy of TajweedResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TajweedResponseEntityCopyWith<TajweedResponseEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TajweedResponseEntityCopyWith<$Res> {
  factory $TajweedResponseEntityCopyWith(
    TajweedResponseEntity value,
    $Res Function(TajweedResponseEntity) then,
  ) = _$TajweedResponseEntityCopyWithImpl<$Res, TajweedResponseEntity>;
  @useResult
  $Res call({List<TajweedVerseEntity> verses, TajweedMetaEntity meta});

  $TajweedMetaEntityCopyWith<$Res> get meta;
}

/// @nodoc
class _$TajweedResponseEntityCopyWithImpl<
  $Res,
  $Val extends TajweedResponseEntity
>
    implements $TajweedResponseEntityCopyWith<$Res> {
  _$TajweedResponseEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TajweedResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? verses = null, Object? meta = null}) {
    return _then(
      _value.copyWith(
            verses: null == verses
                ? _value.verses
                : verses // ignore: cast_nullable_to_non_nullable
                      as List<TajweedVerseEntity>,
            meta: null == meta
                ? _value.meta
                : meta // ignore: cast_nullable_to_non_nullable
                      as TajweedMetaEntity,
          )
          as $Val,
    );
  }

  /// Create a copy of TajweedResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TajweedMetaEntityCopyWith<$Res> get meta {
    return $TajweedMetaEntityCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TajweedResponseEntityImplCopyWith<$Res>
    implements $TajweedResponseEntityCopyWith<$Res> {
  factory _$$TajweedResponseEntityImplCopyWith(
    _$TajweedResponseEntityImpl value,
    $Res Function(_$TajweedResponseEntityImpl) then,
  ) = __$$TajweedResponseEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TajweedVerseEntity> verses, TajweedMetaEntity meta});

  @override
  $TajweedMetaEntityCopyWith<$Res> get meta;
}

/// @nodoc
class __$$TajweedResponseEntityImplCopyWithImpl<$Res>
    extends
        _$TajweedResponseEntityCopyWithImpl<$Res, _$TajweedResponseEntityImpl>
    implements _$$TajweedResponseEntityImplCopyWith<$Res> {
  __$$TajweedResponseEntityImplCopyWithImpl(
    _$TajweedResponseEntityImpl _value,
    $Res Function(_$TajweedResponseEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TajweedResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? verses = null, Object? meta = null}) {
    return _then(
      _$TajweedResponseEntityImpl(
        verses: null == verses
            ? _value._verses
            : verses // ignore: cast_nullable_to_non_nullable
                  as List<TajweedVerseEntity>,
        meta: null == meta
            ? _value.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as TajweedMetaEntity,
      ),
    );
  }
}

/// @nodoc

class _$TajweedResponseEntityImpl implements _TajweedResponseEntity {
  const _$TajweedResponseEntityImpl({
    required final List<TajweedVerseEntity> verses,
    required this.meta,
  }) : _verses = verses;

  final List<TajweedVerseEntity> _verses;
  @override
  List<TajweedVerseEntity> get verses {
    if (_verses is EqualUnmodifiableListView) return _verses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_verses);
  }

  @override
  final TajweedMetaEntity meta;

  @override
  String toString() {
    return 'TajweedResponseEntity(verses: $verses, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TajweedResponseEntityImpl &&
            const DeepCollectionEquality().equals(other._verses, _verses) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_verses),
    meta,
  );

  /// Create a copy of TajweedResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TajweedResponseEntityImplCopyWith<_$TajweedResponseEntityImpl>
  get copyWith =>
      __$$TajweedResponseEntityImplCopyWithImpl<_$TajweedResponseEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _TajweedResponseEntity implements TajweedResponseEntity {
  const factory _TajweedResponseEntity({
    required final List<TajweedVerseEntity> verses,
    required final TajweedMetaEntity meta,
  }) = _$TajweedResponseEntityImpl;

  @override
  List<TajweedVerseEntity> get verses;
  @override
  TajweedMetaEntity get meta;

  /// Create a copy of TajweedResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TajweedResponseEntityImplCopyWith<_$TajweedResponseEntityImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$TajweedVerseEntity {
  int get id => throw _privateConstructorUsedError;
  String get verseKey => throw _privateConstructorUsedError;
  String get textUthmaniTajweed => throw _privateConstructorUsedError;

  /// Create a copy of TajweedVerseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TajweedVerseEntityCopyWith<TajweedVerseEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TajweedVerseEntityCopyWith<$Res> {
  factory $TajweedVerseEntityCopyWith(
    TajweedVerseEntity value,
    $Res Function(TajweedVerseEntity) then,
  ) = _$TajweedVerseEntityCopyWithImpl<$Res, TajweedVerseEntity>;
  @useResult
  $Res call({int id, String verseKey, String textUthmaniTajweed});
}

/// @nodoc
class _$TajweedVerseEntityCopyWithImpl<$Res, $Val extends TajweedVerseEntity>
    implements $TajweedVerseEntityCopyWith<$Res> {
  _$TajweedVerseEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TajweedVerseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? verseKey = null,
    Object? textUthmaniTajweed = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            verseKey: null == verseKey
                ? _value.verseKey
                : verseKey // ignore: cast_nullable_to_non_nullable
                      as String,
            textUthmaniTajweed: null == textUthmaniTajweed
                ? _value.textUthmaniTajweed
                : textUthmaniTajweed // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TajweedVerseEntityImplCopyWith<$Res>
    implements $TajweedVerseEntityCopyWith<$Res> {
  factory _$$TajweedVerseEntityImplCopyWith(
    _$TajweedVerseEntityImpl value,
    $Res Function(_$TajweedVerseEntityImpl) then,
  ) = __$$TajweedVerseEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String verseKey, String textUthmaniTajweed});
}

/// @nodoc
class __$$TajweedVerseEntityImplCopyWithImpl<$Res>
    extends _$TajweedVerseEntityCopyWithImpl<$Res, _$TajweedVerseEntityImpl>
    implements _$$TajweedVerseEntityImplCopyWith<$Res> {
  __$$TajweedVerseEntityImplCopyWithImpl(
    _$TajweedVerseEntityImpl _value,
    $Res Function(_$TajweedVerseEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TajweedVerseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? verseKey = null,
    Object? textUthmaniTajweed = null,
  }) {
    return _then(
      _$TajweedVerseEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        verseKey: null == verseKey
            ? _value.verseKey
            : verseKey // ignore: cast_nullable_to_non_nullable
                  as String,
        textUthmaniTajweed: null == textUthmaniTajweed
            ? _value.textUthmaniTajweed
            : textUthmaniTajweed // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$TajweedVerseEntityImpl implements _TajweedVerseEntity {
  const _$TajweedVerseEntityImpl({
    required this.id,
    required this.verseKey,
    required this.textUthmaniTajweed,
  });

  @override
  final int id;
  @override
  final String verseKey;
  @override
  final String textUthmaniTajweed;

  @override
  String toString() {
    return 'TajweedVerseEntity(id: $id, verseKey: $verseKey, textUthmaniTajweed: $textUthmaniTajweed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TajweedVerseEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.verseKey, verseKey) ||
                other.verseKey == verseKey) &&
            (identical(other.textUthmaniTajweed, textUthmaniTajweed) ||
                other.textUthmaniTajweed == textUthmaniTajweed));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, verseKey, textUthmaniTajweed);

  /// Create a copy of TajweedVerseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TajweedVerseEntityImplCopyWith<_$TajweedVerseEntityImpl> get copyWith =>
      __$$TajweedVerseEntityImplCopyWithImpl<_$TajweedVerseEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _TajweedVerseEntity implements TajweedVerseEntity {
  const factory _TajweedVerseEntity({
    required final int id,
    required final String verseKey,
    required final String textUthmaniTajweed,
  }) = _$TajweedVerseEntityImpl;

  @override
  int get id;
  @override
  String get verseKey;
  @override
  String get textUthmaniTajweed;

  /// Create a copy of TajweedVerseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TajweedVerseEntityImplCopyWith<_$TajweedVerseEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$TajweedMetaEntity {
  Map<String, dynamic> get filters => throw _privateConstructorUsedError;

  /// Create a copy of TajweedMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TajweedMetaEntityCopyWith<TajweedMetaEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TajweedMetaEntityCopyWith<$Res> {
  factory $TajweedMetaEntityCopyWith(
    TajweedMetaEntity value,
    $Res Function(TajweedMetaEntity) then,
  ) = _$TajweedMetaEntityCopyWithImpl<$Res, TajweedMetaEntity>;
  @useResult
  $Res call({Map<String, dynamic> filters});
}

/// @nodoc
class _$TajweedMetaEntityCopyWithImpl<$Res, $Val extends TajweedMetaEntity>
    implements $TajweedMetaEntityCopyWith<$Res> {
  _$TajweedMetaEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TajweedMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? filters = null}) {
    return _then(
      _value.copyWith(
            filters: null == filters
                ? _value.filters
                : filters // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TajweedMetaEntityImplCopyWith<$Res>
    implements $TajweedMetaEntityCopyWith<$Res> {
  factory _$$TajweedMetaEntityImplCopyWith(
    _$TajweedMetaEntityImpl value,
    $Res Function(_$TajweedMetaEntityImpl) then,
  ) = __$$TajweedMetaEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, dynamic> filters});
}

/// @nodoc
class __$$TajweedMetaEntityImplCopyWithImpl<$Res>
    extends _$TajweedMetaEntityCopyWithImpl<$Res, _$TajweedMetaEntityImpl>
    implements _$$TajweedMetaEntityImplCopyWith<$Res> {
  __$$TajweedMetaEntityImplCopyWithImpl(
    _$TajweedMetaEntityImpl _value,
    $Res Function(_$TajweedMetaEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TajweedMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? filters = null}) {
    return _then(
      _$TajweedMetaEntityImpl(
        filters: null == filters
            ? _value._filters
            : filters // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc

class _$TajweedMetaEntityImpl implements _TajweedMetaEntity {
  const _$TajweedMetaEntityImpl({required final Map<String, dynamic> filters})
    : _filters = filters;

  final Map<String, dynamic> _filters;
  @override
  Map<String, dynamic> get filters {
    if (_filters is EqualUnmodifiableMapView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_filters);
  }

  @override
  String toString() {
    return 'TajweedMetaEntity(filters: $filters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TajweedMetaEntityImpl &&
            const DeepCollectionEquality().equals(other._filters, _filters));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_filters));

  /// Create a copy of TajweedMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TajweedMetaEntityImplCopyWith<_$TajweedMetaEntityImpl> get copyWith =>
      __$$TajweedMetaEntityImplCopyWithImpl<_$TajweedMetaEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _TajweedMetaEntity implements TajweedMetaEntity {
  const factory _TajweedMetaEntity({
    required final Map<String, dynamic> filters,
  }) = _$TajweedMetaEntityImpl;

  @override
  Map<String, dynamic> get filters;

  /// Create a copy of TajweedMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TajweedMetaEntityImplCopyWith<_$TajweedMetaEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

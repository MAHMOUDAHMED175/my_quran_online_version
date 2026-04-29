// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_quran_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SearchQuranEntity {
  List<SearchAyahEntity> get results => throw _privateConstructorUsedError;

  /// Create a copy of SearchQuranEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchQuranEntityCopyWith<SearchQuranEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchQuranEntityCopyWith<$Res> {
  factory $SearchQuranEntityCopyWith(
    SearchQuranEntity value,
    $Res Function(SearchQuranEntity) then,
  ) = _$SearchQuranEntityCopyWithImpl<$Res, SearchQuranEntity>;
  @useResult
  $Res call({List<SearchAyahEntity> results});
}

/// @nodoc
class _$SearchQuranEntityCopyWithImpl<$Res, $Val extends SearchQuranEntity>
    implements $SearchQuranEntityCopyWith<$Res> {
  _$SearchQuranEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchQuranEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? results = null}) {
    return _then(
      _value.copyWith(
            results: null == results
                ? _value.results
                : results // ignore: cast_nullable_to_non_nullable
                      as List<SearchAyahEntity>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SearchQuranEntityImplCopyWith<$Res>
    implements $SearchQuranEntityCopyWith<$Res> {
  factory _$$SearchQuranEntityImplCopyWith(
    _$SearchQuranEntityImpl value,
    $Res Function(_$SearchQuranEntityImpl) then,
  ) = __$$SearchQuranEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SearchAyahEntity> results});
}

/// @nodoc
class __$$SearchQuranEntityImplCopyWithImpl<$Res>
    extends _$SearchQuranEntityCopyWithImpl<$Res, _$SearchQuranEntityImpl>
    implements _$$SearchQuranEntityImplCopyWith<$Res> {
  __$$SearchQuranEntityImplCopyWithImpl(
    _$SearchQuranEntityImpl _value,
    $Res Function(_$SearchQuranEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchQuranEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? results = null}) {
    return _then(
      _$SearchQuranEntityImpl(
        results: null == results
            ? _value._results
            : results // ignore: cast_nullable_to_non_nullable
                  as List<SearchAyahEntity>,
      ),
    );
  }
}

/// @nodoc

class _$SearchQuranEntityImpl implements _SearchQuranEntity {
  const _$SearchQuranEntityImpl({required final List<SearchAyahEntity> results})
    : _results = results;

  final List<SearchAyahEntity> _results;
  @override
  List<SearchAyahEntity> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'SearchQuranEntity(results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchQuranEntityImpl &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_results));

  /// Create a copy of SearchQuranEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchQuranEntityImplCopyWith<_$SearchQuranEntityImpl> get copyWith =>
      __$$SearchQuranEntityImplCopyWithImpl<_$SearchQuranEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _SearchQuranEntity implements SearchQuranEntity {
  const factory _SearchQuranEntity({
    required final List<SearchAyahEntity> results,
  }) = _$SearchQuranEntityImpl;

  @override
  List<SearchAyahEntity> get results;

  /// Create a copy of SearchQuranEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchQuranEntityImplCopyWith<_$SearchQuranEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$SearchAyahEntity {
  String get ayahText => throw _privateConstructorUsedError;
  String get surahName => throw _privateConstructorUsedError;
  int get ayahNumber => throw _privateConstructorUsedError;
  String get tafsirText => throw _privateConstructorUsedError;
  int get surahIndex => throw _privateConstructorUsedError;
  int get ayahIndex => throw _privateConstructorUsedError;

  /// Create a copy of SearchAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchAyahEntityCopyWith<SearchAyahEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchAyahEntityCopyWith<$Res> {
  factory $SearchAyahEntityCopyWith(
    SearchAyahEntity value,
    $Res Function(SearchAyahEntity) then,
  ) = _$SearchAyahEntityCopyWithImpl<$Res, SearchAyahEntity>;
  @useResult
  $Res call({
    String ayahText,
    String surahName,
    int ayahNumber,
    String tafsirText,
    int surahIndex,
    int ayahIndex,
  });
}

/// @nodoc
class _$SearchAyahEntityCopyWithImpl<$Res, $Val extends SearchAyahEntity>
    implements $SearchAyahEntityCopyWith<$Res> {
  _$SearchAyahEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ayahText = null,
    Object? surahName = null,
    Object? ayahNumber = null,
    Object? tafsirText = null,
    Object? surahIndex = null,
    Object? ayahIndex = null,
  }) {
    return _then(
      _value.copyWith(
            ayahText: null == ayahText
                ? _value.ayahText
                : ayahText // ignore: cast_nullable_to_non_nullable
                      as String,
            surahName: null == surahName
                ? _value.surahName
                : surahName // ignore: cast_nullable_to_non_nullable
                      as String,
            ayahNumber: null == ayahNumber
                ? _value.ayahNumber
                : ayahNumber // ignore: cast_nullable_to_non_nullable
                      as int,
            tafsirText: null == tafsirText
                ? _value.tafsirText
                : tafsirText // ignore: cast_nullable_to_non_nullable
                      as String,
            surahIndex: null == surahIndex
                ? _value.surahIndex
                : surahIndex // ignore: cast_nullable_to_non_nullable
                      as int,
            ayahIndex: null == ayahIndex
                ? _value.ayahIndex
                : ayahIndex // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SearchAyahEntityImplCopyWith<$Res>
    implements $SearchAyahEntityCopyWith<$Res> {
  factory _$$SearchAyahEntityImplCopyWith(
    _$SearchAyahEntityImpl value,
    $Res Function(_$SearchAyahEntityImpl) then,
  ) = __$$SearchAyahEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String ayahText,
    String surahName,
    int ayahNumber,
    String tafsirText,
    int surahIndex,
    int ayahIndex,
  });
}

/// @nodoc
class __$$SearchAyahEntityImplCopyWithImpl<$Res>
    extends _$SearchAyahEntityCopyWithImpl<$Res, _$SearchAyahEntityImpl>
    implements _$$SearchAyahEntityImplCopyWith<$Res> {
  __$$SearchAyahEntityImplCopyWithImpl(
    _$SearchAyahEntityImpl _value,
    $Res Function(_$SearchAyahEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ayahText = null,
    Object? surahName = null,
    Object? ayahNumber = null,
    Object? tafsirText = null,
    Object? surahIndex = null,
    Object? ayahIndex = null,
  }) {
    return _then(
      _$SearchAyahEntityImpl(
        ayahText: null == ayahText
            ? _value.ayahText
            : ayahText // ignore: cast_nullable_to_non_nullable
                  as String,
        surahName: null == surahName
            ? _value.surahName
            : surahName // ignore: cast_nullable_to_non_nullable
                  as String,
        ayahNumber: null == ayahNumber
            ? _value.ayahNumber
            : ayahNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        tafsirText: null == tafsirText
            ? _value.tafsirText
            : tafsirText // ignore: cast_nullable_to_non_nullable
                  as String,
        surahIndex: null == surahIndex
            ? _value.surahIndex
            : surahIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        ayahIndex: null == ayahIndex
            ? _value.ayahIndex
            : ayahIndex // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$SearchAyahEntityImpl implements _SearchAyahEntity {
  const _$SearchAyahEntityImpl({
    required this.ayahText,
    required this.surahName,
    required this.ayahNumber,
    required this.tafsirText,
    required this.surahIndex,
    required this.ayahIndex,
  });

  @override
  final String ayahText;
  @override
  final String surahName;
  @override
  final int ayahNumber;
  @override
  final String tafsirText;
  @override
  final int surahIndex;
  @override
  final int ayahIndex;

  @override
  String toString() {
    return 'SearchAyahEntity(ayahText: $ayahText, surahName: $surahName, ayahNumber: $ayahNumber, tafsirText: $tafsirText, surahIndex: $surahIndex, ayahIndex: $ayahIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchAyahEntityImpl &&
            (identical(other.ayahText, ayahText) ||
                other.ayahText == ayahText) &&
            (identical(other.surahName, surahName) ||
                other.surahName == surahName) &&
            (identical(other.ayahNumber, ayahNumber) ||
                other.ayahNumber == ayahNumber) &&
            (identical(other.tafsirText, tafsirText) ||
                other.tafsirText == tafsirText) &&
            (identical(other.surahIndex, surahIndex) ||
                other.surahIndex == surahIndex) &&
            (identical(other.ayahIndex, ayahIndex) ||
                other.ayahIndex == ayahIndex));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    ayahText,
    surahName,
    ayahNumber,
    tafsirText,
    surahIndex,
    ayahIndex,
  );

  /// Create a copy of SearchAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchAyahEntityImplCopyWith<_$SearchAyahEntityImpl> get copyWith =>
      __$$SearchAyahEntityImplCopyWithImpl<_$SearchAyahEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _SearchAyahEntity implements SearchAyahEntity {
  const factory _SearchAyahEntity({
    required final String ayahText,
    required final String surahName,
    required final int ayahNumber,
    required final String tafsirText,
    required final int surahIndex,
    required final int ayahIndex,
  }) = _$SearchAyahEntityImpl;

  @override
  String get ayahText;
  @override
  String get surahName;
  @override
  int get ayahNumber;
  @override
  String get tafsirText;
  @override
  int get surahIndex;
  @override
  int get ayahIndex;

  /// Create a copy of SearchAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchAyahEntityImplCopyWith<_$SearchAyahEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

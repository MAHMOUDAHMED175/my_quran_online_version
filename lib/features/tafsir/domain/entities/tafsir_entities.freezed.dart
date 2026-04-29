// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tafsir_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SurahTafsirEntity {
  List<TafsirAyahEntity> get ayahs => throw _privateConstructorUsedError;

  /// Create a copy of SurahTafsirEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SurahTafsirEntityCopyWith<SurahTafsirEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SurahTafsirEntityCopyWith<$Res> {
  factory $SurahTafsirEntityCopyWith(
    SurahTafsirEntity value,
    $Res Function(SurahTafsirEntity) then,
  ) = _$SurahTafsirEntityCopyWithImpl<$Res, SurahTafsirEntity>;
  @useResult
  $Res call({List<TafsirAyahEntity> ayahs});
}

/// @nodoc
class _$SurahTafsirEntityCopyWithImpl<$Res, $Val extends SurahTafsirEntity>
    implements $SurahTafsirEntityCopyWith<$Res> {
  _$SurahTafsirEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SurahTafsirEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ayahs = null}) {
    return _then(
      _value.copyWith(
            ayahs: null == ayahs
                ? _value.ayahs
                : ayahs // ignore: cast_nullable_to_non_nullable
                      as List<TafsirAyahEntity>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SurahTafsirEntityImplCopyWith<$Res>
    implements $SurahTafsirEntityCopyWith<$Res> {
  factory _$$SurahTafsirEntityImplCopyWith(
    _$SurahTafsirEntityImpl value,
    $Res Function(_$SurahTafsirEntityImpl) then,
  ) = __$$SurahTafsirEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TafsirAyahEntity> ayahs});
}

/// @nodoc
class __$$SurahTafsirEntityImplCopyWithImpl<$Res>
    extends _$SurahTafsirEntityCopyWithImpl<$Res, _$SurahTafsirEntityImpl>
    implements _$$SurahTafsirEntityImplCopyWith<$Res> {
  __$$SurahTafsirEntityImplCopyWithImpl(
    _$SurahTafsirEntityImpl _value,
    $Res Function(_$SurahTafsirEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SurahTafsirEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ayahs = null}) {
    return _then(
      _$SurahTafsirEntityImpl(
        ayahs: null == ayahs
            ? _value._ayahs
            : ayahs // ignore: cast_nullable_to_non_nullable
                  as List<TafsirAyahEntity>,
      ),
    );
  }
}

/// @nodoc

class _$SurahTafsirEntityImpl implements _SurahTafsirEntity {
  const _$SurahTafsirEntityImpl({required final List<TafsirAyahEntity> ayahs})
    : _ayahs = ayahs;

  final List<TafsirAyahEntity> _ayahs;
  @override
  List<TafsirAyahEntity> get ayahs {
    if (_ayahs is EqualUnmodifiableListView) return _ayahs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ayahs);
  }

  @override
  String toString() {
    return 'SurahTafsirEntity(ayahs: $ayahs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SurahTafsirEntityImpl &&
            const DeepCollectionEquality().equals(other._ayahs, _ayahs));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_ayahs));

  /// Create a copy of SurahTafsirEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SurahTafsirEntityImplCopyWith<_$SurahTafsirEntityImpl> get copyWith =>
      __$$SurahTafsirEntityImplCopyWithImpl<_$SurahTafsirEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _SurahTafsirEntity implements SurahTafsirEntity {
  const factory _SurahTafsirEntity({
    required final List<TafsirAyahEntity> ayahs,
  }) = _$SurahTafsirEntityImpl;

  @override
  List<TafsirAyahEntity> get ayahs;

  /// Create a copy of SurahTafsirEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SurahTafsirEntityImplCopyWith<_$SurahTafsirEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$TafsirAyahEntity {
  int get ayah => throw _privateConstructorUsedError;
  int get surah => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;

  /// Create a copy of TafsirAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TafsirAyahEntityCopyWith<TafsirAyahEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TafsirAyahEntityCopyWith<$Res> {
  factory $TafsirAyahEntityCopyWith(
    TafsirAyahEntity value,
    $Res Function(TafsirAyahEntity) then,
  ) = _$TafsirAyahEntityCopyWithImpl<$Res, TafsirAyahEntity>;
  @useResult
  $Res call({int ayah, int surah, String text});
}

/// @nodoc
class _$TafsirAyahEntityCopyWithImpl<$Res, $Val extends TafsirAyahEntity>
    implements $TafsirAyahEntityCopyWith<$Res> {
  _$TafsirAyahEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TafsirAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ayah = null, Object? surah = null, Object? text = null}) {
    return _then(
      _value.copyWith(
            ayah: null == ayah
                ? _value.ayah
                : ayah // ignore: cast_nullable_to_non_nullable
                      as int,
            surah: null == surah
                ? _value.surah
                : surah // ignore: cast_nullable_to_non_nullable
                      as int,
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TafsirAyahEntityImplCopyWith<$Res>
    implements $TafsirAyahEntityCopyWith<$Res> {
  factory _$$TafsirAyahEntityImplCopyWith(
    _$TafsirAyahEntityImpl value,
    $Res Function(_$TafsirAyahEntityImpl) then,
  ) = __$$TafsirAyahEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int ayah, int surah, String text});
}

/// @nodoc
class __$$TafsirAyahEntityImplCopyWithImpl<$Res>
    extends _$TafsirAyahEntityCopyWithImpl<$Res, _$TafsirAyahEntityImpl>
    implements _$$TafsirAyahEntityImplCopyWith<$Res> {
  __$$TafsirAyahEntityImplCopyWithImpl(
    _$TafsirAyahEntityImpl _value,
    $Res Function(_$TafsirAyahEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TafsirAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ayah = null, Object? surah = null, Object? text = null}) {
    return _then(
      _$TafsirAyahEntityImpl(
        ayah: null == ayah
            ? _value.ayah
            : ayah // ignore: cast_nullable_to_non_nullable
                  as int,
        surah: null == surah
            ? _value.surah
            : surah // ignore: cast_nullable_to_non_nullable
                  as int,
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$TafsirAyahEntityImpl implements _TafsirAyahEntity {
  const _$TafsirAyahEntityImpl({
    required this.ayah,
    required this.surah,
    required this.text,
  });

  @override
  final int ayah;
  @override
  final int surah;
  @override
  final String text;

  @override
  String toString() {
    return 'TafsirAyahEntity(ayah: $ayah, surah: $surah, text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TafsirAyahEntityImpl &&
            (identical(other.ayah, ayah) || other.ayah == ayah) &&
            (identical(other.surah, surah) || other.surah == surah) &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(runtimeType, ayah, surah, text);

  /// Create a copy of TafsirAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TafsirAyahEntityImplCopyWith<_$TafsirAyahEntityImpl> get copyWith =>
      __$$TafsirAyahEntityImplCopyWithImpl<_$TafsirAyahEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _TafsirAyahEntity implements TafsirAyahEntity {
  const factory _TafsirAyahEntity({
    required final int ayah,
    required final int surah,
    required final String text,
  }) = _$TafsirAyahEntityImpl;

  @override
  int get ayah;
  @override
  int get surah;
  @override
  String get text;

  /// Create a copy of TafsirAyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TafsirAyahEntityImplCopyWith<_$TafsirAyahEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

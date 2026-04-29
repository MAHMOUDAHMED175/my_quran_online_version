// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tafsir_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SurahTafsirModel _$SurahTafsirModelFromJson(Map<String, dynamic> json) {
  return _SurahTafsirModel.fromJson(json);
}

/// @nodoc
mixin _$SurahTafsirModel {
  List<TafsirAyahModel> get ayahs => throw _privateConstructorUsedError;

  /// Serializes this SurahTafsirModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SurahTafsirModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SurahTafsirModelCopyWith<SurahTafsirModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SurahTafsirModelCopyWith<$Res> {
  factory $SurahTafsirModelCopyWith(
    SurahTafsirModel value,
    $Res Function(SurahTafsirModel) then,
  ) = _$SurahTafsirModelCopyWithImpl<$Res, SurahTafsirModel>;
  @useResult
  $Res call({List<TafsirAyahModel> ayahs});
}

/// @nodoc
class _$SurahTafsirModelCopyWithImpl<$Res, $Val extends SurahTafsirModel>
    implements $SurahTafsirModelCopyWith<$Res> {
  _$SurahTafsirModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SurahTafsirModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ayahs = null}) {
    return _then(
      _value.copyWith(
            ayahs: null == ayahs
                ? _value.ayahs
                : ayahs // ignore: cast_nullable_to_non_nullable
                      as List<TafsirAyahModel>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SurahTafsirModelImplCopyWith<$Res>
    implements $SurahTafsirModelCopyWith<$Res> {
  factory _$$SurahTafsirModelImplCopyWith(
    _$SurahTafsirModelImpl value,
    $Res Function(_$SurahTafsirModelImpl) then,
  ) = __$$SurahTafsirModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TafsirAyahModel> ayahs});
}

/// @nodoc
class __$$SurahTafsirModelImplCopyWithImpl<$Res>
    extends _$SurahTafsirModelCopyWithImpl<$Res, _$SurahTafsirModelImpl>
    implements _$$SurahTafsirModelImplCopyWith<$Res> {
  __$$SurahTafsirModelImplCopyWithImpl(
    _$SurahTafsirModelImpl _value,
    $Res Function(_$SurahTafsirModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SurahTafsirModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ayahs = null}) {
    return _then(
      _$SurahTafsirModelImpl(
        ayahs: null == ayahs
            ? _value._ayahs
            : ayahs // ignore: cast_nullable_to_non_nullable
                  as List<TafsirAyahModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SurahTafsirModelImpl extends _SurahTafsirModel {
  const _$SurahTafsirModelImpl({required final List<TafsirAyahModel> ayahs})
    : _ayahs = ayahs,
      super._();

  factory _$SurahTafsirModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SurahTafsirModelImplFromJson(json);

  final List<TafsirAyahModel> _ayahs;
  @override
  List<TafsirAyahModel> get ayahs {
    if (_ayahs is EqualUnmodifiableListView) return _ayahs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ayahs);
  }

  @override
  String toString() {
    return 'SurahTafsirModel(ayahs: $ayahs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SurahTafsirModelImpl &&
            const DeepCollectionEquality().equals(other._ayahs, _ayahs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_ayahs));

  /// Create a copy of SurahTafsirModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SurahTafsirModelImplCopyWith<_$SurahTafsirModelImpl> get copyWith =>
      __$$SurahTafsirModelImplCopyWithImpl<_$SurahTafsirModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SurahTafsirModelImplToJson(this);
  }
}

abstract class _SurahTafsirModel extends SurahTafsirModel {
  const factory _SurahTafsirModel({
    required final List<TafsirAyahModel> ayahs,
  }) = _$SurahTafsirModelImpl;
  const _SurahTafsirModel._() : super._();

  factory _SurahTafsirModel.fromJson(Map<String, dynamic> json) =
      _$SurahTafsirModelImpl.fromJson;

  @override
  List<TafsirAyahModel> get ayahs;

  /// Create a copy of SurahTafsirModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SurahTafsirModelImplCopyWith<_$SurahTafsirModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TafsirAyahModel _$TafsirAyahModelFromJson(Map<String, dynamic> json) {
  return _TafsirAyahModel.fromJson(json);
}

/// @nodoc
mixin _$TafsirAyahModel {
  int get ayah => throw _privateConstructorUsedError;
  int get surah => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;

  /// Serializes this TafsirAyahModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TafsirAyahModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TafsirAyahModelCopyWith<TafsirAyahModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TafsirAyahModelCopyWith<$Res> {
  factory $TafsirAyahModelCopyWith(
    TafsirAyahModel value,
    $Res Function(TafsirAyahModel) then,
  ) = _$TafsirAyahModelCopyWithImpl<$Res, TafsirAyahModel>;
  @useResult
  $Res call({int ayah, int surah, String text});
}

/// @nodoc
class _$TafsirAyahModelCopyWithImpl<$Res, $Val extends TafsirAyahModel>
    implements $TafsirAyahModelCopyWith<$Res> {
  _$TafsirAyahModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TafsirAyahModel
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
abstract class _$$TafsirAyahModelImplCopyWith<$Res>
    implements $TafsirAyahModelCopyWith<$Res> {
  factory _$$TafsirAyahModelImplCopyWith(
    _$TafsirAyahModelImpl value,
    $Res Function(_$TafsirAyahModelImpl) then,
  ) = __$$TafsirAyahModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int ayah, int surah, String text});
}

/// @nodoc
class __$$TafsirAyahModelImplCopyWithImpl<$Res>
    extends _$TafsirAyahModelCopyWithImpl<$Res, _$TafsirAyahModelImpl>
    implements _$$TafsirAyahModelImplCopyWith<$Res> {
  __$$TafsirAyahModelImplCopyWithImpl(
    _$TafsirAyahModelImpl _value,
    $Res Function(_$TafsirAyahModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TafsirAyahModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ayah = null, Object? surah = null, Object? text = null}) {
    return _then(
      _$TafsirAyahModelImpl(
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
@JsonSerializable()
class _$TafsirAyahModelImpl extends _TafsirAyahModel {
  const _$TafsirAyahModelImpl({
    required this.ayah,
    required this.surah,
    required this.text,
  }) : super._();

  factory _$TafsirAyahModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TafsirAyahModelImplFromJson(json);

  @override
  final int ayah;
  @override
  final int surah;
  @override
  final String text;

  @override
  String toString() {
    return 'TafsirAyahModel(ayah: $ayah, surah: $surah, text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TafsirAyahModelImpl &&
            (identical(other.ayah, ayah) || other.ayah == ayah) &&
            (identical(other.surah, surah) || other.surah == surah) &&
            (identical(other.text, text) || other.text == text));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, ayah, surah, text);

  /// Create a copy of TafsirAyahModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TafsirAyahModelImplCopyWith<_$TafsirAyahModelImpl> get copyWith =>
      __$$TafsirAyahModelImplCopyWithImpl<_$TafsirAyahModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TafsirAyahModelImplToJson(this);
  }
}

abstract class _TafsirAyahModel extends TafsirAyahModel {
  const factory _TafsirAyahModel({
    required final int ayah,
    required final int surah,
    required final String text,
  }) = _$TafsirAyahModelImpl;
  const _TafsirAyahModel._() : super._();

  factory _TafsirAyahModel.fromJson(Map<String, dynamic> json) =
      _$TafsirAyahModelImpl.fromJson;

  @override
  int get ayah;
  @override
  int get surah;
  @override
  String get text;

  /// Create a copy of TafsirAyahModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TafsirAyahModelImplCopyWith<_$TafsirAyahModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

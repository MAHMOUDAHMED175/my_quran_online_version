// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'radio_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RadioModel _$RadioModelFromJson(Map<String, dynamic> json) {
  return _RadioModel.fromJson(json);
}

/// @nodoc
mixin _$RadioModel {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get img => throw _privateConstructorUsedError;

  /// Serializes this RadioModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RadioModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RadioModelCopyWith<RadioModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RadioModelCopyWith<$Res> {
  factory $RadioModelCopyWith(
    RadioModel value,
    $Res Function(RadioModel) then,
  ) = _$RadioModelCopyWithImpl<$Res, RadioModel>;
  @useResult
  $Res call({int? id, String? name, String? url, String? img});
}

/// @nodoc
class _$RadioModelCopyWithImpl<$Res, $Val extends RadioModel>
    implements $RadioModelCopyWith<$Res> {
  _$RadioModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RadioModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? url = freezed,
    Object? img = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            img: freezed == img
                ? _value.img
                : img // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RadioModelImplCopyWith<$Res>
    implements $RadioModelCopyWith<$Res> {
  factory _$$RadioModelImplCopyWith(
    _$RadioModelImpl value,
    $Res Function(_$RadioModelImpl) then,
  ) = __$$RadioModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? id, String? name, String? url, String? img});
}

/// @nodoc
class __$$RadioModelImplCopyWithImpl<$Res>
    extends _$RadioModelCopyWithImpl<$Res, _$RadioModelImpl>
    implements _$$RadioModelImplCopyWith<$Res> {
  __$$RadioModelImplCopyWithImpl(
    _$RadioModelImpl _value,
    $Res Function(_$RadioModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RadioModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? url = freezed,
    Object? img = freezed,
  }) {
    return _then(
      _$RadioModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        img: freezed == img
            ? _value.img
            : img // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RadioModelImpl extends _RadioModel {
  const _$RadioModelImpl({
    required this.id,
    required this.name,
    required this.url,
    required this.img,
  }) : super._();

  factory _$RadioModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RadioModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String? name;
  @override
  final String? url;
  @override
  final String? img;

  @override
  String toString() {
    return 'RadioModel(id: $id, name: $name, url: $url, img: $img)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RadioModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.img, img) || other.img == img));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, url, img);

  /// Create a copy of RadioModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RadioModelImplCopyWith<_$RadioModelImpl> get copyWith =>
      __$$RadioModelImplCopyWithImpl<_$RadioModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RadioModelImplToJson(this);
  }
}

abstract class _RadioModel extends RadioModel {
  const factory _RadioModel({
    required final int? id,
    required final String? name,
    required final String? url,
    required final String? img,
  }) = _$RadioModelImpl;
  const _RadioModel._() : super._();

  factory _RadioModel.fromJson(Map<String, dynamic> json) =
      _$RadioModelImpl.fromJson;

  @override
  int? get id;
  @override
  String? get name;
  @override
  String? get url;
  @override
  String? get img;

  /// Create a copy of RadioModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RadioModelImplCopyWith<_$RadioModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RadioResponseModel _$RadioResponseModelFromJson(Map<String, dynamic> json) {
  return _RadioResponseModel.fromJson(json);
}

/// @nodoc
mixin _$RadioResponseModel {
  List<RadioModel>? get radios => throw _privateConstructorUsedError;

  /// Serializes this RadioResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RadioResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RadioResponseModelCopyWith<RadioResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RadioResponseModelCopyWith<$Res> {
  factory $RadioResponseModelCopyWith(
    RadioResponseModel value,
    $Res Function(RadioResponseModel) then,
  ) = _$RadioResponseModelCopyWithImpl<$Res, RadioResponseModel>;
  @useResult
  $Res call({List<RadioModel>? radios});
}

/// @nodoc
class _$RadioResponseModelCopyWithImpl<$Res, $Val extends RadioResponseModel>
    implements $RadioResponseModelCopyWith<$Res> {
  _$RadioResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RadioResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? radios = freezed}) {
    return _then(
      _value.copyWith(
            radios: freezed == radios
                ? _value.radios
                : radios // ignore: cast_nullable_to_non_nullable
                      as List<RadioModel>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RadioResponseModelImplCopyWith<$Res>
    implements $RadioResponseModelCopyWith<$Res> {
  factory _$$RadioResponseModelImplCopyWith(
    _$RadioResponseModelImpl value,
    $Res Function(_$RadioResponseModelImpl) then,
  ) = __$$RadioResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<RadioModel>? radios});
}

/// @nodoc
class __$$RadioResponseModelImplCopyWithImpl<$Res>
    extends _$RadioResponseModelCopyWithImpl<$Res, _$RadioResponseModelImpl>
    implements _$$RadioResponseModelImplCopyWith<$Res> {
  __$$RadioResponseModelImplCopyWithImpl(
    _$RadioResponseModelImpl _value,
    $Res Function(_$RadioResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RadioResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? radios = freezed}) {
    return _then(
      _$RadioResponseModelImpl(
        radios: freezed == radios
            ? _value._radios
            : radios // ignore: cast_nullable_to_non_nullable
                  as List<RadioModel>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RadioResponseModelImpl implements _RadioResponseModel {
  const _$RadioResponseModelImpl({required final List<RadioModel>? radios})
    : _radios = radios;

  factory _$RadioResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RadioResponseModelImplFromJson(json);

  final List<RadioModel>? _radios;
  @override
  List<RadioModel>? get radios {
    final value = _radios;
    if (value == null) return null;
    if (_radios is EqualUnmodifiableListView) return _radios;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'RadioResponseModel(radios: $radios)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RadioResponseModelImpl &&
            const DeepCollectionEquality().equals(other._radios, _radios));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_radios));

  /// Create a copy of RadioResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RadioResponseModelImplCopyWith<_$RadioResponseModelImpl> get copyWith =>
      __$$RadioResponseModelImplCopyWithImpl<_$RadioResponseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RadioResponseModelImplToJson(this);
  }
}

abstract class _RadioResponseModel implements RadioResponseModel {
  const factory _RadioResponseModel({required final List<RadioModel>? radios}) =
      _$RadioResponseModelImpl;

  factory _RadioResponseModel.fromJson(Map<String, dynamic> json) =
      _$RadioResponseModelImpl.fromJson;

  @override
  List<RadioModel>? get radios;

  /// Create a copy of RadioResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RadioResponseModelImplCopyWith<_$RadioResponseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

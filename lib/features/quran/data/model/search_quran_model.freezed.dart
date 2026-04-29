// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_quran_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SearchQuranModel _$SearchQuranModelFromJson(Map<String, dynamic> json) {
  return _SearchQuranModel.fromJson(json);
}

/// @nodoc
mixin _$SearchQuranModel {
  List<String> get result => throw _privateConstructorUsedError;

  /// Serializes this SearchQuranModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchQuranModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchQuranModelCopyWith<SearchQuranModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchQuranModelCopyWith<$Res> {
  factory $SearchQuranModelCopyWith(
    SearchQuranModel value,
    $Res Function(SearchQuranModel) then,
  ) = _$SearchQuranModelCopyWithImpl<$Res, SearchQuranModel>;
  @useResult
  $Res call({List<String> result});
}

/// @nodoc
class _$SearchQuranModelCopyWithImpl<$Res, $Val extends SearchQuranModel>
    implements $SearchQuranModelCopyWith<$Res> {
  _$SearchQuranModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchQuranModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? result = null}) {
    return _then(
      _value.copyWith(
            result: null == result
                ? _value.result
                : result // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SearchQuranModelImplCopyWith<$Res>
    implements $SearchQuranModelCopyWith<$Res> {
  factory _$$SearchQuranModelImplCopyWith(
    _$SearchQuranModelImpl value,
    $Res Function(_$SearchQuranModelImpl) then,
  ) = __$$SearchQuranModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> result});
}

/// @nodoc
class __$$SearchQuranModelImplCopyWithImpl<$Res>
    extends _$SearchQuranModelCopyWithImpl<$Res, _$SearchQuranModelImpl>
    implements _$$SearchQuranModelImplCopyWith<$Res> {
  __$$SearchQuranModelImplCopyWithImpl(
    _$SearchQuranModelImpl _value,
    $Res Function(_$SearchQuranModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchQuranModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? result = null}) {
    return _then(
      _$SearchQuranModelImpl(
        result: null == result
            ? _value._result
            : result // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SearchQuranModelImpl extends _SearchQuranModel {
  const _$SearchQuranModelImpl({required final List<String> result})
    : _result = result,
      super._();

  factory _$SearchQuranModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchQuranModelImplFromJson(json);

  final List<String> _result;
  @override
  List<String> get result {
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_result);
  }

  @override
  String toString() {
    return 'SearchQuranModel(result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchQuranModelImpl &&
            const DeepCollectionEquality().equals(other._result, _result));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_result));

  /// Create a copy of SearchQuranModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchQuranModelImplCopyWith<_$SearchQuranModelImpl> get copyWith =>
      __$$SearchQuranModelImplCopyWithImpl<_$SearchQuranModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchQuranModelImplToJson(this);
  }
}

abstract class _SearchQuranModel extends SearchQuranModel {
  const factory _SearchQuranModel({required final List<String> result}) =
      _$SearchQuranModelImpl;
  const _SearchQuranModel._() : super._();

  factory _SearchQuranModel.fromJson(Map<String, dynamic> json) =
      _$SearchQuranModelImpl.fromJson;

  @override
  List<String> get result;

  /// Create a copy of SearchQuranModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchQuranModelImplCopyWith<_$SearchQuranModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

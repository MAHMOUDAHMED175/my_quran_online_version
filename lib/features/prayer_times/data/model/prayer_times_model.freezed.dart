// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prayer_times_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PrayerResponseModel _$PrayerResponseModelFromJson(Map<String, dynamic> json) {
  return _PrayerResponseModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerResponseModel {
  int? get code => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'data')
  PrayerTimesDataModel? get data => throw _privateConstructorUsedError;

  /// Serializes this PrayerResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerResponseModelCopyWith<PrayerResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerResponseModelCopyWith<$Res> {
  factory $PrayerResponseModelCopyWith(
    PrayerResponseModel value,
    $Res Function(PrayerResponseModel) then,
  ) = _$PrayerResponseModelCopyWithImpl<$Res, PrayerResponseModel>;
  @useResult
  $Res call({
    int? code,
    String? status,
    @JsonKey(name: 'data') PrayerTimesDataModel? data,
  });

  $PrayerTimesDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$PrayerResponseModelCopyWithImpl<$Res, $Val extends PrayerResponseModel>
    implements $PrayerResponseModelCopyWith<$Res> {
  _$PrayerResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? data = freezed,
  }) {
    return _then(
      _value.copyWith(
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as PrayerTimesDataModel?,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerTimesDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $PrayerTimesDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerResponseModelImplCopyWith<$Res>
    implements $PrayerResponseModelCopyWith<$Res> {
  factory _$$PrayerResponseModelImplCopyWith(
    _$PrayerResponseModelImpl value,
    $Res Function(_$PrayerResponseModelImpl) then,
  ) = __$$PrayerResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? code,
    String? status,
    @JsonKey(name: 'data') PrayerTimesDataModel? data,
  });

  @override
  $PrayerTimesDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$PrayerResponseModelImplCopyWithImpl<$Res>
    extends _$PrayerResponseModelCopyWithImpl<$Res, _$PrayerResponseModelImpl>
    implements _$$PrayerResponseModelImplCopyWith<$Res> {
  __$$PrayerResponseModelImplCopyWithImpl(
    _$PrayerResponseModelImpl _value,
    $Res Function(_$PrayerResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? status = freezed,
    Object? data = freezed,
  }) {
    return _then(
      _$PrayerResponseModelImpl(
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as PrayerTimesDataModel?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerResponseModelImpl implements _PrayerResponseModel {
  const _$PrayerResponseModelImpl({
    this.code,
    this.status,
    @JsonKey(name: 'data') this.data,
  });

  factory _$PrayerResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerResponseModelImplFromJson(json);

  @override
  final int? code;
  @override
  final String? status;
  @override
  @JsonKey(name: 'data')
  final PrayerTimesDataModel? data;

  @override
  String toString() {
    return 'PrayerResponseModel(code: $code, status: $status, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerResponseModelImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, status, data);

  /// Create a copy of PrayerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerResponseModelImplCopyWith<_$PrayerResponseModelImpl> get copyWith =>
      __$$PrayerResponseModelImplCopyWithImpl<_$PrayerResponseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerResponseModelImplToJson(this);
  }
}

abstract class _PrayerResponseModel implements PrayerResponseModel {
  const factory _PrayerResponseModel({
    final int? code,
    final String? status,
    @JsonKey(name: 'data') final PrayerTimesDataModel? data,
  }) = _$PrayerResponseModelImpl;

  factory _PrayerResponseModel.fromJson(Map<String, dynamic> json) =
      _$PrayerResponseModelImpl.fromJson;

  @override
  int? get code;
  @override
  String? get status;
  @override
  @JsonKey(name: 'data')
  PrayerTimesDataModel? get data;

  /// Create a copy of PrayerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerResponseModelImplCopyWith<_$PrayerResponseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrayerTimesDataModel _$PrayerTimesDataModelFromJson(Map<String, dynamic> json) {
  return _PrayerTimesDataModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerTimesDataModel {
  @JsonKey(name: 'timings')
  PrayerTimingsModel? get timings => throw _privateConstructorUsedError;
  @JsonKey(name: 'date')
  PrayerDateModel? get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'meta')
  PrayerMetaModel? get meta => throw _privateConstructorUsedError;

  /// Serializes this PrayerTimesDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerTimesDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerTimesDataModelCopyWith<PrayerTimesDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerTimesDataModelCopyWith<$Res> {
  factory $PrayerTimesDataModelCopyWith(
    PrayerTimesDataModel value,
    $Res Function(PrayerTimesDataModel) then,
  ) = _$PrayerTimesDataModelCopyWithImpl<$Res, PrayerTimesDataModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'timings') PrayerTimingsModel? timings,
    @JsonKey(name: 'date') PrayerDateModel? date,
    @JsonKey(name: 'meta') PrayerMetaModel? meta,
  });

  $PrayerTimingsModelCopyWith<$Res>? get timings;
  $PrayerDateModelCopyWith<$Res>? get date;
  $PrayerMetaModelCopyWith<$Res>? get meta;
}

/// @nodoc
class _$PrayerTimesDataModelCopyWithImpl<
  $Res,
  $Val extends PrayerTimesDataModel
>
    implements $PrayerTimesDataModelCopyWith<$Res> {
  _$PrayerTimesDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerTimesDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timings = freezed,
    Object? date = freezed,
    Object? meta = freezed,
  }) {
    return _then(
      _value.copyWith(
            timings: freezed == timings
                ? _value.timings
                : timings // ignore: cast_nullable_to_non_nullable
                      as PrayerTimingsModel?,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as PrayerDateModel?,
            meta: freezed == meta
                ? _value.meta
                : meta // ignore: cast_nullable_to_non_nullable
                      as PrayerMetaModel?,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerTimesDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerTimingsModelCopyWith<$Res>? get timings {
    if (_value.timings == null) {
      return null;
    }

    return $PrayerTimingsModelCopyWith<$Res>(_value.timings!, (value) {
      return _then(_value.copyWith(timings: value) as $Val);
    });
  }

  /// Create a copy of PrayerTimesDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateModelCopyWith<$Res>? get date {
    if (_value.date == null) {
      return null;
    }

    return $PrayerDateModelCopyWith<$Res>(_value.date!, (value) {
      return _then(_value.copyWith(date: value) as $Val);
    });
  }

  /// Create a copy of PrayerTimesDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerMetaModelCopyWith<$Res>? get meta {
    if (_value.meta == null) {
      return null;
    }

    return $PrayerMetaModelCopyWith<$Res>(_value.meta!, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerTimesDataModelImplCopyWith<$Res>
    implements $PrayerTimesDataModelCopyWith<$Res> {
  factory _$$PrayerTimesDataModelImplCopyWith(
    _$PrayerTimesDataModelImpl value,
    $Res Function(_$PrayerTimesDataModelImpl) then,
  ) = __$$PrayerTimesDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'timings') PrayerTimingsModel? timings,
    @JsonKey(name: 'date') PrayerDateModel? date,
    @JsonKey(name: 'meta') PrayerMetaModel? meta,
  });

  @override
  $PrayerTimingsModelCopyWith<$Res>? get timings;
  @override
  $PrayerDateModelCopyWith<$Res>? get date;
  @override
  $PrayerMetaModelCopyWith<$Res>? get meta;
}

/// @nodoc
class __$$PrayerTimesDataModelImplCopyWithImpl<$Res>
    extends _$PrayerTimesDataModelCopyWithImpl<$Res, _$PrayerTimesDataModelImpl>
    implements _$$PrayerTimesDataModelImplCopyWith<$Res> {
  __$$PrayerTimesDataModelImplCopyWithImpl(
    _$PrayerTimesDataModelImpl _value,
    $Res Function(_$PrayerTimesDataModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerTimesDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timings = freezed,
    Object? date = freezed,
    Object? meta = freezed,
  }) {
    return _then(
      _$PrayerTimesDataModelImpl(
        timings: freezed == timings
            ? _value.timings
            : timings // ignore: cast_nullable_to_non_nullable
                  as PrayerTimingsModel?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as PrayerDateModel?,
        meta: freezed == meta
            ? _value.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as PrayerMetaModel?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerTimesDataModelImpl implements _PrayerTimesDataModel {
  const _$PrayerTimesDataModelImpl({
    @JsonKey(name: 'timings') this.timings,
    @JsonKey(name: 'date') this.date,
    @JsonKey(name: 'meta') this.meta,
  });

  factory _$PrayerTimesDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerTimesDataModelImplFromJson(json);

  @override
  @JsonKey(name: 'timings')
  final PrayerTimingsModel? timings;
  @override
  @JsonKey(name: 'date')
  final PrayerDateModel? date;
  @override
  @JsonKey(name: 'meta')
  final PrayerMetaModel? meta;

  @override
  String toString() {
    return 'PrayerTimesDataModel(timings: $timings, date: $date, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerTimesDataModelImpl &&
            (identical(other.timings, timings) || other.timings == timings) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timings, date, meta);

  /// Create a copy of PrayerTimesDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerTimesDataModelImplCopyWith<_$PrayerTimesDataModelImpl>
  get copyWith =>
      __$$PrayerTimesDataModelImplCopyWithImpl<_$PrayerTimesDataModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerTimesDataModelImplToJson(this);
  }
}

abstract class _PrayerTimesDataModel implements PrayerTimesDataModel {
  const factory _PrayerTimesDataModel({
    @JsonKey(name: 'timings') final PrayerTimingsModel? timings,
    @JsonKey(name: 'date') final PrayerDateModel? date,
    @JsonKey(name: 'meta') final PrayerMetaModel? meta,
  }) = _$PrayerTimesDataModelImpl;

  factory _PrayerTimesDataModel.fromJson(Map<String, dynamic> json) =
      _$PrayerTimesDataModelImpl.fromJson;

  @override
  @JsonKey(name: 'timings')
  PrayerTimingsModel? get timings;
  @override
  @JsonKey(name: 'date')
  PrayerDateModel? get date;
  @override
  @JsonKey(name: 'meta')
  PrayerMetaModel? get meta;

  /// Create a copy of PrayerTimesDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerTimesDataModelImplCopyWith<_$PrayerTimesDataModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PrayerTimingsModel _$PrayerTimingsModelFromJson(Map<String, dynamic> json) {
  return _PrayerTimingsModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerTimingsModel {
  @JsonKey(name: 'Fajr')
  String? get fajr => throw _privateConstructorUsedError;
  @JsonKey(name: 'Sunrise')
  String? get sunrise => throw _privateConstructorUsedError;
  @JsonKey(name: 'Dhuhr')
  String? get dhuhr => throw _privateConstructorUsedError;
  @JsonKey(name: 'Asr')
  String? get asr => throw _privateConstructorUsedError;
  @JsonKey(name: 'Sunset')
  String? get sunset => throw _privateConstructorUsedError;
  @JsonKey(name: 'Maghrib')
  String? get maghrib => throw _privateConstructorUsedError;
  @JsonKey(name: 'Isha')
  String? get isha => throw _privateConstructorUsedError;
  @JsonKey(name: 'Imsak')
  String? get imsak => throw _privateConstructorUsedError;
  @JsonKey(name: 'Midnight')
  String? get midnight => throw _privateConstructorUsedError;
  @JsonKey(name: 'Firstthird')
  String? get firstthird => throw _privateConstructorUsedError;
  @JsonKey(name: 'Lastthird')
  String? get lastthird => throw _privateConstructorUsedError;

  /// Serializes this PrayerTimingsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerTimingsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerTimingsModelCopyWith<PrayerTimingsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerTimingsModelCopyWith<$Res> {
  factory $PrayerTimingsModelCopyWith(
    PrayerTimingsModel value,
    $Res Function(PrayerTimingsModel) then,
  ) = _$PrayerTimingsModelCopyWithImpl<$Res, PrayerTimingsModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'Fajr') String? fajr,
    @JsonKey(name: 'Sunrise') String? sunrise,
    @JsonKey(name: 'Dhuhr') String? dhuhr,
    @JsonKey(name: 'Asr') String? asr,
    @JsonKey(name: 'Sunset') String? sunset,
    @JsonKey(name: 'Maghrib') String? maghrib,
    @JsonKey(name: 'Isha') String? isha,
    @JsonKey(name: 'Imsak') String? imsak,
    @JsonKey(name: 'Midnight') String? midnight,
    @JsonKey(name: 'Firstthird') String? firstthird,
    @JsonKey(name: 'Lastthird') String? lastthird,
  });
}

/// @nodoc
class _$PrayerTimingsModelCopyWithImpl<$Res, $Val extends PrayerTimingsModel>
    implements $PrayerTimingsModelCopyWith<$Res> {
  _$PrayerTimingsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerTimingsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fajr = freezed,
    Object? sunrise = freezed,
    Object? dhuhr = freezed,
    Object? asr = freezed,
    Object? sunset = freezed,
    Object? maghrib = freezed,
    Object? isha = freezed,
    Object? imsak = freezed,
    Object? midnight = freezed,
    Object? firstthird = freezed,
    Object? lastthird = freezed,
  }) {
    return _then(
      _value.copyWith(
            fajr: freezed == fajr
                ? _value.fajr
                : fajr // ignore: cast_nullable_to_non_nullable
                      as String?,
            sunrise: freezed == sunrise
                ? _value.sunrise
                : sunrise // ignore: cast_nullable_to_non_nullable
                      as String?,
            dhuhr: freezed == dhuhr
                ? _value.dhuhr
                : dhuhr // ignore: cast_nullable_to_non_nullable
                      as String?,
            asr: freezed == asr
                ? _value.asr
                : asr // ignore: cast_nullable_to_non_nullable
                      as String?,
            sunset: freezed == sunset
                ? _value.sunset
                : sunset // ignore: cast_nullable_to_non_nullable
                      as String?,
            maghrib: freezed == maghrib
                ? _value.maghrib
                : maghrib // ignore: cast_nullable_to_non_nullable
                      as String?,
            isha: freezed == isha
                ? _value.isha
                : isha // ignore: cast_nullable_to_non_nullable
                      as String?,
            imsak: freezed == imsak
                ? _value.imsak
                : imsak // ignore: cast_nullable_to_non_nullable
                      as String?,
            midnight: freezed == midnight
                ? _value.midnight
                : midnight // ignore: cast_nullable_to_non_nullable
                      as String?,
            firstthird: freezed == firstthird
                ? _value.firstthird
                : firstthird // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastthird: freezed == lastthird
                ? _value.lastthird
                : lastthird // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrayerTimingsModelImplCopyWith<$Res>
    implements $PrayerTimingsModelCopyWith<$Res> {
  factory _$$PrayerTimingsModelImplCopyWith(
    _$PrayerTimingsModelImpl value,
    $Res Function(_$PrayerTimingsModelImpl) then,
  ) = __$$PrayerTimingsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'Fajr') String? fajr,
    @JsonKey(name: 'Sunrise') String? sunrise,
    @JsonKey(name: 'Dhuhr') String? dhuhr,
    @JsonKey(name: 'Asr') String? asr,
    @JsonKey(name: 'Sunset') String? sunset,
    @JsonKey(name: 'Maghrib') String? maghrib,
    @JsonKey(name: 'Isha') String? isha,
    @JsonKey(name: 'Imsak') String? imsak,
    @JsonKey(name: 'Midnight') String? midnight,
    @JsonKey(name: 'Firstthird') String? firstthird,
    @JsonKey(name: 'Lastthird') String? lastthird,
  });
}

/// @nodoc
class __$$PrayerTimingsModelImplCopyWithImpl<$Res>
    extends _$PrayerTimingsModelCopyWithImpl<$Res, _$PrayerTimingsModelImpl>
    implements _$$PrayerTimingsModelImplCopyWith<$Res> {
  __$$PrayerTimingsModelImplCopyWithImpl(
    _$PrayerTimingsModelImpl _value,
    $Res Function(_$PrayerTimingsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerTimingsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fajr = freezed,
    Object? sunrise = freezed,
    Object? dhuhr = freezed,
    Object? asr = freezed,
    Object? sunset = freezed,
    Object? maghrib = freezed,
    Object? isha = freezed,
    Object? imsak = freezed,
    Object? midnight = freezed,
    Object? firstthird = freezed,
    Object? lastthird = freezed,
  }) {
    return _then(
      _$PrayerTimingsModelImpl(
        fajr: freezed == fajr
            ? _value.fajr
            : fajr // ignore: cast_nullable_to_non_nullable
                  as String?,
        sunrise: freezed == sunrise
            ? _value.sunrise
            : sunrise // ignore: cast_nullable_to_non_nullable
                  as String?,
        dhuhr: freezed == dhuhr
            ? _value.dhuhr
            : dhuhr // ignore: cast_nullable_to_non_nullable
                  as String?,
        asr: freezed == asr
            ? _value.asr
            : asr // ignore: cast_nullable_to_non_nullable
                  as String?,
        sunset: freezed == sunset
            ? _value.sunset
            : sunset // ignore: cast_nullable_to_non_nullable
                  as String?,
        maghrib: freezed == maghrib
            ? _value.maghrib
            : maghrib // ignore: cast_nullable_to_non_nullable
                  as String?,
        isha: freezed == isha
            ? _value.isha
            : isha // ignore: cast_nullable_to_non_nullable
                  as String?,
        imsak: freezed == imsak
            ? _value.imsak
            : imsak // ignore: cast_nullable_to_non_nullable
                  as String?,
        midnight: freezed == midnight
            ? _value.midnight
            : midnight // ignore: cast_nullable_to_non_nullable
                  as String?,
        firstthird: freezed == firstthird
            ? _value.firstthird
            : firstthird // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastthird: freezed == lastthird
            ? _value.lastthird
            : lastthird // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerTimingsModelImpl implements _PrayerTimingsModel {
  const _$PrayerTimingsModelImpl({
    @JsonKey(name: 'Fajr') this.fajr,
    @JsonKey(name: 'Sunrise') this.sunrise,
    @JsonKey(name: 'Dhuhr') this.dhuhr,
    @JsonKey(name: 'Asr') this.asr,
    @JsonKey(name: 'Sunset') this.sunset,
    @JsonKey(name: 'Maghrib') this.maghrib,
    @JsonKey(name: 'Isha') this.isha,
    @JsonKey(name: 'Imsak') this.imsak,
    @JsonKey(name: 'Midnight') this.midnight,
    @JsonKey(name: 'Firstthird') this.firstthird,
    @JsonKey(name: 'Lastthird') this.lastthird,
  });

  factory _$PrayerTimingsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerTimingsModelImplFromJson(json);

  @override
  @JsonKey(name: 'Fajr')
  final String? fajr;
  @override
  @JsonKey(name: 'Sunrise')
  final String? sunrise;
  @override
  @JsonKey(name: 'Dhuhr')
  final String? dhuhr;
  @override
  @JsonKey(name: 'Asr')
  final String? asr;
  @override
  @JsonKey(name: 'Sunset')
  final String? sunset;
  @override
  @JsonKey(name: 'Maghrib')
  final String? maghrib;
  @override
  @JsonKey(name: 'Isha')
  final String? isha;
  @override
  @JsonKey(name: 'Imsak')
  final String? imsak;
  @override
  @JsonKey(name: 'Midnight')
  final String? midnight;
  @override
  @JsonKey(name: 'Firstthird')
  final String? firstthird;
  @override
  @JsonKey(name: 'Lastthird')
  final String? lastthird;

  @override
  String toString() {
    return 'PrayerTimingsModel(fajr: $fajr, sunrise: $sunrise, dhuhr: $dhuhr, asr: $asr, sunset: $sunset, maghrib: $maghrib, isha: $isha, imsak: $imsak, midnight: $midnight, firstthird: $firstthird, lastthird: $lastthird)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerTimingsModelImpl &&
            (identical(other.fajr, fajr) || other.fajr == fajr) &&
            (identical(other.sunrise, sunrise) || other.sunrise == sunrise) &&
            (identical(other.dhuhr, dhuhr) || other.dhuhr == dhuhr) &&
            (identical(other.asr, asr) || other.asr == asr) &&
            (identical(other.sunset, sunset) || other.sunset == sunset) &&
            (identical(other.maghrib, maghrib) || other.maghrib == maghrib) &&
            (identical(other.isha, isha) || other.isha == isha) &&
            (identical(other.imsak, imsak) || other.imsak == imsak) &&
            (identical(other.midnight, midnight) ||
                other.midnight == midnight) &&
            (identical(other.firstthird, firstthird) ||
                other.firstthird == firstthird) &&
            (identical(other.lastthird, lastthird) ||
                other.lastthird == lastthird));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fajr,
    sunrise,
    dhuhr,
    asr,
    sunset,
    maghrib,
    isha,
    imsak,
    midnight,
    firstthird,
    lastthird,
  );

  /// Create a copy of PrayerTimingsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerTimingsModelImplCopyWith<_$PrayerTimingsModelImpl> get copyWith =>
      __$$PrayerTimingsModelImplCopyWithImpl<_$PrayerTimingsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerTimingsModelImplToJson(this);
  }
}

abstract class _PrayerTimingsModel implements PrayerTimingsModel {
  const factory _PrayerTimingsModel({
    @JsonKey(name: 'Fajr') final String? fajr,
    @JsonKey(name: 'Sunrise') final String? sunrise,
    @JsonKey(name: 'Dhuhr') final String? dhuhr,
    @JsonKey(name: 'Asr') final String? asr,
    @JsonKey(name: 'Sunset') final String? sunset,
    @JsonKey(name: 'Maghrib') final String? maghrib,
    @JsonKey(name: 'Isha') final String? isha,
    @JsonKey(name: 'Imsak') final String? imsak,
    @JsonKey(name: 'Midnight') final String? midnight,
    @JsonKey(name: 'Firstthird') final String? firstthird,
    @JsonKey(name: 'Lastthird') final String? lastthird,
  }) = _$PrayerTimingsModelImpl;

  factory _PrayerTimingsModel.fromJson(Map<String, dynamic> json) =
      _$PrayerTimingsModelImpl.fromJson;

  @override
  @JsonKey(name: 'Fajr')
  String? get fajr;
  @override
  @JsonKey(name: 'Sunrise')
  String? get sunrise;
  @override
  @JsonKey(name: 'Dhuhr')
  String? get dhuhr;
  @override
  @JsonKey(name: 'Asr')
  String? get asr;
  @override
  @JsonKey(name: 'Sunset')
  String? get sunset;
  @override
  @JsonKey(name: 'Maghrib')
  String? get maghrib;
  @override
  @JsonKey(name: 'Isha')
  String? get isha;
  @override
  @JsonKey(name: 'Imsak')
  String? get imsak;
  @override
  @JsonKey(name: 'Midnight')
  String? get midnight;
  @override
  @JsonKey(name: 'Firstthird')
  String? get firstthird;
  @override
  @JsonKey(name: 'Lastthird')
  String? get lastthird;

  /// Create a copy of PrayerTimingsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerTimingsModelImplCopyWith<_$PrayerTimingsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrayerDateModel _$PrayerDateModelFromJson(Map<String, dynamic> json) {
  return _PrayerDateModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerDateModel {
  String? get readable => throw _privateConstructorUsedError;
  String? get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'hijri')
  PrayerDateHijriModel? get hijri => throw _privateConstructorUsedError;
  @JsonKey(name: 'gregorian')
  PrayerDateGregorianModel? get gregorian => throw _privateConstructorUsedError;

  /// Serializes this PrayerDateModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateModelCopyWith<PrayerDateModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateModelCopyWith<$Res> {
  factory $PrayerDateModelCopyWith(
    PrayerDateModel value,
    $Res Function(PrayerDateModel) then,
  ) = _$PrayerDateModelCopyWithImpl<$Res, PrayerDateModel>;
  @useResult
  $Res call({
    String? readable,
    String? timestamp,
    @JsonKey(name: 'hijri') PrayerDateHijriModel? hijri,
    @JsonKey(name: 'gregorian') PrayerDateGregorianModel? gregorian,
  });

  $PrayerDateHijriModelCopyWith<$Res>? get hijri;
  $PrayerDateGregorianModelCopyWith<$Res>? get gregorian;
}

/// @nodoc
class _$PrayerDateModelCopyWithImpl<$Res, $Val extends PrayerDateModel>
    implements $PrayerDateModelCopyWith<$Res> {
  _$PrayerDateModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? readable = freezed,
    Object? timestamp = freezed,
    Object? hijri = freezed,
    Object? gregorian = freezed,
  }) {
    return _then(
      _value.copyWith(
            readable: freezed == readable
                ? _value.readable
                : readable // ignore: cast_nullable_to_non_nullable
                      as String?,
            timestamp: freezed == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as String?,
            hijri: freezed == hijri
                ? _value.hijri
                : hijri // ignore: cast_nullable_to_non_nullable
                      as PrayerDateHijriModel?,
            gregorian: freezed == gregorian
                ? _value.gregorian
                : gregorian // ignore: cast_nullable_to_non_nullable
                      as PrayerDateGregorianModel?,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerDateModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateHijriModelCopyWith<$Res>? get hijri {
    if (_value.hijri == null) {
      return null;
    }

    return $PrayerDateHijriModelCopyWith<$Res>(_value.hijri!, (value) {
      return _then(_value.copyWith(hijri: value) as $Val);
    });
  }

  /// Create a copy of PrayerDateModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateGregorianModelCopyWith<$Res>? get gregorian {
    if (_value.gregorian == null) {
      return null;
    }

    return $PrayerDateGregorianModelCopyWith<$Res>(_value.gregorian!, (value) {
      return _then(_value.copyWith(gregorian: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerDateModelImplCopyWith<$Res>
    implements $PrayerDateModelCopyWith<$Res> {
  factory _$$PrayerDateModelImplCopyWith(
    _$PrayerDateModelImpl value,
    $Res Function(_$PrayerDateModelImpl) then,
  ) = __$$PrayerDateModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? readable,
    String? timestamp,
    @JsonKey(name: 'hijri') PrayerDateHijriModel? hijri,
    @JsonKey(name: 'gregorian') PrayerDateGregorianModel? gregorian,
  });

  @override
  $PrayerDateHijriModelCopyWith<$Res>? get hijri;
  @override
  $PrayerDateGregorianModelCopyWith<$Res>? get gregorian;
}

/// @nodoc
class __$$PrayerDateModelImplCopyWithImpl<$Res>
    extends _$PrayerDateModelCopyWithImpl<$Res, _$PrayerDateModelImpl>
    implements _$$PrayerDateModelImplCopyWith<$Res> {
  __$$PrayerDateModelImplCopyWithImpl(
    _$PrayerDateModelImpl _value,
    $Res Function(_$PrayerDateModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? readable = freezed,
    Object? timestamp = freezed,
    Object? hijri = freezed,
    Object? gregorian = freezed,
  }) {
    return _then(
      _$PrayerDateModelImpl(
        readable: freezed == readable
            ? _value.readable
            : readable // ignore: cast_nullable_to_non_nullable
                  as String?,
        timestamp: freezed == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as String?,
        hijri: freezed == hijri
            ? _value.hijri
            : hijri // ignore: cast_nullable_to_non_nullable
                  as PrayerDateHijriModel?,
        gregorian: freezed == gregorian
            ? _value.gregorian
            : gregorian // ignore: cast_nullable_to_non_nullable
                  as PrayerDateGregorianModel?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerDateModelImpl implements _PrayerDateModel {
  const _$PrayerDateModelImpl({
    this.readable,
    this.timestamp,
    @JsonKey(name: 'hijri') this.hijri,
    @JsonKey(name: 'gregorian') this.gregorian,
  });

  factory _$PrayerDateModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerDateModelImplFromJson(json);

  @override
  final String? readable;
  @override
  final String? timestamp;
  @override
  @JsonKey(name: 'hijri')
  final PrayerDateHijriModel? hijri;
  @override
  @JsonKey(name: 'gregorian')
  final PrayerDateGregorianModel? gregorian;

  @override
  String toString() {
    return 'PrayerDateModel(readable: $readable, timestamp: $timestamp, hijri: $hijri, gregorian: $gregorian)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateModelImpl &&
            (identical(other.readable, readable) ||
                other.readable == readable) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.hijri, hijri) || other.hijri == hijri) &&
            (identical(other.gregorian, gregorian) ||
                other.gregorian == gregorian));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, readable, timestamp, hijri, gregorian);

  /// Create a copy of PrayerDateModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateModelImplCopyWith<_$PrayerDateModelImpl> get copyWith =>
      __$$PrayerDateModelImplCopyWithImpl<_$PrayerDateModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerDateModelImplToJson(this);
  }
}

abstract class _PrayerDateModel implements PrayerDateModel {
  const factory _PrayerDateModel({
    final String? readable,
    final String? timestamp,
    @JsonKey(name: 'hijri') final PrayerDateHijriModel? hijri,
    @JsonKey(name: 'gregorian') final PrayerDateGregorianModel? gregorian,
  }) = _$PrayerDateModelImpl;

  factory _PrayerDateModel.fromJson(Map<String, dynamic> json) =
      _$PrayerDateModelImpl.fromJson;

  @override
  String? get readable;
  @override
  String? get timestamp;
  @override
  @JsonKey(name: 'hijri')
  PrayerDateHijriModel? get hijri;
  @override
  @JsonKey(name: 'gregorian')
  PrayerDateGregorianModel? get gregorian;

  /// Create a copy of PrayerDateModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateModelImplCopyWith<_$PrayerDateModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrayerDateHijriModel _$PrayerDateHijriModelFromJson(Map<String, dynamic> json) {
  return _PrayerDateHijriModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerDateHijriModel {
  String? get date => throw _privateConstructorUsedError;
  String? get format => throw _privateConstructorUsedError;
  String? get day => throw _privateConstructorUsedError;
  @JsonKey(name: 'weekday')
  PrayerDateWeekdayModel? get weekday => throw _privateConstructorUsedError;
  @JsonKey(name: 'month')
  PrayerDateMonthModel? get month => throw _privateConstructorUsedError;
  String? get year => throw _privateConstructorUsedError;

  /// Serializes this PrayerDateHijriModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateHijriModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateHijriModelCopyWith<PrayerDateHijriModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateHijriModelCopyWith<$Res> {
  factory $PrayerDateHijriModelCopyWith(
    PrayerDateHijriModel value,
    $Res Function(PrayerDateHijriModel) then,
  ) = _$PrayerDateHijriModelCopyWithImpl<$Res, PrayerDateHijriModel>;
  @useResult
  $Res call({
    String? date,
    String? format,
    String? day,
    @JsonKey(name: 'weekday') PrayerDateWeekdayModel? weekday,
    @JsonKey(name: 'month') PrayerDateMonthModel? month,
    String? year,
  });

  $PrayerDateWeekdayModelCopyWith<$Res>? get weekday;
  $PrayerDateMonthModelCopyWith<$Res>? get month;
}

/// @nodoc
class _$PrayerDateHijriModelCopyWithImpl<
  $Res,
  $Val extends PrayerDateHijriModel
>
    implements $PrayerDateHijriModelCopyWith<$Res> {
  _$PrayerDateHijriModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateHijriModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? format = freezed,
    Object? day = freezed,
    Object? weekday = freezed,
    Object? month = freezed,
    Object? year = freezed,
  }) {
    return _then(
      _value.copyWith(
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String?,
            format: freezed == format
                ? _value.format
                : format // ignore: cast_nullable_to_non_nullable
                      as String?,
            day: freezed == day
                ? _value.day
                : day // ignore: cast_nullable_to_non_nullable
                      as String?,
            weekday: freezed == weekday
                ? _value.weekday
                : weekday // ignore: cast_nullable_to_non_nullable
                      as PrayerDateWeekdayModel?,
            month: freezed == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as PrayerDateMonthModel?,
            year: freezed == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerDateHijriModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateWeekdayModelCopyWith<$Res>? get weekday {
    if (_value.weekday == null) {
      return null;
    }

    return $PrayerDateWeekdayModelCopyWith<$Res>(_value.weekday!, (value) {
      return _then(_value.copyWith(weekday: value) as $Val);
    });
  }

  /// Create a copy of PrayerDateHijriModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateMonthModelCopyWith<$Res>? get month {
    if (_value.month == null) {
      return null;
    }

    return $PrayerDateMonthModelCopyWith<$Res>(_value.month!, (value) {
      return _then(_value.copyWith(month: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerDateHijriModelImplCopyWith<$Res>
    implements $PrayerDateHijriModelCopyWith<$Res> {
  factory _$$PrayerDateHijriModelImplCopyWith(
    _$PrayerDateHijriModelImpl value,
    $Res Function(_$PrayerDateHijriModelImpl) then,
  ) = __$$PrayerDateHijriModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? date,
    String? format,
    String? day,
    @JsonKey(name: 'weekday') PrayerDateWeekdayModel? weekday,
    @JsonKey(name: 'month') PrayerDateMonthModel? month,
    String? year,
  });

  @override
  $PrayerDateWeekdayModelCopyWith<$Res>? get weekday;
  @override
  $PrayerDateMonthModelCopyWith<$Res>? get month;
}

/// @nodoc
class __$$PrayerDateHijriModelImplCopyWithImpl<$Res>
    extends _$PrayerDateHijriModelCopyWithImpl<$Res, _$PrayerDateHijriModelImpl>
    implements _$$PrayerDateHijriModelImplCopyWith<$Res> {
  __$$PrayerDateHijriModelImplCopyWithImpl(
    _$PrayerDateHijriModelImpl _value,
    $Res Function(_$PrayerDateHijriModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateHijriModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? format = freezed,
    Object? day = freezed,
    Object? weekday = freezed,
    Object? month = freezed,
    Object? year = freezed,
  }) {
    return _then(
      _$PrayerDateHijriModelImpl(
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String?,
        format: freezed == format
            ? _value.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String?,
        day: freezed == day
            ? _value.day
            : day // ignore: cast_nullable_to_non_nullable
                  as String?,
        weekday: freezed == weekday
            ? _value.weekday
            : weekday // ignore: cast_nullable_to_non_nullable
                  as PrayerDateWeekdayModel?,
        month: freezed == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as PrayerDateMonthModel?,
        year: freezed == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerDateHijriModelImpl implements _PrayerDateHijriModel {
  const _$PrayerDateHijriModelImpl({
    this.date,
    this.format,
    this.day,
    @JsonKey(name: 'weekday') this.weekday,
    @JsonKey(name: 'month') this.month,
    this.year,
  });

  factory _$PrayerDateHijriModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerDateHijriModelImplFromJson(json);

  @override
  final String? date;
  @override
  final String? format;
  @override
  final String? day;
  @override
  @JsonKey(name: 'weekday')
  final PrayerDateWeekdayModel? weekday;
  @override
  @JsonKey(name: 'month')
  final PrayerDateMonthModel? month;
  @override
  final String? year;

  @override
  String toString() {
    return 'PrayerDateHijriModel(date: $date, format: $format, day: $day, weekday: $weekday, month: $month, year: $year)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateHijriModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.weekday, weekday) || other.weekday == weekday) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.year, year) || other.year == year));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, date, format, day, weekday, month, year);

  /// Create a copy of PrayerDateHijriModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateHijriModelImplCopyWith<_$PrayerDateHijriModelImpl>
  get copyWith =>
      __$$PrayerDateHijriModelImplCopyWithImpl<_$PrayerDateHijriModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerDateHijriModelImplToJson(this);
  }
}

abstract class _PrayerDateHijriModel implements PrayerDateHijriModel {
  const factory _PrayerDateHijriModel({
    final String? date,
    final String? format,
    final String? day,
    @JsonKey(name: 'weekday') final PrayerDateWeekdayModel? weekday,
    @JsonKey(name: 'month') final PrayerDateMonthModel? month,
    final String? year,
  }) = _$PrayerDateHijriModelImpl;

  factory _PrayerDateHijriModel.fromJson(Map<String, dynamic> json) =
      _$PrayerDateHijriModelImpl.fromJson;

  @override
  String? get date;
  @override
  String? get format;
  @override
  String? get day;
  @override
  @JsonKey(name: 'weekday')
  PrayerDateWeekdayModel? get weekday;
  @override
  @JsonKey(name: 'month')
  PrayerDateMonthModel? get month;
  @override
  String? get year;

  /// Create a copy of PrayerDateHijriModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateHijriModelImplCopyWith<_$PrayerDateHijriModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PrayerDateGregorianModel _$PrayerDateGregorianModelFromJson(
  Map<String, dynamic> json,
) {
  return _PrayerDateGregorianModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerDateGregorianModel {
  String? get date => throw _privateConstructorUsedError;
  String? get format => throw _privateConstructorUsedError;
  String? get day => throw _privateConstructorUsedError;
  @JsonKey(name: 'weekday')
  PrayerDateWeekdayModel? get weekday => throw _privateConstructorUsedError;
  @JsonKey(name: 'month')
  PrayerDateMonthModel? get month => throw _privateConstructorUsedError;
  String? get year => throw _privateConstructorUsedError;

  /// Serializes this PrayerDateGregorianModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateGregorianModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateGregorianModelCopyWith<PrayerDateGregorianModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateGregorianModelCopyWith<$Res> {
  factory $PrayerDateGregorianModelCopyWith(
    PrayerDateGregorianModel value,
    $Res Function(PrayerDateGregorianModel) then,
  ) = _$PrayerDateGregorianModelCopyWithImpl<$Res, PrayerDateGregorianModel>;
  @useResult
  $Res call({
    String? date,
    String? format,
    String? day,
    @JsonKey(name: 'weekday') PrayerDateWeekdayModel? weekday,
    @JsonKey(name: 'month') PrayerDateMonthModel? month,
    String? year,
  });

  $PrayerDateWeekdayModelCopyWith<$Res>? get weekday;
  $PrayerDateMonthModelCopyWith<$Res>? get month;
}

/// @nodoc
class _$PrayerDateGregorianModelCopyWithImpl<
  $Res,
  $Val extends PrayerDateGregorianModel
>
    implements $PrayerDateGregorianModelCopyWith<$Res> {
  _$PrayerDateGregorianModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateGregorianModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? format = freezed,
    Object? day = freezed,
    Object? weekday = freezed,
    Object? month = freezed,
    Object? year = freezed,
  }) {
    return _then(
      _value.copyWith(
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String?,
            format: freezed == format
                ? _value.format
                : format // ignore: cast_nullable_to_non_nullable
                      as String?,
            day: freezed == day
                ? _value.day
                : day // ignore: cast_nullable_to_non_nullable
                      as String?,
            weekday: freezed == weekday
                ? _value.weekday
                : weekday // ignore: cast_nullable_to_non_nullable
                      as PrayerDateWeekdayModel?,
            month: freezed == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as PrayerDateMonthModel?,
            year: freezed == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerDateGregorianModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateWeekdayModelCopyWith<$Res>? get weekday {
    if (_value.weekday == null) {
      return null;
    }

    return $PrayerDateWeekdayModelCopyWith<$Res>(_value.weekday!, (value) {
      return _then(_value.copyWith(weekday: value) as $Val);
    });
  }

  /// Create a copy of PrayerDateGregorianModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateMonthModelCopyWith<$Res>? get month {
    if (_value.month == null) {
      return null;
    }

    return $PrayerDateMonthModelCopyWith<$Res>(_value.month!, (value) {
      return _then(_value.copyWith(month: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerDateGregorianModelImplCopyWith<$Res>
    implements $PrayerDateGregorianModelCopyWith<$Res> {
  factory _$$PrayerDateGregorianModelImplCopyWith(
    _$PrayerDateGregorianModelImpl value,
    $Res Function(_$PrayerDateGregorianModelImpl) then,
  ) = __$$PrayerDateGregorianModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? date,
    String? format,
    String? day,
    @JsonKey(name: 'weekday') PrayerDateWeekdayModel? weekday,
    @JsonKey(name: 'month') PrayerDateMonthModel? month,
    String? year,
  });

  @override
  $PrayerDateWeekdayModelCopyWith<$Res>? get weekday;
  @override
  $PrayerDateMonthModelCopyWith<$Res>? get month;
}

/// @nodoc
class __$$PrayerDateGregorianModelImplCopyWithImpl<$Res>
    extends
        _$PrayerDateGregorianModelCopyWithImpl<
          $Res,
          _$PrayerDateGregorianModelImpl
        >
    implements _$$PrayerDateGregorianModelImplCopyWith<$Res> {
  __$$PrayerDateGregorianModelImplCopyWithImpl(
    _$PrayerDateGregorianModelImpl _value,
    $Res Function(_$PrayerDateGregorianModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateGregorianModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? format = freezed,
    Object? day = freezed,
    Object? weekday = freezed,
    Object? month = freezed,
    Object? year = freezed,
  }) {
    return _then(
      _$PrayerDateGregorianModelImpl(
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String?,
        format: freezed == format
            ? _value.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String?,
        day: freezed == day
            ? _value.day
            : day // ignore: cast_nullable_to_non_nullable
                  as String?,
        weekday: freezed == weekday
            ? _value.weekday
            : weekday // ignore: cast_nullable_to_non_nullable
                  as PrayerDateWeekdayModel?,
        month: freezed == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as PrayerDateMonthModel?,
        year: freezed == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerDateGregorianModelImpl implements _PrayerDateGregorianModel {
  const _$PrayerDateGregorianModelImpl({
    this.date,
    this.format,
    this.day,
    @JsonKey(name: 'weekday') this.weekday,
    @JsonKey(name: 'month') this.month,
    this.year,
  });

  factory _$PrayerDateGregorianModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerDateGregorianModelImplFromJson(json);

  @override
  final String? date;
  @override
  final String? format;
  @override
  final String? day;
  @override
  @JsonKey(name: 'weekday')
  final PrayerDateWeekdayModel? weekday;
  @override
  @JsonKey(name: 'month')
  final PrayerDateMonthModel? month;
  @override
  final String? year;

  @override
  String toString() {
    return 'PrayerDateGregorianModel(date: $date, format: $format, day: $day, weekday: $weekday, month: $month, year: $year)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateGregorianModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.weekday, weekday) || other.weekday == weekday) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.year, year) || other.year == year));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, date, format, day, weekday, month, year);

  /// Create a copy of PrayerDateGregorianModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateGregorianModelImplCopyWith<_$PrayerDateGregorianModelImpl>
  get copyWith =>
      __$$PrayerDateGregorianModelImplCopyWithImpl<
        _$PrayerDateGregorianModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerDateGregorianModelImplToJson(this);
  }
}

abstract class _PrayerDateGregorianModel implements PrayerDateGregorianModel {
  const factory _PrayerDateGregorianModel({
    final String? date,
    final String? format,
    final String? day,
    @JsonKey(name: 'weekday') final PrayerDateWeekdayModel? weekday,
    @JsonKey(name: 'month') final PrayerDateMonthModel? month,
    final String? year,
  }) = _$PrayerDateGregorianModelImpl;

  factory _PrayerDateGregorianModel.fromJson(Map<String, dynamic> json) =
      _$PrayerDateGregorianModelImpl.fromJson;

  @override
  String? get date;
  @override
  String? get format;
  @override
  String? get day;
  @override
  @JsonKey(name: 'weekday')
  PrayerDateWeekdayModel? get weekday;
  @override
  @JsonKey(name: 'month')
  PrayerDateMonthModel? get month;
  @override
  String? get year;

  /// Create a copy of PrayerDateGregorianModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateGregorianModelImplCopyWith<_$PrayerDateGregorianModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PrayerDateWeekdayModel _$PrayerDateWeekdayModelFromJson(
  Map<String, dynamic> json,
) {
  return _PrayerDateWeekdayModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerDateWeekdayModel {
  String? get en => throw _privateConstructorUsedError;
  String? get ar => throw _privateConstructorUsedError;

  /// Serializes this PrayerDateWeekdayModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateWeekdayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateWeekdayModelCopyWith<PrayerDateWeekdayModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateWeekdayModelCopyWith<$Res> {
  factory $PrayerDateWeekdayModelCopyWith(
    PrayerDateWeekdayModel value,
    $Res Function(PrayerDateWeekdayModel) then,
  ) = _$PrayerDateWeekdayModelCopyWithImpl<$Res, PrayerDateWeekdayModel>;
  @useResult
  $Res call({String? en, String? ar});
}

/// @nodoc
class _$PrayerDateWeekdayModelCopyWithImpl<
  $Res,
  $Val extends PrayerDateWeekdayModel
>
    implements $PrayerDateWeekdayModelCopyWith<$Res> {
  _$PrayerDateWeekdayModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateWeekdayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? en = freezed, Object? ar = freezed}) {
    return _then(
      _value.copyWith(
            en: freezed == en
                ? _value.en
                : en // ignore: cast_nullable_to_non_nullable
                      as String?,
            ar: freezed == ar
                ? _value.ar
                : ar // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrayerDateWeekdayModelImplCopyWith<$Res>
    implements $PrayerDateWeekdayModelCopyWith<$Res> {
  factory _$$PrayerDateWeekdayModelImplCopyWith(
    _$PrayerDateWeekdayModelImpl value,
    $Res Function(_$PrayerDateWeekdayModelImpl) then,
  ) = __$$PrayerDateWeekdayModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? en, String? ar});
}

/// @nodoc
class __$$PrayerDateWeekdayModelImplCopyWithImpl<$Res>
    extends
        _$PrayerDateWeekdayModelCopyWithImpl<$Res, _$PrayerDateWeekdayModelImpl>
    implements _$$PrayerDateWeekdayModelImplCopyWith<$Res> {
  __$$PrayerDateWeekdayModelImplCopyWithImpl(
    _$PrayerDateWeekdayModelImpl _value,
    $Res Function(_$PrayerDateWeekdayModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateWeekdayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? en = freezed, Object? ar = freezed}) {
    return _then(
      _$PrayerDateWeekdayModelImpl(
        en: freezed == en
            ? _value.en
            : en // ignore: cast_nullable_to_non_nullable
                  as String?,
        ar: freezed == ar
            ? _value.ar
            : ar // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerDateWeekdayModelImpl implements _PrayerDateWeekdayModel {
  const _$PrayerDateWeekdayModelImpl({this.en, this.ar});

  factory _$PrayerDateWeekdayModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerDateWeekdayModelImplFromJson(json);

  @override
  final String? en;
  @override
  final String? ar;

  @override
  String toString() {
    return 'PrayerDateWeekdayModel(en: $en, ar: $ar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateWeekdayModelImpl &&
            (identical(other.en, en) || other.en == en) &&
            (identical(other.ar, ar) || other.ar == ar));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, en, ar);

  /// Create a copy of PrayerDateWeekdayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateWeekdayModelImplCopyWith<_$PrayerDateWeekdayModelImpl>
  get copyWith =>
      __$$PrayerDateWeekdayModelImplCopyWithImpl<_$PrayerDateWeekdayModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerDateWeekdayModelImplToJson(this);
  }
}

abstract class _PrayerDateWeekdayModel implements PrayerDateWeekdayModel {
  const factory _PrayerDateWeekdayModel({final String? en, final String? ar}) =
      _$PrayerDateWeekdayModelImpl;

  factory _PrayerDateWeekdayModel.fromJson(Map<String, dynamic> json) =
      _$PrayerDateWeekdayModelImpl.fromJson;

  @override
  String? get en;
  @override
  String? get ar;

  /// Create a copy of PrayerDateWeekdayModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateWeekdayModelImplCopyWith<_$PrayerDateWeekdayModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PrayerDateMonthModel _$PrayerDateMonthModelFromJson(Map<String, dynamic> json) {
  return _PrayerDateMonthModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerDateMonthModel {
  int? get number => throw _privateConstructorUsedError;
  String? get en => throw _privateConstructorUsedError;
  String? get ar => throw _privateConstructorUsedError;

  /// Serializes this PrayerDateMonthModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateMonthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateMonthModelCopyWith<PrayerDateMonthModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateMonthModelCopyWith<$Res> {
  factory $PrayerDateMonthModelCopyWith(
    PrayerDateMonthModel value,
    $Res Function(PrayerDateMonthModel) then,
  ) = _$PrayerDateMonthModelCopyWithImpl<$Res, PrayerDateMonthModel>;
  @useResult
  $Res call({int? number, String? en, String? ar});
}

/// @nodoc
class _$PrayerDateMonthModelCopyWithImpl<
  $Res,
  $Val extends PrayerDateMonthModel
>
    implements $PrayerDateMonthModelCopyWith<$Res> {
  _$PrayerDateMonthModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateMonthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = freezed,
    Object? en = freezed,
    Object? ar = freezed,
  }) {
    return _then(
      _value.copyWith(
            number: freezed == number
                ? _value.number
                : number // ignore: cast_nullable_to_non_nullable
                      as int?,
            en: freezed == en
                ? _value.en
                : en // ignore: cast_nullable_to_non_nullable
                      as String?,
            ar: freezed == ar
                ? _value.ar
                : ar // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrayerDateMonthModelImplCopyWith<$Res>
    implements $PrayerDateMonthModelCopyWith<$Res> {
  factory _$$PrayerDateMonthModelImplCopyWith(
    _$PrayerDateMonthModelImpl value,
    $Res Function(_$PrayerDateMonthModelImpl) then,
  ) = __$$PrayerDateMonthModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? number, String? en, String? ar});
}

/// @nodoc
class __$$PrayerDateMonthModelImplCopyWithImpl<$Res>
    extends _$PrayerDateMonthModelCopyWithImpl<$Res, _$PrayerDateMonthModelImpl>
    implements _$$PrayerDateMonthModelImplCopyWith<$Res> {
  __$$PrayerDateMonthModelImplCopyWithImpl(
    _$PrayerDateMonthModelImpl _value,
    $Res Function(_$PrayerDateMonthModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateMonthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = freezed,
    Object? en = freezed,
    Object? ar = freezed,
  }) {
    return _then(
      _$PrayerDateMonthModelImpl(
        number: freezed == number
            ? _value.number
            : number // ignore: cast_nullable_to_non_nullable
                  as int?,
        en: freezed == en
            ? _value.en
            : en // ignore: cast_nullable_to_non_nullable
                  as String?,
        ar: freezed == ar
            ? _value.ar
            : ar // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerDateMonthModelImpl implements _PrayerDateMonthModel {
  const _$PrayerDateMonthModelImpl({this.number, this.en, this.ar});

  factory _$PrayerDateMonthModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerDateMonthModelImplFromJson(json);

  @override
  final int? number;
  @override
  final String? en;
  @override
  final String? ar;

  @override
  String toString() {
    return 'PrayerDateMonthModel(number: $number, en: $en, ar: $ar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateMonthModelImpl &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.en, en) || other.en == en) &&
            (identical(other.ar, ar) || other.ar == ar));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, number, en, ar);

  /// Create a copy of PrayerDateMonthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateMonthModelImplCopyWith<_$PrayerDateMonthModelImpl>
  get copyWith =>
      __$$PrayerDateMonthModelImplCopyWithImpl<_$PrayerDateMonthModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerDateMonthModelImplToJson(this);
  }
}

abstract class _PrayerDateMonthModel implements PrayerDateMonthModel {
  const factory _PrayerDateMonthModel({
    final int? number,
    final String? en,
    final String? ar,
  }) = _$PrayerDateMonthModelImpl;

  factory _PrayerDateMonthModel.fromJson(Map<String, dynamic> json) =
      _$PrayerDateMonthModelImpl.fromJson;

  @override
  int? get number;
  @override
  String? get en;
  @override
  String? get ar;

  /// Create a copy of PrayerDateMonthModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateMonthModelImplCopyWith<_$PrayerDateMonthModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PrayerMetaModel _$PrayerMetaModelFromJson(Map<String, dynamic> json) {
  return _PrayerMetaModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerMetaModel {
  String? get timezone => throw _privateConstructorUsedError;
  @JsonKey(name: 'method')
  PrayerMethodModel? get method => throw _privateConstructorUsedError;
  String? get school => throw _privateConstructorUsedError;

  /// Serializes this PrayerMetaModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerMetaModelCopyWith<PrayerMetaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerMetaModelCopyWith<$Res> {
  factory $PrayerMetaModelCopyWith(
    PrayerMetaModel value,
    $Res Function(PrayerMetaModel) then,
  ) = _$PrayerMetaModelCopyWithImpl<$Res, PrayerMetaModel>;
  @useResult
  $Res call({
    String? timezone,
    @JsonKey(name: 'method') PrayerMethodModel? method,
    String? school,
  });

  $PrayerMethodModelCopyWith<$Res>? get method;
}

/// @nodoc
class _$PrayerMetaModelCopyWithImpl<$Res, $Val extends PrayerMetaModel>
    implements $PrayerMetaModelCopyWith<$Res> {
  _$PrayerMetaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezone = freezed,
    Object? method = freezed,
    Object? school = freezed,
  }) {
    return _then(
      _value.copyWith(
            timezone: freezed == timezone
                ? _value.timezone
                : timezone // ignore: cast_nullable_to_non_nullable
                      as String?,
            method: freezed == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as PrayerMethodModel?,
            school: freezed == school
                ? _value.school
                : school // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerMethodModelCopyWith<$Res>? get method {
    if (_value.method == null) {
      return null;
    }

    return $PrayerMethodModelCopyWith<$Res>(_value.method!, (value) {
      return _then(_value.copyWith(method: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerMetaModelImplCopyWith<$Res>
    implements $PrayerMetaModelCopyWith<$Res> {
  factory _$$PrayerMetaModelImplCopyWith(
    _$PrayerMetaModelImpl value,
    $Res Function(_$PrayerMetaModelImpl) then,
  ) = __$$PrayerMetaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? timezone,
    @JsonKey(name: 'method') PrayerMethodModel? method,
    String? school,
  });

  @override
  $PrayerMethodModelCopyWith<$Res>? get method;
}

/// @nodoc
class __$$PrayerMetaModelImplCopyWithImpl<$Res>
    extends _$PrayerMetaModelCopyWithImpl<$Res, _$PrayerMetaModelImpl>
    implements _$$PrayerMetaModelImplCopyWith<$Res> {
  __$$PrayerMetaModelImplCopyWithImpl(
    _$PrayerMetaModelImpl _value,
    $Res Function(_$PrayerMetaModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezone = freezed,
    Object? method = freezed,
    Object? school = freezed,
  }) {
    return _then(
      _$PrayerMetaModelImpl(
        timezone: freezed == timezone
            ? _value.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String?,
        method: freezed == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as PrayerMethodModel?,
        school: freezed == school
            ? _value.school
            : school // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerMetaModelImpl implements _PrayerMetaModel {
  const _$PrayerMetaModelImpl({
    this.timezone,
    @JsonKey(name: 'method') this.method,
    this.school,
  });

  factory _$PrayerMetaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerMetaModelImplFromJson(json);

  @override
  final String? timezone;
  @override
  @JsonKey(name: 'method')
  final PrayerMethodModel? method;
  @override
  final String? school;

  @override
  String toString() {
    return 'PrayerMetaModel(timezone: $timezone, method: $method, school: $school)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerMetaModelImpl &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.school, school) || other.school == school));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timezone, method, school);

  /// Create a copy of PrayerMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerMetaModelImplCopyWith<_$PrayerMetaModelImpl> get copyWith =>
      __$$PrayerMetaModelImplCopyWithImpl<_$PrayerMetaModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerMetaModelImplToJson(this);
  }
}

abstract class _PrayerMetaModel implements PrayerMetaModel {
  const factory _PrayerMetaModel({
    final String? timezone,
    @JsonKey(name: 'method') final PrayerMethodModel? method,
    final String? school,
  }) = _$PrayerMetaModelImpl;

  factory _PrayerMetaModel.fromJson(Map<String, dynamic> json) =
      _$PrayerMetaModelImpl.fromJson;

  @override
  String? get timezone;
  @override
  @JsonKey(name: 'method')
  PrayerMethodModel? get method;
  @override
  String? get school;

  /// Create a copy of PrayerMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerMetaModelImplCopyWith<_$PrayerMetaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrayerMethodModel _$PrayerMethodModelFromJson(Map<String, dynamic> json) {
  return _PrayerMethodModel.fromJson(json);
}

/// @nodoc
mixin _$PrayerMethodModel {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;

  /// Serializes this PrayerMethodModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrayerMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerMethodModelCopyWith<PrayerMethodModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerMethodModelCopyWith<$Res> {
  factory $PrayerMethodModelCopyWith(
    PrayerMethodModel value,
    $Res Function(PrayerMethodModel) then,
  ) = _$PrayerMethodModelCopyWithImpl<$Res, PrayerMethodModel>;
  @useResult
  $Res call({int? id, String? name});
}

/// @nodoc
class _$PrayerMethodModelCopyWithImpl<$Res, $Val extends PrayerMethodModel>
    implements $PrayerMethodModelCopyWith<$Res> {
  _$PrayerMethodModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = freezed, Object? name = freezed}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrayerMethodModelImplCopyWith<$Res>
    implements $PrayerMethodModelCopyWith<$Res> {
  factory _$$PrayerMethodModelImplCopyWith(
    _$PrayerMethodModelImpl value,
    $Res Function(_$PrayerMethodModelImpl) then,
  ) = __$$PrayerMethodModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? id, String? name});
}

/// @nodoc
class __$$PrayerMethodModelImplCopyWithImpl<$Res>
    extends _$PrayerMethodModelCopyWithImpl<$Res, _$PrayerMethodModelImpl>
    implements _$$PrayerMethodModelImplCopyWith<$Res> {
  __$$PrayerMethodModelImplCopyWithImpl(
    _$PrayerMethodModelImpl _value,
    $Res Function(_$PrayerMethodModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = freezed, Object? name = freezed}) {
    return _then(
      _$PrayerMethodModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerMethodModelImpl implements _PrayerMethodModel {
  const _$PrayerMethodModelImpl({this.id, this.name});

  factory _$PrayerMethodModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerMethodModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String? name;

  @override
  String toString() {
    return 'PrayerMethodModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerMethodModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of PrayerMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerMethodModelImplCopyWith<_$PrayerMethodModelImpl> get copyWith =>
      __$$PrayerMethodModelImplCopyWithImpl<_$PrayerMethodModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerMethodModelImplToJson(this);
  }
}

abstract class _PrayerMethodModel implements PrayerMethodModel {
  const factory _PrayerMethodModel({final int? id, final String? name}) =
      _$PrayerMethodModelImpl;

  factory _PrayerMethodModel.fromJson(Map<String, dynamic> json) =
      _$PrayerMethodModelImpl.fromJson;

  @override
  int? get id;
  @override
  String? get name;

  /// Create a copy of PrayerMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerMethodModelImplCopyWith<_$PrayerMethodModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

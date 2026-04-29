// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prayer_times_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PrayerResponseEntity {
  PrayerTimesDataEntity get data => throw _privateConstructorUsedError;

  /// Create a copy of PrayerResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerResponseEntityCopyWith<PrayerResponseEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerResponseEntityCopyWith<$Res> {
  factory $PrayerResponseEntityCopyWith(
    PrayerResponseEntity value,
    $Res Function(PrayerResponseEntity) then,
  ) = _$PrayerResponseEntityCopyWithImpl<$Res, PrayerResponseEntity>;
  @useResult
  $Res call({PrayerTimesDataEntity data});

  $PrayerTimesDataEntityCopyWith<$Res> get data;
}

/// @nodoc
class _$PrayerResponseEntityCopyWithImpl<
  $Res,
  $Val extends PrayerResponseEntity
>
    implements $PrayerResponseEntityCopyWith<$Res> {
  _$PrayerResponseEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null}) {
    return _then(
      _value.copyWith(
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as PrayerTimesDataEntity,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerTimesDataEntityCopyWith<$Res> get data {
    return $PrayerTimesDataEntityCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerResponseEntityImplCopyWith<$Res>
    implements $PrayerResponseEntityCopyWith<$Res> {
  factory _$$PrayerResponseEntityImplCopyWith(
    _$PrayerResponseEntityImpl value,
    $Res Function(_$PrayerResponseEntityImpl) then,
  ) = __$$PrayerResponseEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PrayerTimesDataEntity data});

  @override
  $PrayerTimesDataEntityCopyWith<$Res> get data;
}

/// @nodoc
class __$$PrayerResponseEntityImplCopyWithImpl<$Res>
    extends _$PrayerResponseEntityCopyWithImpl<$Res, _$PrayerResponseEntityImpl>
    implements _$$PrayerResponseEntityImplCopyWith<$Res> {
  __$$PrayerResponseEntityImplCopyWithImpl(
    _$PrayerResponseEntityImpl _value,
    $Res Function(_$PrayerResponseEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null}) {
    return _then(
      _$PrayerResponseEntityImpl(
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as PrayerTimesDataEntity,
      ),
    );
  }
}

/// @nodoc

class _$PrayerResponseEntityImpl implements _PrayerResponseEntity {
  const _$PrayerResponseEntityImpl({required this.data});

  @override
  final PrayerTimesDataEntity data;

  @override
  String toString() {
    return 'PrayerResponseEntity(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerResponseEntityImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of PrayerResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerResponseEntityImplCopyWith<_$PrayerResponseEntityImpl>
  get copyWith =>
      __$$PrayerResponseEntityImplCopyWithImpl<_$PrayerResponseEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _PrayerResponseEntity implements PrayerResponseEntity {
  const factory _PrayerResponseEntity({
    required final PrayerTimesDataEntity data,
  }) = _$PrayerResponseEntityImpl;

  @override
  PrayerTimesDataEntity get data;

  /// Create a copy of PrayerResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerResponseEntityImplCopyWith<_$PrayerResponseEntityImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PrayerTimesDataEntity {
  PrayerTimingsEntity get timings => throw _privateConstructorUsedError;
  PrayerDateEntity get date => throw _privateConstructorUsedError;
  PrayerMetaEntity get meta => throw _privateConstructorUsedError;

  /// Create a copy of PrayerTimesDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerTimesDataEntityCopyWith<PrayerTimesDataEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerTimesDataEntityCopyWith<$Res> {
  factory $PrayerTimesDataEntityCopyWith(
    PrayerTimesDataEntity value,
    $Res Function(PrayerTimesDataEntity) then,
  ) = _$PrayerTimesDataEntityCopyWithImpl<$Res, PrayerTimesDataEntity>;
  @useResult
  $Res call({
    PrayerTimingsEntity timings,
    PrayerDateEntity date,
    PrayerMetaEntity meta,
  });

  $PrayerTimingsEntityCopyWith<$Res> get timings;
  $PrayerDateEntityCopyWith<$Res> get date;
  $PrayerMetaEntityCopyWith<$Res> get meta;
}

/// @nodoc
class _$PrayerTimesDataEntityCopyWithImpl<
  $Res,
  $Val extends PrayerTimesDataEntity
>
    implements $PrayerTimesDataEntityCopyWith<$Res> {
  _$PrayerTimesDataEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerTimesDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timings = null,
    Object? date = null,
    Object? meta = null,
  }) {
    return _then(
      _value.copyWith(
            timings: null == timings
                ? _value.timings
                : timings // ignore: cast_nullable_to_non_nullable
                      as PrayerTimingsEntity,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as PrayerDateEntity,
            meta: null == meta
                ? _value.meta
                : meta // ignore: cast_nullable_to_non_nullable
                      as PrayerMetaEntity,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerTimesDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerTimingsEntityCopyWith<$Res> get timings {
    return $PrayerTimingsEntityCopyWith<$Res>(_value.timings, (value) {
      return _then(_value.copyWith(timings: value) as $Val);
    });
  }

  /// Create a copy of PrayerTimesDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateEntityCopyWith<$Res> get date {
    return $PrayerDateEntityCopyWith<$Res>(_value.date, (value) {
      return _then(_value.copyWith(date: value) as $Val);
    });
  }

  /// Create a copy of PrayerTimesDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerMetaEntityCopyWith<$Res> get meta {
    return $PrayerMetaEntityCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerTimesDataEntityImplCopyWith<$Res>
    implements $PrayerTimesDataEntityCopyWith<$Res> {
  factory _$$PrayerTimesDataEntityImplCopyWith(
    _$PrayerTimesDataEntityImpl value,
    $Res Function(_$PrayerTimesDataEntityImpl) then,
  ) = __$$PrayerTimesDataEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    PrayerTimingsEntity timings,
    PrayerDateEntity date,
    PrayerMetaEntity meta,
  });

  @override
  $PrayerTimingsEntityCopyWith<$Res> get timings;
  @override
  $PrayerDateEntityCopyWith<$Res> get date;
  @override
  $PrayerMetaEntityCopyWith<$Res> get meta;
}

/// @nodoc
class __$$PrayerTimesDataEntityImplCopyWithImpl<$Res>
    extends
        _$PrayerTimesDataEntityCopyWithImpl<$Res, _$PrayerTimesDataEntityImpl>
    implements _$$PrayerTimesDataEntityImplCopyWith<$Res> {
  __$$PrayerTimesDataEntityImplCopyWithImpl(
    _$PrayerTimesDataEntityImpl _value,
    $Res Function(_$PrayerTimesDataEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerTimesDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timings = null,
    Object? date = null,
    Object? meta = null,
  }) {
    return _then(
      _$PrayerTimesDataEntityImpl(
        timings: null == timings
            ? _value.timings
            : timings // ignore: cast_nullable_to_non_nullable
                  as PrayerTimingsEntity,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as PrayerDateEntity,
        meta: null == meta
            ? _value.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as PrayerMetaEntity,
      ),
    );
  }
}

/// @nodoc

class _$PrayerTimesDataEntityImpl implements _PrayerTimesDataEntity {
  const _$PrayerTimesDataEntityImpl({
    required this.timings,
    required this.date,
    required this.meta,
  });

  @override
  final PrayerTimingsEntity timings;
  @override
  final PrayerDateEntity date;
  @override
  final PrayerMetaEntity meta;

  @override
  String toString() {
    return 'PrayerTimesDataEntity(timings: $timings, date: $date, meta: $meta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerTimesDataEntityImpl &&
            (identical(other.timings, timings) || other.timings == timings) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @override
  int get hashCode => Object.hash(runtimeType, timings, date, meta);

  /// Create a copy of PrayerTimesDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerTimesDataEntityImplCopyWith<_$PrayerTimesDataEntityImpl>
  get copyWith =>
      __$$PrayerTimesDataEntityImplCopyWithImpl<_$PrayerTimesDataEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _PrayerTimesDataEntity implements PrayerTimesDataEntity {
  const factory _PrayerTimesDataEntity({
    required final PrayerTimingsEntity timings,
    required final PrayerDateEntity date,
    required final PrayerMetaEntity meta,
  }) = _$PrayerTimesDataEntityImpl;

  @override
  PrayerTimingsEntity get timings;
  @override
  PrayerDateEntity get date;
  @override
  PrayerMetaEntity get meta;

  /// Create a copy of PrayerTimesDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerTimesDataEntityImplCopyWith<_$PrayerTimesDataEntityImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PrayerTimingsEntity {
  String get fajr => throw _privateConstructorUsedError;
  String get sunrise => throw _privateConstructorUsedError;
  String get dhuhr => throw _privateConstructorUsedError;
  String get asr => throw _privateConstructorUsedError;
  String get sunset => throw _privateConstructorUsedError;
  String get maghrib => throw _privateConstructorUsedError;
  String get isha => throw _privateConstructorUsedError;
  String get imsak => throw _privateConstructorUsedError;
  String get midnight => throw _privateConstructorUsedError;
  String get firstthird => throw _privateConstructorUsedError;
  String get lastthird => throw _privateConstructorUsedError;

  /// Create a copy of PrayerTimingsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerTimingsEntityCopyWith<PrayerTimingsEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerTimingsEntityCopyWith<$Res> {
  factory $PrayerTimingsEntityCopyWith(
    PrayerTimingsEntity value,
    $Res Function(PrayerTimingsEntity) then,
  ) = _$PrayerTimingsEntityCopyWithImpl<$Res, PrayerTimingsEntity>;
  @useResult
  $Res call({
    String fajr,
    String sunrise,
    String dhuhr,
    String asr,
    String sunset,
    String maghrib,
    String isha,
    String imsak,
    String midnight,
    String firstthird,
    String lastthird,
  });
}

/// @nodoc
class _$PrayerTimingsEntityCopyWithImpl<$Res, $Val extends PrayerTimingsEntity>
    implements $PrayerTimingsEntityCopyWith<$Res> {
  _$PrayerTimingsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerTimingsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fajr = null,
    Object? sunrise = null,
    Object? dhuhr = null,
    Object? asr = null,
    Object? sunset = null,
    Object? maghrib = null,
    Object? isha = null,
    Object? imsak = null,
    Object? midnight = null,
    Object? firstthird = null,
    Object? lastthird = null,
  }) {
    return _then(
      _value.copyWith(
            fajr: null == fajr
                ? _value.fajr
                : fajr // ignore: cast_nullable_to_non_nullable
                      as String,
            sunrise: null == sunrise
                ? _value.sunrise
                : sunrise // ignore: cast_nullable_to_non_nullable
                      as String,
            dhuhr: null == dhuhr
                ? _value.dhuhr
                : dhuhr // ignore: cast_nullable_to_non_nullable
                      as String,
            asr: null == asr
                ? _value.asr
                : asr // ignore: cast_nullable_to_non_nullable
                      as String,
            sunset: null == sunset
                ? _value.sunset
                : sunset // ignore: cast_nullable_to_non_nullable
                      as String,
            maghrib: null == maghrib
                ? _value.maghrib
                : maghrib // ignore: cast_nullable_to_non_nullable
                      as String,
            isha: null == isha
                ? _value.isha
                : isha // ignore: cast_nullable_to_non_nullable
                      as String,
            imsak: null == imsak
                ? _value.imsak
                : imsak // ignore: cast_nullable_to_non_nullable
                      as String,
            midnight: null == midnight
                ? _value.midnight
                : midnight // ignore: cast_nullable_to_non_nullable
                      as String,
            firstthird: null == firstthird
                ? _value.firstthird
                : firstthird // ignore: cast_nullable_to_non_nullable
                      as String,
            lastthird: null == lastthird
                ? _value.lastthird
                : lastthird // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrayerTimingsEntityImplCopyWith<$Res>
    implements $PrayerTimingsEntityCopyWith<$Res> {
  factory _$$PrayerTimingsEntityImplCopyWith(
    _$PrayerTimingsEntityImpl value,
    $Res Function(_$PrayerTimingsEntityImpl) then,
  ) = __$$PrayerTimingsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String fajr,
    String sunrise,
    String dhuhr,
    String asr,
    String sunset,
    String maghrib,
    String isha,
    String imsak,
    String midnight,
    String firstthird,
    String lastthird,
  });
}

/// @nodoc
class __$$PrayerTimingsEntityImplCopyWithImpl<$Res>
    extends _$PrayerTimingsEntityCopyWithImpl<$Res, _$PrayerTimingsEntityImpl>
    implements _$$PrayerTimingsEntityImplCopyWith<$Res> {
  __$$PrayerTimingsEntityImplCopyWithImpl(
    _$PrayerTimingsEntityImpl _value,
    $Res Function(_$PrayerTimingsEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerTimingsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fajr = null,
    Object? sunrise = null,
    Object? dhuhr = null,
    Object? asr = null,
    Object? sunset = null,
    Object? maghrib = null,
    Object? isha = null,
    Object? imsak = null,
    Object? midnight = null,
    Object? firstthird = null,
    Object? lastthird = null,
  }) {
    return _then(
      _$PrayerTimingsEntityImpl(
        fajr: null == fajr
            ? _value.fajr
            : fajr // ignore: cast_nullable_to_non_nullable
                  as String,
        sunrise: null == sunrise
            ? _value.sunrise
            : sunrise // ignore: cast_nullable_to_non_nullable
                  as String,
        dhuhr: null == dhuhr
            ? _value.dhuhr
            : dhuhr // ignore: cast_nullable_to_non_nullable
                  as String,
        asr: null == asr
            ? _value.asr
            : asr // ignore: cast_nullable_to_non_nullable
                  as String,
        sunset: null == sunset
            ? _value.sunset
            : sunset // ignore: cast_nullable_to_non_nullable
                  as String,
        maghrib: null == maghrib
            ? _value.maghrib
            : maghrib // ignore: cast_nullable_to_non_nullable
                  as String,
        isha: null == isha
            ? _value.isha
            : isha // ignore: cast_nullable_to_non_nullable
                  as String,
        imsak: null == imsak
            ? _value.imsak
            : imsak // ignore: cast_nullable_to_non_nullable
                  as String,
        midnight: null == midnight
            ? _value.midnight
            : midnight // ignore: cast_nullable_to_non_nullable
                  as String,
        firstthird: null == firstthird
            ? _value.firstthird
            : firstthird // ignore: cast_nullable_to_non_nullable
                  as String,
        lastthird: null == lastthird
            ? _value.lastthird
            : lastthird // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$PrayerTimingsEntityImpl implements _PrayerTimingsEntity {
  const _$PrayerTimingsEntityImpl({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.sunset,
    required this.maghrib,
    required this.isha,
    required this.imsak,
    required this.midnight,
    required this.firstthird,
    required this.lastthird,
  });

  @override
  final String fajr;
  @override
  final String sunrise;
  @override
  final String dhuhr;
  @override
  final String asr;
  @override
  final String sunset;
  @override
  final String maghrib;
  @override
  final String isha;
  @override
  final String imsak;
  @override
  final String midnight;
  @override
  final String firstthird;
  @override
  final String lastthird;

  @override
  String toString() {
    return 'PrayerTimingsEntity(fajr: $fajr, sunrise: $sunrise, dhuhr: $dhuhr, asr: $asr, sunset: $sunset, maghrib: $maghrib, isha: $isha, imsak: $imsak, midnight: $midnight, firstthird: $firstthird, lastthird: $lastthird)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerTimingsEntityImpl &&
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

  /// Create a copy of PrayerTimingsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerTimingsEntityImplCopyWith<_$PrayerTimingsEntityImpl> get copyWith =>
      __$$PrayerTimingsEntityImplCopyWithImpl<_$PrayerTimingsEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _PrayerTimingsEntity implements PrayerTimingsEntity {
  const factory _PrayerTimingsEntity({
    required final String fajr,
    required final String sunrise,
    required final String dhuhr,
    required final String asr,
    required final String sunset,
    required final String maghrib,
    required final String isha,
    required final String imsak,
    required final String midnight,
    required final String firstthird,
    required final String lastthird,
  }) = _$PrayerTimingsEntityImpl;

  @override
  String get fajr;
  @override
  String get sunrise;
  @override
  String get dhuhr;
  @override
  String get asr;
  @override
  String get sunset;
  @override
  String get maghrib;
  @override
  String get isha;
  @override
  String get imsak;
  @override
  String get midnight;
  @override
  String get firstthird;
  @override
  String get lastthird;

  /// Create a copy of PrayerTimingsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerTimingsEntityImplCopyWith<_$PrayerTimingsEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PrayerDateEntity {
  String get readable => throw _privateConstructorUsedError;
  String get timestamp => throw _privateConstructorUsedError;
  PrayerDateHijriEntity get hijri => throw _privateConstructorUsedError;
  PrayerDateGregorianEntity get gregorian => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateEntityCopyWith<PrayerDateEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateEntityCopyWith<$Res> {
  factory $PrayerDateEntityCopyWith(
    PrayerDateEntity value,
    $Res Function(PrayerDateEntity) then,
  ) = _$PrayerDateEntityCopyWithImpl<$Res, PrayerDateEntity>;
  @useResult
  $Res call({
    String readable,
    String timestamp,
    PrayerDateHijriEntity hijri,
    PrayerDateGregorianEntity gregorian,
  });

  $PrayerDateHijriEntityCopyWith<$Res> get hijri;
  $PrayerDateGregorianEntityCopyWith<$Res> get gregorian;
}

/// @nodoc
class _$PrayerDateEntityCopyWithImpl<$Res, $Val extends PrayerDateEntity>
    implements $PrayerDateEntityCopyWith<$Res> {
  _$PrayerDateEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? readable = null,
    Object? timestamp = null,
    Object? hijri = null,
    Object? gregorian = null,
  }) {
    return _then(
      _value.copyWith(
            readable: null == readable
                ? _value.readable
                : readable // ignore: cast_nullable_to_non_nullable
                      as String,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as String,
            hijri: null == hijri
                ? _value.hijri
                : hijri // ignore: cast_nullable_to_non_nullable
                      as PrayerDateHijriEntity,
            gregorian: null == gregorian
                ? _value.gregorian
                : gregorian // ignore: cast_nullable_to_non_nullable
                      as PrayerDateGregorianEntity,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerDateEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateHijriEntityCopyWith<$Res> get hijri {
    return $PrayerDateHijriEntityCopyWith<$Res>(_value.hijri, (value) {
      return _then(_value.copyWith(hijri: value) as $Val);
    });
  }

  /// Create a copy of PrayerDateEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateGregorianEntityCopyWith<$Res> get gregorian {
    return $PrayerDateGregorianEntityCopyWith<$Res>(_value.gregorian, (value) {
      return _then(_value.copyWith(gregorian: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerDateEntityImplCopyWith<$Res>
    implements $PrayerDateEntityCopyWith<$Res> {
  factory _$$PrayerDateEntityImplCopyWith(
    _$PrayerDateEntityImpl value,
    $Res Function(_$PrayerDateEntityImpl) then,
  ) = __$$PrayerDateEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String readable,
    String timestamp,
    PrayerDateHijriEntity hijri,
    PrayerDateGregorianEntity gregorian,
  });

  @override
  $PrayerDateHijriEntityCopyWith<$Res> get hijri;
  @override
  $PrayerDateGregorianEntityCopyWith<$Res> get gregorian;
}

/// @nodoc
class __$$PrayerDateEntityImplCopyWithImpl<$Res>
    extends _$PrayerDateEntityCopyWithImpl<$Res, _$PrayerDateEntityImpl>
    implements _$$PrayerDateEntityImplCopyWith<$Res> {
  __$$PrayerDateEntityImplCopyWithImpl(
    _$PrayerDateEntityImpl _value,
    $Res Function(_$PrayerDateEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? readable = null,
    Object? timestamp = null,
    Object? hijri = null,
    Object? gregorian = null,
  }) {
    return _then(
      _$PrayerDateEntityImpl(
        readable: null == readable
            ? _value.readable
            : readable // ignore: cast_nullable_to_non_nullable
                  as String,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as String,
        hijri: null == hijri
            ? _value.hijri
            : hijri // ignore: cast_nullable_to_non_nullable
                  as PrayerDateHijriEntity,
        gregorian: null == gregorian
            ? _value.gregorian
            : gregorian // ignore: cast_nullable_to_non_nullable
                  as PrayerDateGregorianEntity,
      ),
    );
  }
}

/// @nodoc

class _$PrayerDateEntityImpl implements _PrayerDateEntity {
  const _$PrayerDateEntityImpl({
    required this.readable,
    required this.timestamp,
    required this.hijri,
    required this.gregorian,
  });

  @override
  final String readable;
  @override
  final String timestamp;
  @override
  final PrayerDateHijriEntity hijri;
  @override
  final PrayerDateGregorianEntity gregorian;

  @override
  String toString() {
    return 'PrayerDateEntity(readable: $readable, timestamp: $timestamp, hijri: $hijri, gregorian: $gregorian)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateEntityImpl &&
            (identical(other.readable, readable) ||
                other.readable == readable) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.hijri, hijri) || other.hijri == hijri) &&
            (identical(other.gregorian, gregorian) ||
                other.gregorian == gregorian));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, readable, timestamp, hijri, gregorian);

  /// Create a copy of PrayerDateEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateEntityImplCopyWith<_$PrayerDateEntityImpl> get copyWith =>
      __$$PrayerDateEntityImplCopyWithImpl<_$PrayerDateEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _PrayerDateEntity implements PrayerDateEntity {
  const factory _PrayerDateEntity({
    required final String readable,
    required final String timestamp,
    required final PrayerDateHijriEntity hijri,
    required final PrayerDateGregorianEntity gregorian,
  }) = _$PrayerDateEntityImpl;

  @override
  String get readable;
  @override
  String get timestamp;
  @override
  PrayerDateHijriEntity get hijri;
  @override
  PrayerDateGregorianEntity get gregorian;

  /// Create a copy of PrayerDateEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateEntityImplCopyWith<_$PrayerDateEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PrayerDateHijriEntity {
  String get date => throw _privateConstructorUsedError;
  String get format => throw _privateConstructorUsedError;
  String get day => throw _privateConstructorUsedError;
  PrayerDateWeekdayEntity get weekday => throw _privateConstructorUsedError;
  PrayerDateMonthEntity get month => throw _privateConstructorUsedError;
  String get year => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateHijriEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateHijriEntityCopyWith<PrayerDateHijriEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateHijriEntityCopyWith<$Res> {
  factory $PrayerDateHijriEntityCopyWith(
    PrayerDateHijriEntity value,
    $Res Function(PrayerDateHijriEntity) then,
  ) = _$PrayerDateHijriEntityCopyWithImpl<$Res, PrayerDateHijriEntity>;
  @useResult
  $Res call({
    String date,
    String format,
    String day,
    PrayerDateWeekdayEntity weekday,
    PrayerDateMonthEntity month,
    String year,
  });

  $PrayerDateWeekdayEntityCopyWith<$Res> get weekday;
  $PrayerDateMonthEntityCopyWith<$Res> get month;
}

/// @nodoc
class _$PrayerDateHijriEntityCopyWithImpl<
  $Res,
  $Val extends PrayerDateHijriEntity
>
    implements $PrayerDateHijriEntityCopyWith<$Res> {
  _$PrayerDateHijriEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateHijriEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? format = null,
    Object? day = null,
    Object? weekday = null,
    Object? month = null,
    Object? year = null,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            format: null == format
                ? _value.format
                : format // ignore: cast_nullable_to_non_nullable
                      as String,
            day: null == day
                ? _value.day
                : day // ignore: cast_nullable_to_non_nullable
                      as String,
            weekday: null == weekday
                ? _value.weekday
                : weekday // ignore: cast_nullable_to_non_nullable
                      as PrayerDateWeekdayEntity,
            month: null == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as PrayerDateMonthEntity,
            year: null == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerDateHijriEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateWeekdayEntityCopyWith<$Res> get weekday {
    return $PrayerDateWeekdayEntityCopyWith<$Res>(_value.weekday, (value) {
      return _then(_value.copyWith(weekday: value) as $Val);
    });
  }

  /// Create a copy of PrayerDateHijriEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateMonthEntityCopyWith<$Res> get month {
    return $PrayerDateMonthEntityCopyWith<$Res>(_value.month, (value) {
      return _then(_value.copyWith(month: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerDateHijriEntityImplCopyWith<$Res>
    implements $PrayerDateHijriEntityCopyWith<$Res> {
  factory _$$PrayerDateHijriEntityImplCopyWith(
    _$PrayerDateHijriEntityImpl value,
    $Res Function(_$PrayerDateHijriEntityImpl) then,
  ) = __$$PrayerDateHijriEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String date,
    String format,
    String day,
    PrayerDateWeekdayEntity weekday,
    PrayerDateMonthEntity month,
    String year,
  });

  @override
  $PrayerDateWeekdayEntityCopyWith<$Res> get weekday;
  @override
  $PrayerDateMonthEntityCopyWith<$Res> get month;
}

/// @nodoc
class __$$PrayerDateHijriEntityImplCopyWithImpl<$Res>
    extends
        _$PrayerDateHijriEntityCopyWithImpl<$Res, _$PrayerDateHijriEntityImpl>
    implements _$$PrayerDateHijriEntityImplCopyWith<$Res> {
  __$$PrayerDateHijriEntityImplCopyWithImpl(
    _$PrayerDateHijriEntityImpl _value,
    $Res Function(_$PrayerDateHijriEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateHijriEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? format = null,
    Object? day = null,
    Object? weekday = null,
    Object? month = null,
    Object? year = null,
  }) {
    return _then(
      _$PrayerDateHijriEntityImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        format: null == format
            ? _value.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String,
        day: null == day
            ? _value.day
            : day // ignore: cast_nullable_to_non_nullable
                  as String,
        weekday: null == weekday
            ? _value.weekday
            : weekday // ignore: cast_nullable_to_non_nullable
                  as PrayerDateWeekdayEntity,
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as PrayerDateMonthEntity,
        year: null == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$PrayerDateHijriEntityImpl implements _PrayerDateHijriEntity {
  const _$PrayerDateHijriEntityImpl({
    required this.date,
    required this.format,
    required this.day,
    required this.weekday,
    required this.month,
    required this.year,
  });

  @override
  final String date;
  @override
  final String format;
  @override
  final String day;
  @override
  final PrayerDateWeekdayEntity weekday;
  @override
  final PrayerDateMonthEntity month;
  @override
  final String year;

  @override
  String toString() {
    return 'PrayerDateHijriEntity(date: $date, format: $format, day: $day, weekday: $weekday, month: $month, year: $year)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateHijriEntityImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.weekday, weekday) || other.weekday == weekday) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.year, year) || other.year == year));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, date, format, day, weekday, month, year);

  /// Create a copy of PrayerDateHijriEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateHijriEntityImplCopyWith<_$PrayerDateHijriEntityImpl>
  get copyWith =>
      __$$PrayerDateHijriEntityImplCopyWithImpl<_$PrayerDateHijriEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _PrayerDateHijriEntity implements PrayerDateHijriEntity {
  const factory _PrayerDateHijriEntity({
    required final String date,
    required final String format,
    required final String day,
    required final PrayerDateWeekdayEntity weekday,
    required final PrayerDateMonthEntity month,
    required final String year,
  }) = _$PrayerDateHijriEntityImpl;

  @override
  String get date;
  @override
  String get format;
  @override
  String get day;
  @override
  PrayerDateWeekdayEntity get weekday;
  @override
  PrayerDateMonthEntity get month;
  @override
  String get year;

  /// Create a copy of PrayerDateHijriEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateHijriEntityImplCopyWith<_$PrayerDateHijriEntityImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PrayerDateGregorianEntity {
  String get date => throw _privateConstructorUsedError;
  String get format => throw _privateConstructorUsedError;
  String get day => throw _privateConstructorUsedError;
  PrayerDateWeekdayEntity get weekday => throw _privateConstructorUsedError;
  PrayerDateMonthEntity get month => throw _privateConstructorUsedError;
  String get year => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateGregorianEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateGregorianEntityCopyWith<PrayerDateGregorianEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateGregorianEntityCopyWith<$Res> {
  factory $PrayerDateGregorianEntityCopyWith(
    PrayerDateGregorianEntity value,
    $Res Function(PrayerDateGregorianEntity) then,
  ) = _$PrayerDateGregorianEntityCopyWithImpl<$Res, PrayerDateGregorianEntity>;
  @useResult
  $Res call({
    String date,
    String format,
    String day,
    PrayerDateWeekdayEntity weekday,
    PrayerDateMonthEntity month,
    String year,
  });

  $PrayerDateWeekdayEntityCopyWith<$Res> get weekday;
  $PrayerDateMonthEntityCopyWith<$Res> get month;
}

/// @nodoc
class _$PrayerDateGregorianEntityCopyWithImpl<
  $Res,
  $Val extends PrayerDateGregorianEntity
>
    implements $PrayerDateGregorianEntityCopyWith<$Res> {
  _$PrayerDateGregorianEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateGregorianEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? format = null,
    Object? day = null,
    Object? weekday = null,
    Object? month = null,
    Object? year = null,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            format: null == format
                ? _value.format
                : format // ignore: cast_nullable_to_non_nullable
                      as String,
            day: null == day
                ? _value.day
                : day // ignore: cast_nullable_to_non_nullable
                      as String,
            weekday: null == weekday
                ? _value.weekday
                : weekday // ignore: cast_nullable_to_non_nullable
                      as PrayerDateWeekdayEntity,
            month: null == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as PrayerDateMonthEntity,
            year: null == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }

  /// Create a copy of PrayerDateGregorianEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateWeekdayEntityCopyWith<$Res> get weekday {
    return $PrayerDateWeekdayEntityCopyWith<$Res>(_value.weekday, (value) {
      return _then(_value.copyWith(weekday: value) as $Val);
    });
  }

  /// Create a copy of PrayerDateGregorianEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrayerDateMonthEntityCopyWith<$Res> get month {
    return $PrayerDateMonthEntityCopyWith<$Res>(_value.month, (value) {
      return _then(_value.copyWith(month: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerDateGregorianEntityImplCopyWith<$Res>
    implements $PrayerDateGregorianEntityCopyWith<$Res> {
  factory _$$PrayerDateGregorianEntityImplCopyWith(
    _$PrayerDateGregorianEntityImpl value,
    $Res Function(_$PrayerDateGregorianEntityImpl) then,
  ) = __$$PrayerDateGregorianEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String date,
    String format,
    String day,
    PrayerDateWeekdayEntity weekday,
    PrayerDateMonthEntity month,
    String year,
  });

  @override
  $PrayerDateWeekdayEntityCopyWith<$Res> get weekday;
  @override
  $PrayerDateMonthEntityCopyWith<$Res> get month;
}

/// @nodoc
class __$$PrayerDateGregorianEntityImplCopyWithImpl<$Res>
    extends
        _$PrayerDateGregorianEntityCopyWithImpl<
          $Res,
          _$PrayerDateGregorianEntityImpl
        >
    implements _$$PrayerDateGregorianEntityImplCopyWith<$Res> {
  __$$PrayerDateGregorianEntityImplCopyWithImpl(
    _$PrayerDateGregorianEntityImpl _value,
    $Res Function(_$PrayerDateGregorianEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateGregorianEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? format = null,
    Object? day = null,
    Object? weekday = null,
    Object? month = null,
    Object? year = null,
  }) {
    return _then(
      _$PrayerDateGregorianEntityImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        format: null == format
            ? _value.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String,
        day: null == day
            ? _value.day
            : day // ignore: cast_nullable_to_non_nullable
                  as String,
        weekday: null == weekday
            ? _value.weekday
            : weekday // ignore: cast_nullable_to_non_nullable
                  as PrayerDateWeekdayEntity,
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as PrayerDateMonthEntity,
        year: null == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$PrayerDateGregorianEntityImpl implements _PrayerDateGregorianEntity {
  const _$PrayerDateGregorianEntityImpl({
    required this.date,
    required this.format,
    required this.day,
    required this.weekday,
    required this.month,
    required this.year,
  });

  @override
  final String date;
  @override
  final String format;
  @override
  final String day;
  @override
  final PrayerDateWeekdayEntity weekday;
  @override
  final PrayerDateMonthEntity month;
  @override
  final String year;

  @override
  String toString() {
    return 'PrayerDateGregorianEntity(date: $date, format: $format, day: $day, weekday: $weekday, month: $month, year: $year)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateGregorianEntityImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.weekday, weekday) || other.weekday == weekday) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.year, year) || other.year == year));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, date, format, day, weekday, month, year);

  /// Create a copy of PrayerDateGregorianEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateGregorianEntityImplCopyWith<_$PrayerDateGregorianEntityImpl>
  get copyWith =>
      __$$PrayerDateGregorianEntityImplCopyWithImpl<
        _$PrayerDateGregorianEntityImpl
      >(this, _$identity);
}

abstract class _PrayerDateGregorianEntity implements PrayerDateGregorianEntity {
  const factory _PrayerDateGregorianEntity({
    required final String date,
    required final String format,
    required final String day,
    required final PrayerDateWeekdayEntity weekday,
    required final PrayerDateMonthEntity month,
    required final String year,
  }) = _$PrayerDateGregorianEntityImpl;

  @override
  String get date;
  @override
  String get format;
  @override
  String get day;
  @override
  PrayerDateWeekdayEntity get weekday;
  @override
  PrayerDateMonthEntity get month;
  @override
  String get year;

  /// Create a copy of PrayerDateGregorianEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateGregorianEntityImplCopyWith<_$PrayerDateGregorianEntityImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PrayerDateWeekdayEntity {
  String get en => throw _privateConstructorUsedError;
  String? get ar => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateWeekdayEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateWeekdayEntityCopyWith<PrayerDateWeekdayEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateWeekdayEntityCopyWith<$Res> {
  factory $PrayerDateWeekdayEntityCopyWith(
    PrayerDateWeekdayEntity value,
    $Res Function(PrayerDateWeekdayEntity) then,
  ) = _$PrayerDateWeekdayEntityCopyWithImpl<$Res, PrayerDateWeekdayEntity>;
  @useResult
  $Res call({String en, String? ar});
}

/// @nodoc
class _$PrayerDateWeekdayEntityCopyWithImpl<
  $Res,
  $Val extends PrayerDateWeekdayEntity
>
    implements $PrayerDateWeekdayEntityCopyWith<$Res> {
  _$PrayerDateWeekdayEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateWeekdayEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? en = null, Object? ar = freezed}) {
    return _then(
      _value.copyWith(
            en: null == en
                ? _value.en
                : en // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$PrayerDateWeekdayEntityImplCopyWith<$Res>
    implements $PrayerDateWeekdayEntityCopyWith<$Res> {
  factory _$$PrayerDateWeekdayEntityImplCopyWith(
    _$PrayerDateWeekdayEntityImpl value,
    $Res Function(_$PrayerDateWeekdayEntityImpl) then,
  ) = __$$PrayerDateWeekdayEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String en, String? ar});
}

/// @nodoc
class __$$PrayerDateWeekdayEntityImplCopyWithImpl<$Res>
    extends
        _$PrayerDateWeekdayEntityCopyWithImpl<
          $Res,
          _$PrayerDateWeekdayEntityImpl
        >
    implements _$$PrayerDateWeekdayEntityImplCopyWith<$Res> {
  __$$PrayerDateWeekdayEntityImplCopyWithImpl(
    _$PrayerDateWeekdayEntityImpl _value,
    $Res Function(_$PrayerDateWeekdayEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateWeekdayEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? en = null, Object? ar = freezed}) {
    return _then(
      _$PrayerDateWeekdayEntityImpl(
        en: null == en
            ? _value.en
            : en // ignore: cast_nullable_to_non_nullable
                  as String,
        ar: freezed == ar
            ? _value.ar
            : ar // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$PrayerDateWeekdayEntityImpl implements _PrayerDateWeekdayEntity {
  const _$PrayerDateWeekdayEntityImpl({required this.en, this.ar});

  @override
  final String en;
  @override
  final String? ar;

  @override
  String toString() {
    return 'PrayerDateWeekdayEntity(en: $en, ar: $ar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateWeekdayEntityImpl &&
            (identical(other.en, en) || other.en == en) &&
            (identical(other.ar, ar) || other.ar == ar));
  }

  @override
  int get hashCode => Object.hash(runtimeType, en, ar);

  /// Create a copy of PrayerDateWeekdayEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateWeekdayEntityImplCopyWith<_$PrayerDateWeekdayEntityImpl>
  get copyWith =>
      __$$PrayerDateWeekdayEntityImplCopyWithImpl<
        _$PrayerDateWeekdayEntityImpl
      >(this, _$identity);
}

abstract class _PrayerDateWeekdayEntity implements PrayerDateWeekdayEntity {
  const factory _PrayerDateWeekdayEntity({
    required final String en,
    final String? ar,
  }) = _$PrayerDateWeekdayEntityImpl;

  @override
  String get en;
  @override
  String? get ar;

  /// Create a copy of PrayerDateWeekdayEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateWeekdayEntityImplCopyWith<_$PrayerDateWeekdayEntityImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PrayerDateMonthEntity {
  int get number => throw _privateConstructorUsedError;
  String get en => throw _privateConstructorUsedError;
  String? get ar => throw _privateConstructorUsedError;

  /// Create a copy of PrayerDateMonthEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerDateMonthEntityCopyWith<PrayerDateMonthEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDateMonthEntityCopyWith<$Res> {
  factory $PrayerDateMonthEntityCopyWith(
    PrayerDateMonthEntity value,
    $Res Function(PrayerDateMonthEntity) then,
  ) = _$PrayerDateMonthEntityCopyWithImpl<$Res, PrayerDateMonthEntity>;
  @useResult
  $Res call({int number, String en, String? ar});
}

/// @nodoc
class _$PrayerDateMonthEntityCopyWithImpl<
  $Res,
  $Val extends PrayerDateMonthEntity
>
    implements $PrayerDateMonthEntityCopyWith<$Res> {
  _$PrayerDateMonthEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerDateMonthEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? number = null, Object? en = null, Object? ar = freezed}) {
    return _then(
      _value.copyWith(
            number: null == number
                ? _value.number
                : number // ignore: cast_nullable_to_non_nullable
                      as int,
            en: null == en
                ? _value.en
                : en // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$PrayerDateMonthEntityImplCopyWith<$Res>
    implements $PrayerDateMonthEntityCopyWith<$Res> {
  factory _$$PrayerDateMonthEntityImplCopyWith(
    _$PrayerDateMonthEntityImpl value,
    $Res Function(_$PrayerDateMonthEntityImpl) then,
  ) = __$$PrayerDateMonthEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int number, String en, String? ar});
}

/// @nodoc
class __$$PrayerDateMonthEntityImplCopyWithImpl<$Res>
    extends
        _$PrayerDateMonthEntityCopyWithImpl<$Res, _$PrayerDateMonthEntityImpl>
    implements _$$PrayerDateMonthEntityImplCopyWith<$Res> {
  __$$PrayerDateMonthEntityImplCopyWithImpl(
    _$PrayerDateMonthEntityImpl _value,
    $Res Function(_$PrayerDateMonthEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerDateMonthEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? number = null, Object? en = null, Object? ar = freezed}) {
    return _then(
      _$PrayerDateMonthEntityImpl(
        number: null == number
            ? _value.number
            : number // ignore: cast_nullable_to_non_nullable
                  as int,
        en: null == en
            ? _value.en
            : en // ignore: cast_nullable_to_non_nullable
                  as String,
        ar: freezed == ar
            ? _value.ar
            : ar // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$PrayerDateMonthEntityImpl implements _PrayerDateMonthEntity {
  const _$PrayerDateMonthEntityImpl({
    required this.number,
    required this.en,
    this.ar,
  });

  @override
  final int number;
  @override
  final String en;
  @override
  final String? ar;

  @override
  String toString() {
    return 'PrayerDateMonthEntity(number: $number, en: $en, ar: $ar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDateMonthEntityImpl &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.en, en) || other.en == en) &&
            (identical(other.ar, ar) || other.ar == ar));
  }

  @override
  int get hashCode => Object.hash(runtimeType, number, en, ar);

  /// Create a copy of PrayerDateMonthEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDateMonthEntityImplCopyWith<_$PrayerDateMonthEntityImpl>
  get copyWith =>
      __$$PrayerDateMonthEntityImplCopyWithImpl<_$PrayerDateMonthEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _PrayerDateMonthEntity implements PrayerDateMonthEntity {
  const factory _PrayerDateMonthEntity({
    required final int number,
    required final String en,
    final String? ar,
  }) = _$PrayerDateMonthEntityImpl;

  @override
  int get number;
  @override
  String get en;
  @override
  String? get ar;

  /// Create a copy of PrayerDateMonthEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerDateMonthEntityImplCopyWith<_$PrayerDateMonthEntityImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PrayerMetaEntity {
  String get timezone => throw _privateConstructorUsedError;
  String get method => throw _privateConstructorUsedError;
  String get school => throw _privateConstructorUsedError;

  /// Create a copy of PrayerMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrayerMetaEntityCopyWith<PrayerMetaEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerMetaEntityCopyWith<$Res> {
  factory $PrayerMetaEntityCopyWith(
    PrayerMetaEntity value,
    $Res Function(PrayerMetaEntity) then,
  ) = _$PrayerMetaEntityCopyWithImpl<$Res, PrayerMetaEntity>;
  @useResult
  $Res call({String timezone, String method, String school});
}

/// @nodoc
class _$PrayerMetaEntityCopyWithImpl<$Res, $Val extends PrayerMetaEntity>
    implements $PrayerMetaEntityCopyWith<$Res> {
  _$PrayerMetaEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrayerMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezone = null,
    Object? method = null,
    Object? school = null,
  }) {
    return _then(
      _value.copyWith(
            timezone: null == timezone
                ? _value.timezone
                : timezone // ignore: cast_nullable_to_non_nullable
                      as String,
            method: null == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as String,
            school: null == school
                ? _value.school
                : school // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrayerMetaEntityImplCopyWith<$Res>
    implements $PrayerMetaEntityCopyWith<$Res> {
  factory _$$PrayerMetaEntityImplCopyWith(
    _$PrayerMetaEntityImpl value,
    $Res Function(_$PrayerMetaEntityImpl) then,
  ) = __$$PrayerMetaEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String timezone, String method, String school});
}

/// @nodoc
class __$$PrayerMetaEntityImplCopyWithImpl<$Res>
    extends _$PrayerMetaEntityCopyWithImpl<$Res, _$PrayerMetaEntityImpl>
    implements _$$PrayerMetaEntityImplCopyWith<$Res> {
  __$$PrayerMetaEntityImplCopyWithImpl(
    _$PrayerMetaEntityImpl _value,
    $Res Function(_$PrayerMetaEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrayerMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timezone = null,
    Object? method = null,
    Object? school = null,
  }) {
    return _then(
      _$PrayerMetaEntityImpl(
        timezone: null == timezone
            ? _value.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String,
        method: null == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as String,
        school: null == school
            ? _value.school
            : school // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$PrayerMetaEntityImpl implements _PrayerMetaEntity {
  const _$PrayerMetaEntityImpl({
    required this.timezone,
    required this.method,
    required this.school,
  });

  @override
  final String timezone;
  @override
  final String method;
  @override
  final String school;

  @override
  String toString() {
    return 'PrayerMetaEntity(timezone: $timezone, method: $method, school: $school)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerMetaEntityImpl &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.school, school) || other.school == school));
  }

  @override
  int get hashCode => Object.hash(runtimeType, timezone, method, school);

  /// Create a copy of PrayerMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerMetaEntityImplCopyWith<_$PrayerMetaEntityImpl> get copyWith =>
      __$$PrayerMetaEntityImplCopyWithImpl<_$PrayerMetaEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _PrayerMetaEntity implements PrayerMetaEntity {
  const factory _PrayerMetaEntity({
    required final String timezone,
    required final String method,
    required final String school,
  }) = _$PrayerMetaEntityImpl;

  @override
  String get timezone;
  @override
  String get method;
  @override
  String get school;

  /// Create a copy of PrayerMetaEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrayerMetaEntityImplCopyWith<_$PrayerMetaEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quran_audio_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

QuranResponse _$QuranResponseFromJson(Map<String, dynamic> json) {
  return _QuranResponse.fromJson(json);
}

/// @nodoc
mixin _$QuranResponse {
  QuranData? get data => throw _privateConstructorUsedError;

  /// Serializes this QuranResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuranResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuranResponseCopyWith<QuranResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuranResponseCopyWith<$Res> {
  factory $QuranResponseCopyWith(
    QuranResponse value,
    $Res Function(QuranResponse) then,
  ) = _$QuranResponseCopyWithImpl<$Res, QuranResponse>;
  @useResult
  $Res call({QuranData? data});

  $QuranDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$QuranResponseCopyWithImpl<$Res, $Val extends QuranResponse>
    implements $QuranResponseCopyWith<$Res> {
  _$QuranResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuranResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = freezed}) {
    return _then(
      _value.copyWith(
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as QuranData?,
          )
          as $Val,
    );
  }

  /// Create a copy of QuranResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $QuranDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $QuranDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuranResponseImplCopyWith<$Res>
    implements $QuranResponseCopyWith<$Res> {
  factory _$$QuranResponseImplCopyWith(
    _$QuranResponseImpl value,
    $Res Function(_$QuranResponseImpl) then,
  ) = __$$QuranResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({QuranData? data});

  @override
  $QuranDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$QuranResponseImplCopyWithImpl<$Res>
    extends _$QuranResponseCopyWithImpl<$Res, _$QuranResponseImpl>
    implements _$$QuranResponseImplCopyWith<$Res> {
  __$$QuranResponseImplCopyWithImpl(
    _$QuranResponseImpl _value,
    $Res Function(_$QuranResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuranResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = freezed}) {
    return _then(
      _$QuranResponseImpl(
        data: freezed == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as QuranData?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuranResponseImpl implements _QuranResponse {
  const _$QuranResponseImpl({this.data});

  factory _$QuranResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuranResponseImplFromJson(json);

  @override
  final QuranData? data;

  @override
  String toString() {
    return 'QuranResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuranResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of QuranResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuranResponseImplCopyWith<_$QuranResponseImpl> get copyWith =>
      __$$QuranResponseImplCopyWithImpl<_$QuranResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuranResponseImplToJson(this);
  }
}

abstract class _QuranResponse implements QuranResponse {
  const factory _QuranResponse({final QuranData? data}) = _$QuranResponseImpl;

  factory _QuranResponse.fromJson(Map<String, dynamic> json) =
      _$QuranResponseImpl.fromJson;

  @override
  QuranData? get data;

  /// Create a copy of QuranResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuranResponseImplCopyWith<_$QuranResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuranData _$QuranDataFromJson(Map<String, dynamic> json) {
  return _QuranData.fromJson(json);
}

/// @nodoc
mixin _$QuranData {
  List<Surah> get surahs => throw _privateConstructorUsedError;
  Edition? get edition => throw _privateConstructorUsedError;

  /// Serializes this QuranData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuranData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuranDataCopyWith<QuranData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuranDataCopyWith<$Res> {
  factory $QuranDataCopyWith(QuranData value, $Res Function(QuranData) then) =
      _$QuranDataCopyWithImpl<$Res, QuranData>;
  @useResult
  $Res call({List<Surah> surahs, Edition? edition});

  $EditionCopyWith<$Res>? get edition;
}

/// @nodoc
class _$QuranDataCopyWithImpl<$Res, $Val extends QuranData>
    implements $QuranDataCopyWith<$Res> {
  _$QuranDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuranData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? surahs = null, Object? edition = freezed}) {
    return _then(
      _value.copyWith(
            surahs: null == surahs
                ? _value.surahs
                : surahs // ignore: cast_nullable_to_non_nullable
                      as List<Surah>,
            edition: freezed == edition
                ? _value.edition
                : edition // ignore: cast_nullable_to_non_nullable
                      as Edition?,
          )
          as $Val,
    );
  }

  /// Create a copy of QuranData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EditionCopyWith<$Res>? get edition {
    if (_value.edition == null) {
      return null;
    }

    return $EditionCopyWith<$Res>(_value.edition!, (value) {
      return _then(_value.copyWith(edition: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuranDataImplCopyWith<$Res>
    implements $QuranDataCopyWith<$Res> {
  factory _$$QuranDataImplCopyWith(
    _$QuranDataImpl value,
    $Res Function(_$QuranDataImpl) then,
  ) = __$$QuranDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Surah> surahs, Edition? edition});

  @override
  $EditionCopyWith<$Res>? get edition;
}

/// @nodoc
class __$$QuranDataImplCopyWithImpl<$Res>
    extends _$QuranDataCopyWithImpl<$Res, _$QuranDataImpl>
    implements _$$QuranDataImplCopyWith<$Res> {
  __$$QuranDataImplCopyWithImpl(
    _$QuranDataImpl _value,
    $Res Function(_$QuranDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuranData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? surahs = null, Object? edition = freezed}) {
    return _then(
      _$QuranDataImpl(
        surahs: null == surahs
            ? _value._surahs
            : surahs // ignore: cast_nullable_to_non_nullable
                  as List<Surah>,
        edition: freezed == edition
            ? _value.edition
            : edition // ignore: cast_nullable_to_non_nullable
                  as Edition?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuranDataImpl implements _QuranData {
  const _$QuranDataImpl({final List<Surah> surahs = const [], this.edition})
    : _surahs = surahs;

  factory _$QuranDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuranDataImplFromJson(json);

  final List<Surah> _surahs;
  @override
  @JsonKey()
  List<Surah> get surahs {
    if (_surahs is EqualUnmodifiableListView) return _surahs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_surahs);
  }

  @override
  final Edition? edition;

  @override
  String toString() {
    return 'QuranData(surahs: $surahs, edition: $edition)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuranDataImpl &&
            const DeepCollectionEquality().equals(other._surahs, _surahs) &&
            (identical(other.edition, edition) || other.edition == edition));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_surahs),
    edition,
  );

  /// Create a copy of QuranData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuranDataImplCopyWith<_$QuranDataImpl> get copyWith =>
      __$$QuranDataImplCopyWithImpl<_$QuranDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuranDataImplToJson(this);
  }
}

abstract class _QuranData implements QuranData {
  const factory _QuranData({final List<Surah> surahs, final Edition? edition}) =
      _$QuranDataImpl;

  factory _QuranData.fromJson(Map<String, dynamic> json) =
      _$QuranDataImpl.fromJson;

  @override
  List<Surah> get surahs;
  @override
  Edition? get edition;

  /// Create a copy of QuranData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuranDataImplCopyWith<_$QuranDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Surah _$SurahFromJson(Map<String, dynamic> json) {
  return _Surah.fromJson(json);
}

/// @nodoc
mixin _$Surah {
  int get number => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get englishName => throw _privateConstructorUsedError;
  String get englishNameTranslation => throw _privateConstructorUsedError;
  String get revelationType => throw _privateConstructorUsedError;
  List<Ayah> get ayahs => throw _privateConstructorUsedError;

  /// Serializes this Surah to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Surah
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SurahCopyWith<Surah> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SurahCopyWith<$Res> {
  factory $SurahCopyWith(Surah value, $Res Function(Surah) then) =
      _$SurahCopyWithImpl<$Res, Surah>;
  @useResult
  $Res call({
    int number,
    String name,
    String englishName,
    String englishNameTranslation,
    String revelationType,
    List<Ayah> ayahs,
  });
}

/// @nodoc
class _$SurahCopyWithImpl<$Res, $Val extends Surah>
    implements $SurahCopyWith<$Res> {
  _$SurahCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Surah
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = null,
    Object? name = null,
    Object? englishName = null,
    Object? englishNameTranslation = null,
    Object? revelationType = null,
    Object? ayahs = null,
  }) {
    return _then(
      _value.copyWith(
            number: null == number
                ? _value.number
                : number // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            englishName: null == englishName
                ? _value.englishName
                : englishName // ignore: cast_nullable_to_non_nullable
                      as String,
            englishNameTranslation: null == englishNameTranslation
                ? _value.englishNameTranslation
                : englishNameTranslation // ignore: cast_nullable_to_non_nullable
                      as String,
            revelationType: null == revelationType
                ? _value.revelationType
                : revelationType // ignore: cast_nullable_to_non_nullable
                      as String,
            ayahs: null == ayahs
                ? _value.ayahs
                : ayahs // ignore: cast_nullable_to_non_nullable
                      as List<Ayah>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SurahImplCopyWith<$Res> implements $SurahCopyWith<$Res> {
  factory _$$SurahImplCopyWith(
    _$SurahImpl value,
    $Res Function(_$SurahImpl) then,
  ) = __$$SurahImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int number,
    String name,
    String englishName,
    String englishNameTranslation,
    String revelationType,
    List<Ayah> ayahs,
  });
}

/// @nodoc
class __$$SurahImplCopyWithImpl<$Res>
    extends _$SurahCopyWithImpl<$Res, _$SurahImpl>
    implements _$$SurahImplCopyWith<$Res> {
  __$$SurahImplCopyWithImpl(
    _$SurahImpl _value,
    $Res Function(_$SurahImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Surah
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = null,
    Object? name = null,
    Object? englishName = null,
    Object? englishNameTranslation = null,
    Object? revelationType = null,
    Object? ayahs = null,
  }) {
    return _then(
      _$SurahImpl(
        number: null == number
            ? _value.number
            : number // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        englishName: null == englishName
            ? _value.englishName
            : englishName // ignore: cast_nullable_to_non_nullable
                  as String,
        englishNameTranslation: null == englishNameTranslation
            ? _value.englishNameTranslation
            : englishNameTranslation // ignore: cast_nullable_to_non_nullable
                  as String,
        revelationType: null == revelationType
            ? _value.revelationType
            : revelationType // ignore: cast_nullable_to_non_nullable
                  as String,
        ayahs: null == ayahs
            ? _value._ayahs
            : ayahs // ignore: cast_nullable_to_non_nullable
                  as List<Ayah>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SurahImpl implements _Surah {
  const _$SurahImpl({
    this.number = 0,
    this.name = '',
    this.englishName = '',
    this.englishNameTranslation = '',
    this.revelationType = '',
    final List<Ayah> ayahs = const [],
  }) : _ayahs = ayahs;

  factory _$SurahImpl.fromJson(Map<String, dynamic> json) =>
      _$$SurahImplFromJson(json);

  @override
  @JsonKey()
  final int number;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String englishName;
  @override
  @JsonKey()
  final String englishNameTranslation;
  @override
  @JsonKey()
  final String revelationType;
  final List<Ayah> _ayahs;
  @override
  @JsonKey()
  List<Ayah> get ayahs {
    if (_ayahs is EqualUnmodifiableListView) return _ayahs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ayahs);
  }

  @override
  String toString() {
    return 'Surah(number: $number, name: $name, englishName: $englishName, englishNameTranslation: $englishNameTranslation, revelationType: $revelationType, ayahs: $ayahs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SurahImpl &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.englishName, englishName) ||
                other.englishName == englishName) &&
            (identical(other.englishNameTranslation, englishNameTranslation) ||
                other.englishNameTranslation == englishNameTranslation) &&
            (identical(other.revelationType, revelationType) ||
                other.revelationType == revelationType) &&
            const DeepCollectionEquality().equals(other._ayahs, _ayahs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    number,
    name,
    englishName,
    englishNameTranslation,
    revelationType,
    const DeepCollectionEquality().hash(_ayahs),
  );

  /// Create a copy of Surah
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SurahImplCopyWith<_$SurahImpl> get copyWith =>
      __$$SurahImplCopyWithImpl<_$SurahImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SurahImplToJson(this);
  }
}

abstract class _Surah implements Surah {
  const factory _Surah({
    final int number,
    final String name,
    final String englishName,
    final String englishNameTranslation,
    final String revelationType,
    final List<Ayah> ayahs,
  }) = _$SurahImpl;

  factory _Surah.fromJson(Map<String, dynamic> json) = _$SurahImpl.fromJson;

  @override
  int get number;
  @override
  String get name;
  @override
  String get englishName;
  @override
  String get englishNameTranslation;
  @override
  String get revelationType;
  @override
  List<Ayah> get ayahs;

  /// Create a copy of Surah
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SurahImplCopyWith<_$SurahImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Ayah _$AyahFromJson(Map<String, dynamic> json) {
  return _Ayah.fromJson(json);
}

/// @nodoc
mixin _$Ayah {
  int get number => throw _privateConstructorUsedError;
  String get audio => throw _privateConstructorUsedError;
  List<String> get audioSecondary => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  int get numberInSurah => throw _privateConstructorUsedError;
  int get juz => throw _privateConstructorUsedError;
  int get manzil => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get ruku => throw _privateConstructorUsedError;
  int get hizbQuarter => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _sajdaFromJson)
  bool get sajda => throw _privateConstructorUsedError;

  /// Serializes this Ayah to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Ayah
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AyahCopyWith<Ayah> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AyahCopyWith<$Res> {
  factory $AyahCopyWith(Ayah value, $Res Function(Ayah) then) =
      _$AyahCopyWithImpl<$Res, Ayah>;
  @useResult
  $Res call({
    int number,
    String audio,
    List<String> audioSecondary,
    String text,
    int numberInSurah,
    int juz,
    int manzil,
    int page,
    int ruku,
    int hizbQuarter,
    @JsonKey(fromJson: _sajdaFromJson) bool sajda,
  });
}

/// @nodoc
class _$AyahCopyWithImpl<$Res, $Val extends Ayah>
    implements $AyahCopyWith<$Res> {
  _$AyahCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Ayah
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = null,
    Object? audio = null,
    Object? audioSecondary = null,
    Object? text = null,
    Object? numberInSurah = null,
    Object? juz = null,
    Object? manzil = null,
    Object? page = null,
    Object? ruku = null,
    Object? hizbQuarter = null,
    Object? sajda = null,
  }) {
    return _then(
      _value.copyWith(
            number: null == number
                ? _value.number
                : number // ignore: cast_nullable_to_non_nullable
                      as int,
            audio: null == audio
                ? _value.audio
                : audio // ignore: cast_nullable_to_non_nullable
                      as String,
            audioSecondary: null == audioSecondary
                ? _value.audioSecondary
                : audioSecondary // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            numberInSurah: null == numberInSurah
                ? _value.numberInSurah
                : numberInSurah // ignore: cast_nullable_to_non_nullable
                      as int,
            juz: null == juz
                ? _value.juz
                : juz // ignore: cast_nullable_to_non_nullable
                      as int,
            manzil: null == manzil
                ? _value.manzil
                : manzil // ignore: cast_nullable_to_non_nullable
                      as int,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            ruku: null == ruku
                ? _value.ruku
                : ruku // ignore: cast_nullable_to_non_nullable
                      as int,
            hizbQuarter: null == hizbQuarter
                ? _value.hizbQuarter
                : hizbQuarter // ignore: cast_nullable_to_non_nullable
                      as int,
            sajda: null == sajda
                ? _value.sajda
                : sajda // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AyahImplCopyWith<$Res> implements $AyahCopyWith<$Res> {
  factory _$$AyahImplCopyWith(
    _$AyahImpl value,
    $Res Function(_$AyahImpl) then,
  ) = __$$AyahImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int number,
    String audio,
    List<String> audioSecondary,
    String text,
    int numberInSurah,
    int juz,
    int manzil,
    int page,
    int ruku,
    int hizbQuarter,
    @JsonKey(fromJson: _sajdaFromJson) bool sajda,
  });
}

/// @nodoc
class __$$AyahImplCopyWithImpl<$Res>
    extends _$AyahCopyWithImpl<$Res, _$AyahImpl>
    implements _$$AyahImplCopyWith<$Res> {
  __$$AyahImplCopyWithImpl(_$AyahImpl _value, $Res Function(_$AyahImpl) _then)
    : super(_value, _then);

  /// Create a copy of Ayah
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = null,
    Object? audio = null,
    Object? audioSecondary = null,
    Object? text = null,
    Object? numberInSurah = null,
    Object? juz = null,
    Object? manzil = null,
    Object? page = null,
    Object? ruku = null,
    Object? hizbQuarter = null,
    Object? sajda = null,
  }) {
    return _then(
      _$AyahImpl(
        number: null == number
            ? _value.number
            : number // ignore: cast_nullable_to_non_nullable
                  as int,
        audio: null == audio
            ? _value.audio
            : audio // ignore: cast_nullable_to_non_nullable
                  as String,
        audioSecondary: null == audioSecondary
            ? _value._audioSecondary
            : audioSecondary // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        numberInSurah: null == numberInSurah
            ? _value.numberInSurah
            : numberInSurah // ignore: cast_nullable_to_non_nullable
                  as int,
        juz: null == juz
            ? _value.juz
            : juz // ignore: cast_nullable_to_non_nullable
                  as int,
        manzil: null == manzil
            ? _value.manzil
            : manzil // ignore: cast_nullable_to_non_nullable
                  as int,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        ruku: null == ruku
            ? _value.ruku
            : ruku // ignore: cast_nullable_to_non_nullable
                  as int,
        hizbQuarter: null == hizbQuarter
            ? _value.hizbQuarter
            : hizbQuarter // ignore: cast_nullable_to_non_nullable
                  as int,
        sajda: null == sajda
            ? _value.sajda
            : sajda // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AyahImpl implements _Ayah {
  const _$AyahImpl({
    this.number = 0,
    this.audio = '',
    final List<String> audioSecondary = const [],
    this.text = '',
    this.numberInSurah = 0,
    this.juz = 0,
    this.manzil = 0,
    this.page = 0,
    this.ruku = 0,
    this.hizbQuarter = 0,
    @JsonKey(fromJson: _sajdaFromJson) this.sajda = false,
  }) : _audioSecondary = audioSecondary;

  factory _$AyahImpl.fromJson(Map<String, dynamic> json) =>
      _$$AyahImplFromJson(json);

  @override
  @JsonKey()
  final int number;
  @override
  @JsonKey()
  final String audio;
  final List<String> _audioSecondary;
  @override
  @JsonKey()
  List<String> get audioSecondary {
    if (_audioSecondary is EqualUnmodifiableListView) return _audioSecondary;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_audioSecondary);
  }

  @override
  @JsonKey()
  final String text;
  @override
  @JsonKey()
  final int numberInSurah;
  @override
  @JsonKey()
  final int juz;
  @override
  @JsonKey()
  final int manzil;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int ruku;
  @override
  @JsonKey()
  final int hizbQuarter;
  @override
  @JsonKey(fromJson: _sajdaFromJson)
  final bool sajda;

  @override
  String toString() {
    return 'Ayah(number: $number, audio: $audio, audioSecondary: $audioSecondary, text: $text, numberInSurah: $numberInSurah, juz: $juz, manzil: $manzil, page: $page, ruku: $ruku, hizbQuarter: $hizbQuarter, sajda: $sajda)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AyahImpl &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.audio, audio) || other.audio == audio) &&
            const DeepCollectionEquality().equals(
              other._audioSecondary,
              _audioSecondary,
            ) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.numberInSurah, numberInSurah) ||
                other.numberInSurah == numberInSurah) &&
            (identical(other.juz, juz) || other.juz == juz) &&
            (identical(other.manzil, manzil) || other.manzil == manzil) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.ruku, ruku) || other.ruku == ruku) &&
            (identical(other.hizbQuarter, hizbQuarter) ||
                other.hizbQuarter == hizbQuarter) &&
            (identical(other.sajda, sajda) || other.sajda == sajda));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    number,
    audio,
    const DeepCollectionEquality().hash(_audioSecondary),
    text,
    numberInSurah,
    juz,
    manzil,
    page,
    ruku,
    hizbQuarter,
    sajda,
  );

  /// Create a copy of Ayah
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AyahImplCopyWith<_$AyahImpl> get copyWith =>
      __$$AyahImplCopyWithImpl<_$AyahImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AyahImplToJson(this);
  }
}

abstract class _Ayah implements Ayah {
  const factory _Ayah({
    final int number,
    final String audio,
    final List<String> audioSecondary,
    final String text,
    final int numberInSurah,
    final int juz,
    final int manzil,
    final int page,
    final int ruku,
    final int hizbQuarter,
    @JsonKey(fromJson: _sajdaFromJson) final bool sajda,
  }) = _$AyahImpl;

  factory _Ayah.fromJson(Map<String, dynamic> json) = _$AyahImpl.fromJson;

  @override
  int get number;
  @override
  String get audio;
  @override
  List<String> get audioSecondary;
  @override
  String get text;
  @override
  int get numberInSurah;
  @override
  int get juz;
  @override
  int get manzil;
  @override
  int get page;
  @override
  int get ruku;
  @override
  int get hizbQuarter;
  @override
  @JsonKey(fromJson: _sajdaFromJson)
  bool get sajda;

  /// Create a copy of Ayah
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AyahImplCopyWith<_$AyahImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Edition _$EditionFromJson(Map<String, dynamic> json) {
  return _Edition.fromJson(json);
}

/// @nodoc
mixin _$Edition {
  String get identifier => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get englishName => throw _privateConstructorUsedError;
  String get format => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;

  /// Serializes this Edition to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Edition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EditionCopyWith<Edition> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditionCopyWith<$Res> {
  factory $EditionCopyWith(Edition value, $Res Function(Edition) then) =
      _$EditionCopyWithImpl<$Res, Edition>;
  @useResult
  $Res call({
    String identifier,
    String language,
    String name,
    String englishName,
    String format,
    String type,
  });
}

/// @nodoc
class _$EditionCopyWithImpl<$Res, $Val extends Edition>
    implements $EditionCopyWith<$Res> {
  _$EditionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Edition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? identifier = null,
    Object? language = null,
    Object? name = null,
    Object? englishName = null,
    Object? format = null,
    Object? type = null,
  }) {
    return _then(
      _value.copyWith(
            identifier: null == identifier
                ? _value.identifier
                : identifier // ignore: cast_nullable_to_non_nullable
                      as String,
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            englishName: null == englishName
                ? _value.englishName
                : englishName // ignore: cast_nullable_to_non_nullable
                      as String,
            format: null == format
                ? _value.format
                : format // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EditionImplCopyWith<$Res> implements $EditionCopyWith<$Res> {
  factory _$$EditionImplCopyWith(
    _$EditionImpl value,
    $Res Function(_$EditionImpl) then,
  ) = __$$EditionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String identifier,
    String language,
    String name,
    String englishName,
    String format,
    String type,
  });
}

/// @nodoc
class __$$EditionImplCopyWithImpl<$Res>
    extends _$EditionCopyWithImpl<$Res, _$EditionImpl>
    implements _$$EditionImplCopyWith<$Res> {
  __$$EditionImplCopyWithImpl(
    _$EditionImpl _value,
    $Res Function(_$EditionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Edition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? identifier = null,
    Object? language = null,
    Object? name = null,
    Object? englishName = null,
    Object? format = null,
    Object? type = null,
  }) {
    return _then(
      _$EditionImpl(
        identifier: null == identifier
            ? _value.identifier
            : identifier // ignore: cast_nullable_to_non_nullable
                  as String,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        englishName: null == englishName
            ? _value.englishName
            : englishName // ignore: cast_nullable_to_non_nullable
                  as String,
        format: null == format
            ? _value.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EditionImpl implements _Edition {
  const _$EditionImpl({
    this.identifier = '',
    this.language = '',
    this.name = '',
    this.englishName = '',
    this.format = '',
    this.type = '',
  });

  factory _$EditionImpl.fromJson(Map<String, dynamic> json) =>
      _$$EditionImplFromJson(json);

  @override
  @JsonKey()
  final String identifier;
  @override
  @JsonKey()
  final String language;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String englishName;
  @override
  @JsonKey()
  final String format;
  @override
  @JsonKey()
  final String type;

  @override
  String toString() {
    return 'Edition(identifier: $identifier, language: $language, name: $name, englishName: $englishName, format: $format, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditionImpl &&
            (identical(other.identifier, identifier) ||
                other.identifier == identifier) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.englishName, englishName) ||
                other.englishName == englishName) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    identifier,
    language,
    name,
    englishName,
    format,
    type,
  );

  /// Create a copy of Edition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EditionImplCopyWith<_$EditionImpl> get copyWith =>
      __$$EditionImplCopyWithImpl<_$EditionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EditionImplToJson(this);
  }
}

abstract class _Edition implements Edition {
  const factory _Edition({
    final String identifier,
    final String language,
    final String name,
    final String englishName,
    final String format,
    final String type,
  }) = _$EditionImpl;

  factory _Edition.fromJson(Map<String, dynamic> json) = _$EditionImpl.fromJson;

  @override
  String get identifier;
  @override
  String get language;
  @override
  String get name;
  @override
  String get englishName;
  @override
  String get format;
  @override
  String get type;

  /// Create a copy of Edition
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EditionImplCopyWith<_$EditionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

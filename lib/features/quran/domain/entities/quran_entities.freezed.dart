// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quran_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$QuranResponseEntity {
  QuranDataEntity get data => throw _privateConstructorUsedError;

  /// Create a copy of QuranResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuranResponseEntityCopyWith<QuranResponseEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuranResponseEntityCopyWith<$Res> {
  factory $QuranResponseEntityCopyWith(
    QuranResponseEntity value,
    $Res Function(QuranResponseEntity) then,
  ) = _$QuranResponseEntityCopyWithImpl<$Res, QuranResponseEntity>;
  @useResult
  $Res call({QuranDataEntity data});

  $QuranDataEntityCopyWith<$Res> get data;
}

/// @nodoc
class _$QuranResponseEntityCopyWithImpl<$Res, $Val extends QuranResponseEntity>
    implements $QuranResponseEntityCopyWith<$Res> {
  _$QuranResponseEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuranResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null}) {
    return _then(
      _value.copyWith(
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as QuranDataEntity,
          )
          as $Val,
    );
  }

  /// Create a copy of QuranResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $QuranDataEntityCopyWith<$Res> get data {
    return $QuranDataEntityCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuranResponseEntityImplCopyWith<$Res>
    implements $QuranResponseEntityCopyWith<$Res> {
  factory _$$QuranResponseEntityImplCopyWith(
    _$QuranResponseEntityImpl value,
    $Res Function(_$QuranResponseEntityImpl) then,
  ) = __$$QuranResponseEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({QuranDataEntity data});

  @override
  $QuranDataEntityCopyWith<$Res> get data;
}

/// @nodoc
class __$$QuranResponseEntityImplCopyWithImpl<$Res>
    extends _$QuranResponseEntityCopyWithImpl<$Res, _$QuranResponseEntityImpl>
    implements _$$QuranResponseEntityImplCopyWith<$Res> {
  __$$QuranResponseEntityImplCopyWithImpl(
    _$QuranResponseEntityImpl _value,
    $Res Function(_$QuranResponseEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuranResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null}) {
    return _then(
      _$QuranResponseEntityImpl(
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as QuranDataEntity,
      ),
    );
  }
}

/// @nodoc

class _$QuranResponseEntityImpl implements _QuranResponseEntity {
  const _$QuranResponseEntityImpl({required this.data});

  @override
  final QuranDataEntity data;

  @override
  String toString() {
    return 'QuranResponseEntity(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuranResponseEntityImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of QuranResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuranResponseEntityImplCopyWith<_$QuranResponseEntityImpl> get copyWith =>
      __$$QuranResponseEntityImplCopyWithImpl<_$QuranResponseEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _QuranResponseEntity implements QuranResponseEntity {
  const factory _QuranResponseEntity({required final QuranDataEntity data}) =
      _$QuranResponseEntityImpl;

  @override
  QuranDataEntity get data;

  /// Create a copy of QuranResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuranResponseEntityImplCopyWith<_$QuranResponseEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$QuranDataEntity {
  List<SurahEntity> get surahs => throw _privateConstructorUsedError;
  EditionEntity get edition => throw _privateConstructorUsedError;

  /// Create a copy of QuranDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuranDataEntityCopyWith<QuranDataEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuranDataEntityCopyWith<$Res> {
  factory $QuranDataEntityCopyWith(
    QuranDataEntity value,
    $Res Function(QuranDataEntity) then,
  ) = _$QuranDataEntityCopyWithImpl<$Res, QuranDataEntity>;
  @useResult
  $Res call({List<SurahEntity> surahs, EditionEntity edition});

  $EditionEntityCopyWith<$Res> get edition;
}

/// @nodoc
class _$QuranDataEntityCopyWithImpl<$Res, $Val extends QuranDataEntity>
    implements $QuranDataEntityCopyWith<$Res> {
  _$QuranDataEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuranDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? surahs = null, Object? edition = null}) {
    return _then(
      _value.copyWith(
            surahs: null == surahs
                ? _value.surahs
                : surahs // ignore: cast_nullable_to_non_nullable
                      as List<SurahEntity>,
            edition: null == edition
                ? _value.edition
                : edition // ignore: cast_nullable_to_non_nullable
                      as EditionEntity,
          )
          as $Val,
    );
  }

  /// Create a copy of QuranDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EditionEntityCopyWith<$Res> get edition {
    return $EditionEntityCopyWith<$Res>(_value.edition, (value) {
      return _then(_value.copyWith(edition: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuranDataEntityImplCopyWith<$Res>
    implements $QuranDataEntityCopyWith<$Res> {
  factory _$$QuranDataEntityImplCopyWith(
    _$QuranDataEntityImpl value,
    $Res Function(_$QuranDataEntityImpl) then,
  ) = __$$QuranDataEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SurahEntity> surahs, EditionEntity edition});

  @override
  $EditionEntityCopyWith<$Res> get edition;
}

/// @nodoc
class __$$QuranDataEntityImplCopyWithImpl<$Res>
    extends _$QuranDataEntityCopyWithImpl<$Res, _$QuranDataEntityImpl>
    implements _$$QuranDataEntityImplCopyWith<$Res> {
  __$$QuranDataEntityImplCopyWithImpl(
    _$QuranDataEntityImpl _value,
    $Res Function(_$QuranDataEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuranDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? surahs = null, Object? edition = null}) {
    return _then(
      _$QuranDataEntityImpl(
        surahs: null == surahs
            ? _value._surahs
            : surahs // ignore: cast_nullable_to_non_nullable
                  as List<SurahEntity>,
        edition: null == edition
            ? _value.edition
            : edition // ignore: cast_nullable_to_non_nullable
                  as EditionEntity,
      ),
    );
  }
}

/// @nodoc

class _$QuranDataEntityImpl implements _QuranDataEntity {
  const _$QuranDataEntityImpl({
    required final List<SurahEntity> surahs,
    required this.edition,
  }) : _surahs = surahs;

  final List<SurahEntity> _surahs;
  @override
  List<SurahEntity> get surahs {
    if (_surahs is EqualUnmodifiableListView) return _surahs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_surahs);
  }

  @override
  final EditionEntity edition;

  @override
  String toString() {
    return 'QuranDataEntity(surahs: $surahs, edition: $edition)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuranDataEntityImpl &&
            const DeepCollectionEquality().equals(other._surahs, _surahs) &&
            (identical(other.edition, edition) || other.edition == edition));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_surahs),
    edition,
  );

  /// Create a copy of QuranDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuranDataEntityImplCopyWith<_$QuranDataEntityImpl> get copyWith =>
      __$$QuranDataEntityImplCopyWithImpl<_$QuranDataEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _QuranDataEntity implements QuranDataEntity {
  const factory _QuranDataEntity({
    required final List<SurahEntity> surahs,
    required final EditionEntity edition,
  }) = _$QuranDataEntityImpl;

  @override
  List<SurahEntity> get surahs;
  @override
  EditionEntity get edition;

  /// Create a copy of QuranDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuranDataEntityImplCopyWith<_$QuranDataEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$SurahEntity {
  int get number => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get englishName => throw _privateConstructorUsedError;
  String get englishNameTranslation => throw _privateConstructorUsedError;
  String get revelationType => throw _privateConstructorUsedError;
  List<AyahEntity> get ayahs => throw _privateConstructorUsedError;

  /// Create a copy of SurahEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SurahEntityCopyWith<SurahEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SurahEntityCopyWith<$Res> {
  factory $SurahEntityCopyWith(
    SurahEntity value,
    $Res Function(SurahEntity) then,
  ) = _$SurahEntityCopyWithImpl<$Res, SurahEntity>;
  @useResult
  $Res call({
    int number,
    String name,
    String englishName,
    String englishNameTranslation,
    String revelationType,
    List<AyahEntity> ayahs,
  });
}

/// @nodoc
class _$SurahEntityCopyWithImpl<$Res, $Val extends SurahEntity>
    implements $SurahEntityCopyWith<$Res> {
  _$SurahEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SurahEntity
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
                      as List<AyahEntity>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SurahEntityImplCopyWith<$Res>
    implements $SurahEntityCopyWith<$Res> {
  factory _$$SurahEntityImplCopyWith(
    _$SurahEntityImpl value,
    $Res Function(_$SurahEntityImpl) then,
  ) = __$$SurahEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int number,
    String name,
    String englishName,
    String englishNameTranslation,
    String revelationType,
    List<AyahEntity> ayahs,
  });
}

/// @nodoc
class __$$SurahEntityImplCopyWithImpl<$Res>
    extends _$SurahEntityCopyWithImpl<$Res, _$SurahEntityImpl>
    implements _$$SurahEntityImplCopyWith<$Res> {
  __$$SurahEntityImplCopyWithImpl(
    _$SurahEntityImpl _value,
    $Res Function(_$SurahEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SurahEntity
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
      _$SurahEntityImpl(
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
                  as List<AyahEntity>,
      ),
    );
  }
}

/// @nodoc

class _$SurahEntityImpl implements _SurahEntity {
  const _$SurahEntityImpl({
    required this.number,
    required this.name,
    required this.englishName,
    required this.englishNameTranslation,
    required this.revelationType,
    required final List<AyahEntity> ayahs,
  }) : _ayahs = ayahs;

  @override
  final int number;
  @override
  final String name;
  @override
  final String englishName;
  @override
  final String englishNameTranslation;
  @override
  final String revelationType;
  final List<AyahEntity> _ayahs;
  @override
  List<AyahEntity> get ayahs {
    if (_ayahs is EqualUnmodifiableListView) return _ayahs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ayahs);
  }

  @override
  String toString() {
    return 'SurahEntity(number: $number, name: $name, englishName: $englishName, englishNameTranslation: $englishNameTranslation, revelationType: $revelationType, ayahs: $ayahs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SurahEntityImpl &&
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

  /// Create a copy of SurahEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SurahEntityImplCopyWith<_$SurahEntityImpl> get copyWith =>
      __$$SurahEntityImplCopyWithImpl<_$SurahEntityImpl>(this, _$identity);
}

abstract class _SurahEntity implements SurahEntity {
  const factory _SurahEntity({
    required final int number,
    required final String name,
    required final String englishName,
    required final String englishNameTranslation,
    required final String revelationType,
    required final List<AyahEntity> ayahs,
  }) = _$SurahEntityImpl;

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
  List<AyahEntity> get ayahs;

  /// Create a copy of SurahEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SurahEntityImplCopyWith<_$SurahEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AyahEntity {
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
  bool get sajda => throw _privateConstructorUsedError;
  String get translation => throw _privateConstructorUsedError;

  /// Create a copy of AyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AyahEntityCopyWith<AyahEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AyahEntityCopyWith<$Res> {
  factory $AyahEntityCopyWith(
    AyahEntity value,
    $Res Function(AyahEntity) then,
  ) = _$AyahEntityCopyWithImpl<$Res, AyahEntity>;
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
    bool sajda,
    String translation,
  });
}

/// @nodoc
class _$AyahEntityCopyWithImpl<$Res, $Val extends AyahEntity>
    implements $AyahEntityCopyWith<$Res> {
  _$AyahEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AyahEntity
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
    Object? translation = null,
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
            translation: null == translation
                ? _value.translation
                : translation // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AyahEntityImplCopyWith<$Res>
    implements $AyahEntityCopyWith<$Res> {
  factory _$$AyahEntityImplCopyWith(
    _$AyahEntityImpl value,
    $Res Function(_$AyahEntityImpl) then,
  ) = __$$AyahEntityImplCopyWithImpl<$Res>;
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
    bool sajda,
    String translation,
  });
}

/// @nodoc
class __$$AyahEntityImplCopyWithImpl<$Res>
    extends _$AyahEntityCopyWithImpl<$Res, _$AyahEntityImpl>
    implements _$$AyahEntityImplCopyWith<$Res> {
  __$$AyahEntityImplCopyWithImpl(
    _$AyahEntityImpl _value,
    $Res Function(_$AyahEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AyahEntity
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
    Object? translation = null,
  }) {
    return _then(
      _$AyahEntityImpl(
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
        translation: null == translation
            ? _value.translation
            : translation // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AyahEntityImpl implements _AyahEntity {
  const _$AyahEntityImpl({
    required this.number,
    required this.audio,
    required final List<String> audioSecondary,
    required this.text,
    required this.numberInSurah,
    required this.juz,
    required this.manzil,
    required this.page,
    required this.ruku,
    required this.hizbQuarter,
    required this.sajda,
    this.translation = '',
  }) : _audioSecondary = audioSecondary;

  @override
  final int number;
  @override
  final String audio;
  final List<String> _audioSecondary;
  @override
  List<String> get audioSecondary {
    if (_audioSecondary is EqualUnmodifiableListView) return _audioSecondary;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_audioSecondary);
  }

  @override
  final String text;
  @override
  final int numberInSurah;
  @override
  final int juz;
  @override
  final int manzil;
  @override
  final int page;
  @override
  final int ruku;
  @override
  final int hizbQuarter;
  @override
  final bool sajda;
  @override
  @JsonKey()
  final String translation;

  @override
  String toString() {
    return 'AyahEntity(number: $number, audio: $audio, audioSecondary: $audioSecondary, text: $text, numberInSurah: $numberInSurah, juz: $juz, manzil: $manzil, page: $page, ruku: $ruku, hizbQuarter: $hizbQuarter, sajda: $sajda, translation: $translation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AyahEntityImpl &&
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
            (identical(other.sajda, sajda) || other.sajda == sajda) &&
            (identical(other.translation, translation) ||
                other.translation == translation));
  }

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
    translation,
  );

  /// Create a copy of AyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AyahEntityImplCopyWith<_$AyahEntityImpl> get copyWith =>
      __$$AyahEntityImplCopyWithImpl<_$AyahEntityImpl>(this, _$identity);
}

abstract class _AyahEntity implements AyahEntity {
  const factory _AyahEntity({
    required final int number,
    required final String audio,
    required final List<String> audioSecondary,
    required final String text,
    required final int numberInSurah,
    required final int juz,
    required final int manzil,
    required final int page,
    required final int ruku,
    required final int hizbQuarter,
    required final bool sajda,
    final String translation,
  }) = _$AyahEntityImpl;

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
  bool get sajda;
  @override
  String get translation;

  /// Create a copy of AyahEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AyahEntityImplCopyWith<_$AyahEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EditionEntity {
  String get identifier => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get englishName => throw _privateConstructorUsedError;
  String get format => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;

  /// Create a copy of EditionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EditionEntityCopyWith<EditionEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditionEntityCopyWith<$Res> {
  factory $EditionEntityCopyWith(
    EditionEntity value,
    $Res Function(EditionEntity) then,
  ) = _$EditionEntityCopyWithImpl<$Res, EditionEntity>;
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
class _$EditionEntityCopyWithImpl<$Res, $Val extends EditionEntity>
    implements $EditionEntityCopyWith<$Res> {
  _$EditionEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EditionEntity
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
abstract class _$$EditionEntityImplCopyWith<$Res>
    implements $EditionEntityCopyWith<$Res> {
  factory _$$EditionEntityImplCopyWith(
    _$EditionEntityImpl value,
    $Res Function(_$EditionEntityImpl) then,
  ) = __$$EditionEntityImplCopyWithImpl<$Res>;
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
class __$$EditionEntityImplCopyWithImpl<$Res>
    extends _$EditionEntityCopyWithImpl<$Res, _$EditionEntityImpl>
    implements _$$EditionEntityImplCopyWith<$Res> {
  __$$EditionEntityImplCopyWithImpl(
    _$EditionEntityImpl _value,
    $Res Function(_$EditionEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EditionEntity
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
      _$EditionEntityImpl(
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

class _$EditionEntityImpl implements _EditionEntity {
  const _$EditionEntityImpl({
    required this.identifier,
    required this.language,
    required this.name,
    required this.englishName,
    required this.format,
    required this.type,
  });

  @override
  final String identifier;
  @override
  final String language;
  @override
  final String name;
  @override
  final String englishName;
  @override
  final String format;
  @override
  final String type;

  @override
  String toString() {
    return 'EditionEntity(identifier: $identifier, language: $language, name: $name, englishName: $englishName, format: $format, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditionEntityImpl &&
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

  /// Create a copy of EditionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EditionEntityImplCopyWith<_$EditionEntityImpl> get copyWith =>
      __$$EditionEntityImplCopyWithImpl<_$EditionEntityImpl>(this, _$identity);
}

abstract class _EditionEntity implements EditionEntity {
  const factory _EditionEntity({
    required final String identifier,
    required final String language,
    required final String name,
    required final String englishName,
    required final String format,
    required final String type,
  }) = _$EditionEntityImpl;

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

  /// Create a copy of EditionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EditionEntityImplCopyWith<_$EditionEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

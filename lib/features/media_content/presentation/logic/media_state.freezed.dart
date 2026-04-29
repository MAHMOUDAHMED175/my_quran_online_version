// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$MediaState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )
    success,
    required TResult Function(String message) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult? Function(String message)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(MediaSuccessState value) success,
    required TResult Function(_Error value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(MediaSuccessState value)? success,
    TResult? Function(_Error value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(MediaSuccessState value)? success,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MediaStateCopyWith<$Res> {
  factory $MediaStateCopyWith(
    MediaState value,
    $Res Function(MediaState) then,
  ) = _$MediaStateCopyWithImpl<$Res, MediaState>;
}

/// @nodoc
class _$MediaStateCopyWithImpl<$Res, $Val extends MediaState>
    implements $MediaStateCopyWith<$Res> {
  _$MediaStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MediaState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
    _$InitialImpl value,
    $Res Function(_$InitialImpl) then,
  ) = __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$MediaStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
    _$InitialImpl _value,
    $Res Function(_$InitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MediaState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'MediaState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )
    success,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(MediaSuccessState value) success,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(MediaSuccessState value)? success,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(MediaSuccessState value)? success,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements MediaState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
    _$LoadingImpl value,
    $Res Function(_$LoadingImpl) then,
  ) = __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$MediaStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
    _$LoadingImpl _value,
    $Res Function(_$LoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MediaState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'MediaState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )
    success,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(MediaSuccessState value) success,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(MediaSuccessState value)? success,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(MediaSuccessState value)? success,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements MediaState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$MediaSuccessStateImplCopyWith<$Res> {
  factory _$$MediaSuccessStateImplCopyWith(
    _$MediaSuccessStateImpl value,
    $Res Function(_$MediaSuccessStateImpl) then,
  ) = __$$MediaSuccessStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    MediaChannel channel,
    List<MediaVideo> videos,
    List<MediaPlaylist> playlists,
    dynamic nextPageToken,
    int selectedVideoIndex,
    bool isPaginationLoading,
    String? error,
  });
}

/// @nodoc
class __$$MediaSuccessStateImplCopyWithImpl<$Res>
    extends _$MediaStateCopyWithImpl<$Res, _$MediaSuccessStateImpl>
    implements _$$MediaSuccessStateImplCopyWith<$Res> {
  __$$MediaSuccessStateImplCopyWithImpl(
    _$MediaSuccessStateImpl _value,
    $Res Function(_$MediaSuccessStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MediaState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? channel = null,
    Object? videos = null,
    Object? playlists = null,
    Object? nextPageToken = freezed,
    Object? selectedVideoIndex = null,
    Object? isPaginationLoading = null,
    Object? error = freezed,
  }) {
    return _then(
      _$MediaSuccessStateImpl(
        channel: null == channel
            ? _value.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as MediaChannel,
        videos: null == videos
            ? _value._videos
            : videos // ignore: cast_nullable_to_non_nullable
                  as List<MediaVideo>,
        playlists: null == playlists
            ? _value._playlists
            : playlists // ignore: cast_nullable_to_non_nullable
                  as List<MediaPlaylist>,
        nextPageToken: freezed == nextPageToken
            ? _value.nextPageToken
            : nextPageToken // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        selectedVideoIndex: null == selectedVideoIndex
            ? _value.selectedVideoIndex
            : selectedVideoIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        isPaginationLoading: null == isPaginationLoading
            ? _value.isPaginationLoading
            : isPaginationLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$MediaSuccessStateImpl implements MediaSuccessState {
  const _$MediaSuccessStateImpl({
    required this.channel,
    required final List<MediaVideo> videos,
    required final List<MediaPlaylist> playlists,
    this.nextPageToken,
    this.selectedVideoIndex = 0,
    this.isPaginationLoading = false,
    this.error,
  }) : _videos = videos,
       _playlists = playlists;

  @override
  final MediaChannel channel;
  final List<MediaVideo> _videos;
  @override
  List<MediaVideo> get videos {
    if (_videos is EqualUnmodifiableListView) return _videos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_videos);
  }

  final List<MediaPlaylist> _playlists;
  @override
  List<MediaPlaylist> get playlists {
    if (_playlists is EqualUnmodifiableListView) return _playlists;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_playlists);
  }

  @override
  final dynamic nextPageToken;
  @override
  @JsonKey()
  final int selectedVideoIndex;
  @override
  @JsonKey()
  final bool isPaginationLoading;
  @override
  final String? error;

  @override
  String toString() {
    return 'MediaState.success(channel: $channel, videos: $videos, playlists: $playlists, nextPageToken: $nextPageToken, selectedVideoIndex: $selectedVideoIndex, isPaginationLoading: $isPaginationLoading, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MediaSuccessStateImpl &&
            (identical(other.channel, channel) || other.channel == channel) &&
            const DeepCollectionEquality().equals(other._videos, _videos) &&
            const DeepCollectionEquality().equals(
              other._playlists,
              _playlists,
            ) &&
            const DeepCollectionEquality().equals(
              other.nextPageToken,
              nextPageToken,
            ) &&
            (identical(other.selectedVideoIndex, selectedVideoIndex) ||
                other.selectedVideoIndex == selectedVideoIndex) &&
            (identical(other.isPaginationLoading, isPaginationLoading) ||
                other.isPaginationLoading == isPaginationLoading) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channel,
    const DeepCollectionEquality().hash(_videos),
    const DeepCollectionEquality().hash(_playlists),
    const DeepCollectionEquality().hash(nextPageToken),
    selectedVideoIndex,
    isPaginationLoading,
    error,
  );

  /// Create a copy of MediaState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MediaSuccessStateImplCopyWith<_$MediaSuccessStateImpl> get copyWith =>
      __$$MediaSuccessStateImplCopyWithImpl<_$MediaSuccessStateImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )
    success,
    required TResult Function(String message) error,
  }) {
    return success(
      channel,
      videos,
      playlists,
      nextPageToken,
      selectedVideoIndex,
      isPaginationLoading,
      this.error,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult? Function(String message)? error,
  }) {
    return success?.call(
      channel,
      videos,
      playlists,
      nextPageToken,
      selectedVideoIndex,
      isPaginationLoading,
      this.error,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(
        channel,
        videos,
        playlists,
        nextPageToken,
        selectedVideoIndex,
        isPaginationLoading,
        this.error,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(MediaSuccessState value) success,
    required TResult Function(_Error value) error,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(MediaSuccessState value)? success,
    TResult? Function(_Error value)? error,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(MediaSuccessState value)? success,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class MediaSuccessState implements MediaState {
  const factory MediaSuccessState({
    required final MediaChannel channel,
    required final List<MediaVideo> videos,
    required final List<MediaPlaylist> playlists,
    final dynamic nextPageToken,
    final int selectedVideoIndex,
    final bool isPaginationLoading,
    final String? error,
  }) = _$MediaSuccessStateImpl;

  MediaChannel get channel;
  List<MediaVideo> get videos;
  List<MediaPlaylist> get playlists;
  dynamic get nextPageToken;
  int get selectedVideoIndex;
  bool get isPaginationLoading;
  String? get error;

  /// Create a copy of MediaState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MediaSuccessStateImplCopyWith<_$MediaSuccessStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
    _$ErrorImpl value,
    $Res Function(_$ErrorImpl) then,
  ) = __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$MediaStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
    _$ErrorImpl _value,
    $Res Function(_$ErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MediaState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$ErrorImpl(
        null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'MediaState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of MediaState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )
    success,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      MediaChannel channel,
      List<MediaVideo> videos,
      List<MediaPlaylist> playlists,
      dynamic nextPageToken,
      int selectedVideoIndex,
      bool isPaginationLoading,
      String? error,
    )?
    success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(MediaSuccessState value) success,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(MediaSuccessState value)? success,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(MediaSuccessState value)? success,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements MediaState {
  const factory _Error(final String message) = _$ErrorImpl;

  String get message;

  /// Create a copy of MediaState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

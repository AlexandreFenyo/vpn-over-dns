// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vod.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UiEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UiEvent()';
}


}

/// @nodoc
class $UiEventCopyWith<$Res>  {
$UiEventCopyWith(UiEvent _, $Res Function(UiEvent) __);
}


/// Adds pattern-matching-related methods to [UiEvent].
extension UiEventPatterns on UiEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UiEvent_Log value)?  log,TResult Function( UiEvent_Probed value)?  probed,TResult Function( UiEvent_SessionConnecting value)?  sessionConnecting,TResult Function( UiEvent_SessionOpened value)?  sessionOpened,TResult Function( UiEvent_SessionClosed value)?  sessionClosed,TResult Function( UiEvent_ServerMessage value)?  serverMessage,TResult Function( UiEvent_Listening value)?  listening,TResult Function( UiEvent_ForwardFailed value)?  forwardFailed,TResult Function( UiEvent_ForwardRemoved value)?  forwardRemoved,TResult Function( UiEvent_StreamOpened value)?  streamOpened,TResult Function( UiEvent_StreamRefused value)?  streamRefused,TResult Function( UiEvent_StreamClosed value)?  streamClosed,TResult Function( UiEvent_Stats value)?  stats,TResult Function( UiEvent_Quota value)?  quota,TResult Function( UiEvent_Closed value)?  closed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UiEvent_Log() when log != null:
return log(_that);case UiEvent_Probed() when probed != null:
return probed(_that);case UiEvent_SessionConnecting() when sessionConnecting != null:
return sessionConnecting(_that);case UiEvent_SessionOpened() when sessionOpened != null:
return sessionOpened(_that);case UiEvent_SessionClosed() when sessionClosed != null:
return sessionClosed(_that);case UiEvent_ServerMessage() when serverMessage != null:
return serverMessage(_that);case UiEvent_Listening() when listening != null:
return listening(_that);case UiEvent_ForwardFailed() when forwardFailed != null:
return forwardFailed(_that);case UiEvent_ForwardRemoved() when forwardRemoved != null:
return forwardRemoved(_that);case UiEvent_StreamOpened() when streamOpened != null:
return streamOpened(_that);case UiEvent_StreamRefused() when streamRefused != null:
return streamRefused(_that);case UiEvent_StreamClosed() when streamClosed != null:
return streamClosed(_that);case UiEvent_Stats() when stats != null:
return stats(_that);case UiEvent_Quota() when quota != null:
return quota(_that);case UiEvent_Closed() when closed != null:
return closed(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UiEvent_Log value)  log,required TResult Function( UiEvent_Probed value)  probed,required TResult Function( UiEvent_SessionConnecting value)  sessionConnecting,required TResult Function( UiEvent_SessionOpened value)  sessionOpened,required TResult Function( UiEvent_SessionClosed value)  sessionClosed,required TResult Function( UiEvent_ServerMessage value)  serverMessage,required TResult Function( UiEvent_Listening value)  listening,required TResult Function( UiEvent_ForwardFailed value)  forwardFailed,required TResult Function( UiEvent_ForwardRemoved value)  forwardRemoved,required TResult Function( UiEvent_StreamOpened value)  streamOpened,required TResult Function( UiEvent_StreamRefused value)  streamRefused,required TResult Function( UiEvent_StreamClosed value)  streamClosed,required TResult Function( UiEvent_Stats value)  stats,required TResult Function( UiEvent_Quota value)  quota,required TResult Function( UiEvent_Closed value)  closed,}){
final _that = this;
switch (_that) {
case UiEvent_Log():
return log(_that);case UiEvent_Probed():
return probed(_that);case UiEvent_SessionConnecting():
return sessionConnecting(_that);case UiEvent_SessionOpened():
return sessionOpened(_that);case UiEvent_SessionClosed():
return sessionClosed(_that);case UiEvent_ServerMessage():
return serverMessage(_that);case UiEvent_Listening():
return listening(_that);case UiEvent_ForwardFailed():
return forwardFailed(_that);case UiEvent_ForwardRemoved():
return forwardRemoved(_that);case UiEvent_StreamOpened():
return streamOpened(_that);case UiEvent_StreamRefused():
return streamRefused(_that);case UiEvent_StreamClosed():
return streamClosed(_that);case UiEvent_Stats():
return stats(_that);case UiEvent_Quota():
return quota(_that);case UiEvent_Closed():
return closed(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UiEvent_Log value)?  log,TResult? Function( UiEvent_Probed value)?  probed,TResult? Function( UiEvent_SessionConnecting value)?  sessionConnecting,TResult? Function( UiEvent_SessionOpened value)?  sessionOpened,TResult? Function( UiEvent_SessionClosed value)?  sessionClosed,TResult? Function( UiEvent_ServerMessage value)?  serverMessage,TResult? Function( UiEvent_Listening value)?  listening,TResult? Function( UiEvent_ForwardFailed value)?  forwardFailed,TResult? Function( UiEvent_ForwardRemoved value)?  forwardRemoved,TResult? Function( UiEvent_StreamOpened value)?  streamOpened,TResult? Function( UiEvent_StreamRefused value)?  streamRefused,TResult? Function( UiEvent_StreamClosed value)?  streamClosed,TResult? Function( UiEvent_Stats value)?  stats,TResult? Function( UiEvent_Quota value)?  quota,TResult? Function( UiEvent_Closed value)?  closed,}){
final _that = this;
switch (_that) {
case UiEvent_Log() when log != null:
return log(_that);case UiEvent_Probed() when probed != null:
return probed(_that);case UiEvent_SessionConnecting() when sessionConnecting != null:
return sessionConnecting(_that);case UiEvent_SessionOpened() when sessionOpened != null:
return sessionOpened(_that);case UiEvent_SessionClosed() when sessionClosed != null:
return sessionClosed(_that);case UiEvent_ServerMessage() when serverMessage != null:
return serverMessage(_that);case UiEvent_Listening() when listening != null:
return listening(_that);case UiEvent_ForwardFailed() when forwardFailed != null:
return forwardFailed(_that);case UiEvent_ForwardRemoved() when forwardRemoved != null:
return forwardRemoved(_that);case UiEvent_StreamOpened() when streamOpened != null:
return streamOpened(_that);case UiEvent_StreamRefused() when streamRefused != null:
return streamRefused(_that);case UiEvent_StreamClosed() when streamClosed != null:
return streamClosed(_that);case UiEvent_Stats() when stats != null:
return stats(_that);case UiEvent_Quota() when quota != null:
return quota(_that);case UiEvent_Closed() when closed != null:
return closed(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool verbose,  String message)?  log,TResult Function( String encoding,  int size)?  probed,TResult Function()?  sessionConnecting,TResult Function( int sessionId,  bool anonymous,  int? lifetimeSeconds,  Uint16List allowedPorts)?  sessionOpened,TResult Function( String reason,  bool error)?  sessionClosed,TResult Function( String text)?  serverMessage,TResult Function( String label,  String bind,  int localPort,  String target)?  listening,TResult Function( String label,  String bind,  String error)?  forwardFailed,TResult Function( String bind,  int localPort)?  forwardRemoved,TResult Function( int stream,  String target)?  streamOpened,TResult Function( int stream,  String target,  String reason)?  streamRefused,TResult Function( int stream)?  streamClosed,TResult Function( UiStats stats)?  stats,TResult Function( BigInt usedBytes,  BigInt quotaBytes)?  quota,TResult Function( String? error)?  closed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UiEvent_Log() when log != null:
return log(_that.verbose,_that.message);case UiEvent_Probed() when probed != null:
return probed(_that.encoding,_that.size);case UiEvent_SessionConnecting() when sessionConnecting != null:
return sessionConnecting();case UiEvent_SessionOpened() when sessionOpened != null:
return sessionOpened(_that.sessionId,_that.anonymous,_that.lifetimeSeconds,_that.allowedPorts);case UiEvent_SessionClosed() when sessionClosed != null:
return sessionClosed(_that.reason,_that.error);case UiEvent_ServerMessage() when serverMessage != null:
return serverMessage(_that.text);case UiEvent_Listening() when listening != null:
return listening(_that.label,_that.bind,_that.localPort,_that.target);case UiEvent_ForwardFailed() when forwardFailed != null:
return forwardFailed(_that.label,_that.bind,_that.error);case UiEvent_ForwardRemoved() when forwardRemoved != null:
return forwardRemoved(_that.bind,_that.localPort);case UiEvent_StreamOpened() when streamOpened != null:
return streamOpened(_that.stream,_that.target);case UiEvent_StreamRefused() when streamRefused != null:
return streamRefused(_that.stream,_that.target,_that.reason);case UiEvent_StreamClosed() when streamClosed != null:
return streamClosed(_that.stream);case UiEvent_Stats() when stats != null:
return stats(_that.stats);case UiEvent_Quota() when quota != null:
return quota(_that.usedBytes,_that.quotaBytes);case UiEvent_Closed() when closed != null:
return closed(_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool verbose,  String message)  log,required TResult Function( String encoding,  int size)  probed,required TResult Function()  sessionConnecting,required TResult Function( int sessionId,  bool anonymous,  int? lifetimeSeconds,  Uint16List allowedPorts)  sessionOpened,required TResult Function( String reason,  bool error)  sessionClosed,required TResult Function( String text)  serverMessage,required TResult Function( String label,  String bind,  int localPort,  String target)  listening,required TResult Function( String label,  String bind,  String error)  forwardFailed,required TResult Function( String bind,  int localPort)  forwardRemoved,required TResult Function( int stream,  String target)  streamOpened,required TResult Function( int stream,  String target,  String reason)  streamRefused,required TResult Function( int stream)  streamClosed,required TResult Function( UiStats stats)  stats,required TResult Function( BigInt usedBytes,  BigInt quotaBytes)  quota,required TResult Function( String? error)  closed,}) {final _that = this;
switch (_that) {
case UiEvent_Log():
return log(_that.verbose,_that.message);case UiEvent_Probed():
return probed(_that.encoding,_that.size);case UiEvent_SessionConnecting():
return sessionConnecting();case UiEvent_SessionOpened():
return sessionOpened(_that.sessionId,_that.anonymous,_that.lifetimeSeconds,_that.allowedPorts);case UiEvent_SessionClosed():
return sessionClosed(_that.reason,_that.error);case UiEvent_ServerMessage():
return serverMessage(_that.text);case UiEvent_Listening():
return listening(_that.label,_that.bind,_that.localPort,_that.target);case UiEvent_ForwardFailed():
return forwardFailed(_that.label,_that.bind,_that.error);case UiEvent_ForwardRemoved():
return forwardRemoved(_that.bind,_that.localPort);case UiEvent_StreamOpened():
return streamOpened(_that.stream,_that.target);case UiEvent_StreamRefused():
return streamRefused(_that.stream,_that.target,_that.reason);case UiEvent_StreamClosed():
return streamClosed(_that.stream);case UiEvent_Stats():
return stats(_that.stats);case UiEvent_Quota():
return quota(_that.usedBytes,_that.quotaBytes);case UiEvent_Closed():
return closed(_that.error);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool verbose,  String message)?  log,TResult? Function( String encoding,  int size)?  probed,TResult? Function()?  sessionConnecting,TResult? Function( int sessionId,  bool anonymous,  int? lifetimeSeconds,  Uint16List allowedPorts)?  sessionOpened,TResult? Function( String reason,  bool error)?  sessionClosed,TResult? Function( String text)?  serverMessage,TResult? Function( String label,  String bind,  int localPort,  String target)?  listening,TResult? Function( String label,  String bind,  String error)?  forwardFailed,TResult? Function( String bind,  int localPort)?  forwardRemoved,TResult? Function( int stream,  String target)?  streamOpened,TResult? Function( int stream,  String target,  String reason)?  streamRefused,TResult? Function( int stream)?  streamClosed,TResult? Function( UiStats stats)?  stats,TResult? Function( BigInt usedBytes,  BigInt quotaBytes)?  quota,TResult? Function( String? error)?  closed,}) {final _that = this;
switch (_that) {
case UiEvent_Log() when log != null:
return log(_that.verbose,_that.message);case UiEvent_Probed() when probed != null:
return probed(_that.encoding,_that.size);case UiEvent_SessionConnecting() when sessionConnecting != null:
return sessionConnecting();case UiEvent_SessionOpened() when sessionOpened != null:
return sessionOpened(_that.sessionId,_that.anonymous,_that.lifetimeSeconds,_that.allowedPorts);case UiEvent_SessionClosed() when sessionClosed != null:
return sessionClosed(_that.reason,_that.error);case UiEvent_ServerMessage() when serverMessage != null:
return serverMessage(_that.text);case UiEvent_Listening() when listening != null:
return listening(_that.label,_that.bind,_that.localPort,_that.target);case UiEvent_ForwardFailed() when forwardFailed != null:
return forwardFailed(_that.label,_that.bind,_that.error);case UiEvent_ForwardRemoved() when forwardRemoved != null:
return forwardRemoved(_that.bind,_that.localPort);case UiEvent_StreamOpened() when streamOpened != null:
return streamOpened(_that.stream,_that.target);case UiEvent_StreamRefused() when streamRefused != null:
return streamRefused(_that.stream,_that.target,_that.reason);case UiEvent_StreamClosed() when streamClosed != null:
return streamClosed(_that.stream);case UiEvent_Stats() when stats != null:
return stats(_that.stats);case UiEvent_Quota() when quota != null:
return quota(_that.usedBytes,_that.quotaBytes);case UiEvent_Closed() when closed != null:
return closed(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class UiEvent_Log extends UiEvent {
  const UiEvent_Log({required this.verbose, required this.message}): super._();
  

 final  bool verbose;
 final  String message;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_LogCopyWith<UiEvent_Log> get copyWith => _$UiEvent_LogCopyWithImpl<UiEvent_Log>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_Log&&(identical(other.verbose, verbose) || other.verbose == verbose)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,verbose,message);
}

@override
String toString() {
    return 'UiEvent.log(verbose: $verbose, message: $message)';
}


}

/// @nodoc
abstract mixin class $UiEvent_LogCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_LogCopyWith(UiEvent_Log value, $Res Function(UiEvent_Log) _then) = _$UiEvent_LogCopyWithImpl;
@useResult
$Res call({
 bool verbose, String message
});




}
/// @nodoc
class _$UiEvent_LogCopyWithImpl<$Res>
    implements $UiEvent_LogCopyWith<$Res> {
  _$UiEvent_LogCopyWithImpl(this._self, this._then);

  final UiEvent_Log _self;
  final $Res Function(UiEvent_Log) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? verbose = null,Object? message = null,}) {
  return _then(UiEvent_Log(
verbose: null == verbose ? _self.verbose : verbose // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UiEvent_Probed extends UiEvent {
  const UiEvent_Probed({required this.encoding, required this.size}): super._();
  

 final  String encoding;
 final  int size;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_ProbedCopyWith<UiEvent_Probed> get copyWith => _$UiEvent_ProbedCopyWithImpl<UiEvent_Probed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_Probed&&(identical(other.encoding, encoding) || other.encoding == encoding)&&(identical(other.size, size) || other.size == size));
}


@override
int get hashCode {
    return Object.hash(runtimeType,encoding,size);
}

@override
String toString() {
    return 'UiEvent.probed(encoding: $encoding, size: $size)';
}


}

/// @nodoc
abstract mixin class $UiEvent_ProbedCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_ProbedCopyWith(UiEvent_Probed value, $Res Function(UiEvent_Probed) _then) = _$UiEvent_ProbedCopyWithImpl;
@useResult
$Res call({
 String encoding, int size
});




}
/// @nodoc
class _$UiEvent_ProbedCopyWithImpl<$Res>
    implements $UiEvent_ProbedCopyWith<$Res> {
  _$UiEvent_ProbedCopyWithImpl(this._self, this._then);

  final UiEvent_Probed _self;
  final $Res Function(UiEvent_Probed) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? encoding = null,Object? size = null,}) {
  return _then(UiEvent_Probed(
encoding: null == encoding ? _self.encoding : encoding // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class UiEvent_SessionConnecting extends UiEvent {
  const UiEvent_SessionConnecting(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_SessionConnecting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UiEvent.sessionConnecting()';
}


}




/// @nodoc


class UiEvent_SessionOpened extends UiEvent {
  const UiEvent_SessionOpened({required this.sessionId, required this.anonymous, this.lifetimeSeconds, required this.allowedPorts}): super._();
  

 final  int sessionId;
 final  bool anonymous;
 final  int? lifetimeSeconds;
 final  Uint16List allowedPorts;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_SessionOpenedCopyWith<UiEvent_SessionOpened> get copyWith => _$UiEvent_SessionOpenedCopyWithImpl<UiEvent_SessionOpened>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_SessionOpened&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.anonymous, anonymous) || other.anonymous == anonymous)&&(identical(other.lifetimeSeconds, lifetimeSeconds) || other.lifetimeSeconds == lifetimeSeconds)&&const DeepCollectionEquality().equals(other.allowedPorts, allowedPorts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,anonymous,lifetimeSeconds,const DeepCollectionEquality().hash(allowedPorts));
}

@override
String toString() {
    return 'UiEvent.sessionOpened(sessionId: $sessionId, anonymous: $anonymous, lifetimeSeconds: $lifetimeSeconds, allowedPorts: $allowedPorts)';
}


}

/// @nodoc
abstract mixin class $UiEvent_SessionOpenedCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_SessionOpenedCopyWith(UiEvent_SessionOpened value, $Res Function(UiEvent_SessionOpened) _then) = _$UiEvent_SessionOpenedCopyWithImpl;
@useResult
$Res call({
 int sessionId, bool anonymous, int? lifetimeSeconds, Uint16List allowedPorts
});




}
/// @nodoc
class _$UiEvent_SessionOpenedCopyWithImpl<$Res>
    implements $UiEvent_SessionOpenedCopyWith<$Res> {
  _$UiEvent_SessionOpenedCopyWithImpl(this._self, this._then);

  final UiEvent_SessionOpened _self;
  final $Res Function(UiEvent_SessionOpened) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? anonymous = null,Object? lifetimeSeconds = freezed,Object? allowedPorts = null,}) {
  return _then(UiEvent_SessionOpened(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int,anonymous: null == anonymous ? _self.anonymous : anonymous // ignore: cast_nullable_to_non_nullable
as bool,lifetimeSeconds: freezed == lifetimeSeconds ? _self.lifetimeSeconds : lifetimeSeconds // ignore: cast_nullable_to_non_nullable
as int?,allowedPorts: null == allowedPorts ? _self.allowedPorts : allowedPorts // ignore: cast_nullable_to_non_nullable
as Uint16List,
  ));
}


}

/// @nodoc


class UiEvent_SessionClosed extends UiEvent {
  const UiEvent_SessionClosed({required this.reason, required this.error}): super._();
  

 final  String reason;
 final  bool error;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_SessionClosedCopyWith<UiEvent_SessionClosed> get copyWith => _$UiEvent_SessionClosedCopyWithImpl<UiEvent_SessionClosed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_SessionClosed&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason,error);
}

@override
String toString() {
    return 'UiEvent.sessionClosed(reason: $reason, error: $error)';
}


}

/// @nodoc
abstract mixin class $UiEvent_SessionClosedCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_SessionClosedCopyWith(UiEvent_SessionClosed value, $Res Function(UiEvent_SessionClosed) _then) = _$UiEvent_SessionClosedCopyWithImpl;
@useResult
$Res call({
 String reason, bool error
});




}
/// @nodoc
class _$UiEvent_SessionClosedCopyWithImpl<$Res>
    implements $UiEvent_SessionClosedCopyWith<$Res> {
  _$UiEvent_SessionClosedCopyWithImpl(this._self, this._then);

  final UiEvent_SessionClosed _self;
  final $Res Function(UiEvent_SessionClosed) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? error = null,}) {
  return _then(UiEvent_SessionClosed(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class UiEvent_ServerMessage extends UiEvent {
  const UiEvent_ServerMessage({required this.text}): super._();
  

 final  String text;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_ServerMessageCopyWith<UiEvent_ServerMessage> get copyWith => _$UiEvent_ServerMessageCopyWithImpl<UiEvent_ServerMessage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_ServerMessage&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'UiEvent.serverMessage(text: $text)';
}


}

/// @nodoc
abstract mixin class $UiEvent_ServerMessageCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_ServerMessageCopyWith(UiEvent_ServerMessage value, $Res Function(UiEvent_ServerMessage) _then) = _$UiEvent_ServerMessageCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$UiEvent_ServerMessageCopyWithImpl<$Res>
    implements $UiEvent_ServerMessageCopyWith<$Res> {
  _$UiEvent_ServerMessageCopyWithImpl(this._self, this._then);

  final UiEvent_ServerMessage _self;
  final $Res Function(UiEvent_ServerMessage) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(UiEvent_ServerMessage(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UiEvent_Listening extends UiEvent {
  const UiEvent_Listening({required this.label, required this.bind, required this.localPort, required this.target}): super._();
  

 final  String label;
 final  String bind;
 final  int localPort;
 final  String target;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_ListeningCopyWith<UiEvent_Listening> get copyWith => _$UiEvent_ListeningCopyWithImpl<UiEvent_Listening>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_Listening&&(identical(other.label, label) || other.label == label)&&(identical(other.bind, bind) || other.bind == bind)&&(identical(other.localPort, localPort) || other.localPort == localPort)&&(identical(other.target, target) || other.target == target));
}


@override
int get hashCode {
    return Object.hash(runtimeType,label,bind,localPort,target);
}

@override
String toString() {
    return 'UiEvent.listening(label: $label, bind: $bind, localPort: $localPort, target: $target)';
}


}

/// @nodoc
abstract mixin class $UiEvent_ListeningCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_ListeningCopyWith(UiEvent_Listening value, $Res Function(UiEvent_Listening) _then) = _$UiEvent_ListeningCopyWithImpl;
@useResult
$Res call({
 String label, String bind, int localPort, String target
});




}
/// @nodoc
class _$UiEvent_ListeningCopyWithImpl<$Res>
    implements $UiEvent_ListeningCopyWith<$Res> {
  _$UiEvent_ListeningCopyWithImpl(this._self, this._then);

  final UiEvent_Listening _self;
  final $Res Function(UiEvent_Listening) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? label = null,Object? bind = null,Object? localPort = null,Object? target = null,}) {
  return _then(UiEvent_Listening(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,bind: null == bind ? _self.bind : bind // ignore: cast_nullable_to_non_nullable
as String,localPort: null == localPort ? _self.localPort : localPort // ignore: cast_nullable_to_non_nullable
as int,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UiEvent_ForwardFailed extends UiEvent {
  const UiEvent_ForwardFailed({required this.label, required this.bind, required this.error}): super._();
  

 final  String label;
 final  String bind;
 final  String error;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_ForwardFailedCopyWith<UiEvent_ForwardFailed> get copyWith => _$UiEvent_ForwardFailedCopyWithImpl<UiEvent_ForwardFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_ForwardFailed&&(identical(other.label, label) || other.label == label)&&(identical(other.bind, bind) || other.bind == bind)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,label,bind,error);
}

@override
String toString() {
    return 'UiEvent.forwardFailed(label: $label, bind: $bind, error: $error)';
}


}

/// @nodoc
abstract mixin class $UiEvent_ForwardFailedCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_ForwardFailedCopyWith(UiEvent_ForwardFailed value, $Res Function(UiEvent_ForwardFailed) _then) = _$UiEvent_ForwardFailedCopyWithImpl;
@useResult
$Res call({
 String label, String bind, String error
});




}
/// @nodoc
class _$UiEvent_ForwardFailedCopyWithImpl<$Res>
    implements $UiEvent_ForwardFailedCopyWith<$Res> {
  _$UiEvent_ForwardFailedCopyWithImpl(this._self, this._then);

  final UiEvent_ForwardFailed _self;
  final $Res Function(UiEvent_ForwardFailed) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? label = null,Object? bind = null,Object? error = null,}) {
  return _then(UiEvent_ForwardFailed(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,bind: null == bind ? _self.bind : bind // ignore: cast_nullable_to_non_nullable
as String,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UiEvent_ForwardRemoved extends UiEvent {
  const UiEvent_ForwardRemoved({required this.bind, required this.localPort}): super._();
  

 final  String bind;
 final  int localPort;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_ForwardRemovedCopyWith<UiEvent_ForwardRemoved> get copyWith => _$UiEvent_ForwardRemovedCopyWithImpl<UiEvent_ForwardRemoved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_ForwardRemoved&&(identical(other.bind, bind) || other.bind == bind)&&(identical(other.localPort, localPort) || other.localPort == localPort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bind,localPort);
}

@override
String toString() {
    return 'UiEvent.forwardRemoved(bind: $bind, localPort: $localPort)';
}


}

/// @nodoc
abstract mixin class $UiEvent_ForwardRemovedCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_ForwardRemovedCopyWith(UiEvent_ForwardRemoved value, $Res Function(UiEvent_ForwardRemoved) _then) = _$UiEvent_ForwardRemovedCopyWithImpl;
@useResult
$Res call({
 String bind, int localPort
});




}
/// @nodoc
class _$UiEvent_ForwardRemovedCopyWithImpl<$Res>
    implements $UiEvent_ForwardRemovedCopyWith<$Res> {
  _$UiEvent_ForwardRemovedCopyWithImpl(this._self, this._then);

  final UiEvent_ForwardRemoved _self;
  final $Res Function(UiEvent_ForwardRemoved) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bind = null,Object? localPort = null,}) {
  return _then(UiEvent_ForwardRemoved(
bind: null == bind ? _self.bind : bind // ignore: cast_nullable_to_non_nullable
as String,localPort: null == localPort ? _self.localPort : localPort // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class UiEvent_StreamOpened extends UiEvent {
  const UiEvent_StreamOpened({required this.stream, required this.target}): super._();
  

 final  int stream;
 final  String target;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_StreamOpenedCopyWith<UiEvent_StreamOpened> get copyWith => _$UiEvent_StreamOpenedCopyWithImpl<UiEvent_StreamOpened>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_StreamOpened&&(identical(other.stream, stream) || other.stream == stream)&&(identical(other.target, target) || other.target == target));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stream,target);
}

@override
String toString() {
    return 'UiEvent.streamOpened(stream: $stream, target: $target)';
}


}

/// @nodoc
abstract mixin class $UiEvent_StreamOpenedCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_StreamOpenedCopyWith(UiEvent_StreamOpened value, $Res Function(UiEvent_StreamOpened) _then) = _$UiEvent_StreamOpenedCopyWithImpl;
@useResult
$Res call({
 int stream, String target
});




}
/// @nodoc
class _$UiEvent_StreamOpenedCopyWithImpl<$Res>
    implements $UiEvent_StreamOpenedCopyWith<$Res> {
  _$UiEvent_StreamOpenedCopyWithImpl(this._self, this._then);

  final UiEvent_StreamOpened _self;
  final $Res Function(UiEvent_StreamOpened) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? stream = null,Object? target = null,}) {
  return _then(UiEvent_StreamOpened(
stream: null == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as int,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UiEvent_StreamRefused extends UiEvent {
  const UiEvent_StreamRefused({required this.stream, required this.target, required this.reason}): super._();
  

 final  int stream;
 final  String target;
 final  String reason;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_StreamRefusedCopyWith<UiEvent_StreamRefused> get copyWith => _$UiEvent_StreamRefusedCopyWithImpl<UiEvent_StreamRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_StreamRefused&&(identical(other.stream, stream) || other.stream == stream)&&(identical(other.target, target) || other.target == target)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stream,target,reason);
}

@override
String toString() {
    return 'UiEvent.streamRefused(stream: $stream, target: $target, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $UiEvent_StreamRefusedCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_StreamRefusedCopyWith(UiEvent_StreamRefused value, $Res Function(UiEvent_StreamRefused) _then) = _$UiEvent_StreamRefusedCopyWithImpl;
@useResult
$Res call({
 int stream, String target, String reason
});




}
/// @nodoc
class _$UiEvent_StreamRefusedCopyWithImpl<$Res>
    implements $UiEvent_StreamRefusedCopyWith<$Res> {
  _$UiEvent_StreamRefusedCopyWithImpl(this._self, this._then);

  final UiEvent_StreamRefused _self;
  final $Res Function(UiEvent_StreamRefused) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? stream = null,Object? target = null,Object? reason = null,}) {
  return _then(UiEvent_StreamRefused(
stream: null == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as int,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UiEvent_StreamClosed extends UiEvent {
  const UiEvent_StreamClosed({required this.stream}): super._();
  

 final  int stream;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_StreamClosedCopyWith<UiEvent_StreamClosed> get copyWith => _$UiEvent_StreamClosedCopyWithImpl<UiEvent_StreamClosed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_StreamClosed&&(identical(other.stream, stream) || other.stream == stream));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stream);
}

@override
String toString() {
    return 'UiEvent.streamClosed(stream: $stream)';
}


}

/// @nodoc
abstract mixin class $UiEvent_StreamClosedCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_StreamClosedCopyWith(UiEvent_StreamClosed value, $Res Function(UiEvent_StreamClosed) _then) = _$UiEvent_StreamClosedCopyWithImpl;
@useResult
$Res call({
 int stream
});




}
/// @nodoc
class _$UiEvent_StreamClosedCopyWithImpl<$Res>
    implements $UiEvent_StreamClosedCopyWith<$Res> {
  _$UiEvent_StreamClosedCopyWithImpl(this._self, this._then);

  final UiEvent_StreamClosed _self;
  final $Res Function(UiEvent_StreamClosed) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? stream = null,}) {
  return _then(UiEvent_StreamClosed(
stream: null == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class UiEvent_Stats extends UiEvent {
  const UiEvent_Stats({required this.stats}): super._();
  

 final  UiStats stats;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_StatsCopyWith<UiEvent_Stats> get copyWith => _$UiEvent_StatsCopyWithImpl<UiEvent_Stats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_Stats&&(identical(other.stats, stats) || other.stats == stats));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stats);
}

@override
String toString() {
    return 'UiEvent.stats(stats: $stats)';
}


}

/// @nodoc
abstract mixin class $UiEvent_StatsCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_StatsCopyWith(UiEvent_Stats value, $Res Function(UiEvent_Stats) _then) = _$UiEvent_StatsCopyWithImpl;
@useResult
$Res call({
 UiStats stats
});




}
/// @nodoc
class _$UiEvent_StatsCopyWithImpl<$Res>
    implements $UiEvent_StatsCopyWith<$Res> {
  _$UiEvent_StatsCopyWithImpl(this._self, this._then);

  final UiEvent_Stats _self;
  final $Res Function(UiEvent_Stats) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? stats = null,}) {
  return _then(UiEvent_Stats(
stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as UiStats,
  ));
}


}

/// @nodoc


class UiEvent_Quota extends UiEvent {
  const UiEvent_Quota({required this.usedBytes, required this.quotaBytes}): super._();
  

 final  BigInt usedBytes;
 final  BigInt quotaBytes;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_QuotaCopyWith<UiEvent_Quota> get copyWith => _$UiEvent_QuotaCopyWithImpl<UiEvent_Quota>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_Quota&&(identical(other.usedBytes, usedBytes) || other.usedBytes == usedBytes)&&(identical(other.quotaBytes, quotaBytes) || other.quotaBytes == quotaBytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,usedBytes,quotaBytes);
}

@override
String toString() {
    return 'UiEvent.quota(usedBytes: $usedBytes, quotaBytes: $quotaBytes)';
}


}

/// @nodoc
abstract mixin class $UiEvent_QuotaCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_QuotaCopyWith(UiEvent_Quota value, $Res Function(UiEvent_Quota) _then) = _$UiEvent_QuotaCopyWithImpl;
@useResult
$Res call({
 BigInt usedBytes, BigInt quotaBytes
});




}
/// @nodoc
class _$UiEvent_QuotaCopyWithImpl<$Res>
    implements $UiEvent_QuotaCopyWith<$Res> {
  _$UiEvent_QuotaCopyWithImpl(this._self, this._then);

  final UiEvent_Quota _self;
  final $Res Function(UiEvent_Quota) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? usedBytes = null,Object? quotaBytes = null,}) {
  return _then(UiEvent_Quota(
usedBytes: null == usedBytes ? _self.usedBytes : usedBytes // ignore: cast_nullable_to_non_nullable
as BigInt,quotaBytes: null == quotaBytes ? _self.quotaBytes : quotaBytes // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class UiEvent_Closed extends UiEvent {
  const UiEvent_Closed({this.error}): super._();
  

 final  String? error;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEvent_ClosedCopyWith<UiEvent_Closed> get copyWith => _$UiEvent_ClosedCopyWithImpl<UiEvent_Closed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEvent_Closed&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'UiEvent.closed(error: $error)';
}


}

/// @nodoc
abstract mixin class $UiEvent_ClosedCopyWith<$Res> implements $UiEventCopyWith<$Res> {
  factory $UiEvent_ClosedCopyWith(UiEvent_Closed value, $Res Function(UiEvent_Closed) _then) = _$UiEvent_ClosedCopyWithImpl;
@useResult
$Res call({
 String? error
});




}
/// @nodoc
class _$UiEvent_ClosedCopyWithImpl<$Res>
    implements $UiEvent_ClosedCopyWith<$Res> {
  _$UiEvent_ClosedCopyWithImpl(this._self, this._then);

  final UiEvent_Closed _self;
  final $Res Function(UiEvent_Closed) _then;

/// Create a copy of UiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = freezed,}) {
  return _then(UiEvent_Closed(
error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

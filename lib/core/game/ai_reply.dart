/// Answer of one AI request.
///
/// [available] is false when no off-thread backend exists (native platforms use
/// `compute`) or when the Web Worker could not be started; callers then fall
/// back to their own implementation.
class AiReply {
  const AiReply.unavailable()
      : available = false,
        value = null;

  const AiReply.result(this.value) : available = true;

  final bool available;
  final Object? value;
}

import 'ai_reply.dart';

/// Native builds run the AI through `compute`, so no worker backend is needed.
Future<AiReply> askAi(String game, List<Object?> args) async =>
    const AiReply.unavailable();

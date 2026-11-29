package com.youdroid.funme

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.provider.OpenableColumns
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream

class MainActivity : FlutterActivity() {
    companion object {
        private const val CHANNEL = "funme/record_files"
        private const val REQ_EXPORT_JSON = 4101
        private const val REQ_IMPORT_JSON = 4102
        private const val MAX_IMPORT_BYTES = 10 * 1024 * 1024
    }

    private var pendingResult: MethodChannel.Result? = null
    private var pendingExportContent: String? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call: MethodCall, result: MethodChannel.Result ->
                when (call.method) {
                    "exportJson" -> {
                        val fileName = call.argument<String>("fileName") ?: "funme_records.json"
                        val content = call.argument<String>("content")
                        if (content == null) {
                            result.error("INVALID_ARGS", "Missing JSON content", null)
                            return@setMethodCallHandler
                        }
                        startExportJson(fileName, content, result)
                    }
                    "importJson" -> startImportJson(result)
                    else -> result.notImplemented()
                }
            }
    }

    private fun startExportJson(fileName: String, content: String, result: MethodChannel.Result) {
        if (pendingResult != null) {
            result.error("BUSY", "Another file operation is in progress", null)
            return
        }
        val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "application/json"
            putExtra(Intent.EXTRA_TITLE, fileName)
        }
        pendingResult = result
        pendingExportContent = content
        try {
            @Suppress("DEPRECATION")
            startActivityForResult(intent, REQ_EXPORT_JSON)
        } catch (e: Exception) {
            clearPending()
            result.error("LAUNCH_ERROR", "Unable to open file saver: ${e.message}", null)
        }
    }

    private fun startImportJson(result: MethodChannel.Result) {
        if (pendingResult != null) {
            result.error("BUSY", "Another file operation is in progress", null)
            return
        }
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
            putExtra(Intent.EXTRA_MIME_TYPES, arrayOf("application/json", "text/plain"))
        }
        pendingResult = result
        try {
            @Suppress("DEPRECATION")
            startActivityForResult(intent, REQ_IMPORT_JSON)
        } catch (e: Exception) {
            clearPending()
            result.error("LAUNCH_ERROR", "Unable to open file picker: ${e.message}", null)
        }
    }

    @Suppress("DEPRECATION")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode != REQ_EXPORT_JSON && requestCode != REQ_IMPORT_JSON) {
            super.onActivityResult(requestCode, resultCode, data)
            return
        }
        val callback = pendingResult
        val exportContent = pendingExportContent
        clearPending()
        if (callback == null) return

        val uri: Uri? = if (resultCode == Activity.RESULT_OK) data?.data else null
        if (requestCode == REQ_EXPORT_JSON) {
            if (uri == null || exportContent == null) {
                callback.success(false)
                return
            }
            try {
                contentResolver.openOutputStream(uri, "wt")?.use { out ->
                    out.write(exportContent.toByteArray(Charsets.UTF_8))
                    out.flush()
                } ?: throw IllegalStateException("Cannot open output stream")
                callback.success(true)
            } catch (e: Exception) {
                callback.error("WRITE_ERROR", "Failed to save JSON file: ${e.message}", null)
            }
            return
        }

        if (uri == null) {
            callback.success(null)
            return
        }
        try {
            val bytes = contentResolver.openInputStream(uri)?.use { input ->
                val buffer = ByteArray(8192)
                val out = ByteArrayOutputStream()
                var total = 0
                while (true) {
                    val n = input.read(buffer)
                    if (n <= 0) break
                    total += n
                    if (total > MAX_IMPORT_BYTES) {
                        throw IllegalStateException("JSON file exceeds 10MB limit")
                    }
                    out.write(buffer, 0, n)
                }
                out.toByteArray()
            } ?: throw IllegalStateException("Cannot open input stream")

            val text = String(bytes, Charsets.UTF_8)
            callback.success(
                mapOf(
                    "content" to text,
                    "fileName" to queryDisplayName(uri)
                )
            )
        } catch (e: Exception) {
            callback.error("READ_ERROR", "Failed to read JSON file: ${e.message}", null)
        }
    }

    private fun queryDisplayName(uri: Uri): String? {
        return try {
            contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)
                ?.use { cursor ->
                    if (cursor.moveToFirst()) cursor.getString(0) else null
                }
        } catch (_: Exception) {
            null
        }
    }

    private fun clearPending() {
        pendingResult = null
        pendingExportContent = null
    }
}

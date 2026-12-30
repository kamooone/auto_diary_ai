package com.kazusa.auto_diary_ai

import android.content.Context
import android.util.Log
import com.google.android.play.agesignals.AgeSignalsManagerFactory
import com.google.android.play.agesignals.AgeSignalsRequest

/**
 * Play Age Signals API で、利用者の年齢の区分を受け取る
 *
 * 年齢の範囲(両端を含む)を `{"lower": 整数かnull, "upper": 整数かnull}` で返す。
 * 信号がない地域・取得に失敗したときは、nullを返す(Dart側は、いつもどおり使えるようにする)。
 * 受け取った年齢は、法律に沿った対応(13歳未満の案内、13〜17歳の広告の設定)だけに使う
 */
object AgeSignalProvider {
    const val CHANNEL = "auto_diary_ai/age_signal"
    private const val TAG = "AgeSignal"

    fun fetch(context: Context, done: (Map<String, Any?>?) -> Unit) {
        var finished = false

        fun finish(value: Map<String, Any?>?) {
            if (finished) return
            finished = true
            done(value)
        }

        try {
            AgeSignalsManagerFactory.create(context)
                .checkAgeSignals(AgeSignalsRequest.builder().build())
                .addOnSuccessListener { signals ->
                    val lower = signals.ageLower()
                    val upper = signals.ageUpper()

                    // 年齢の範囲がないとき(信号がない・分からない)は、nullを返す
                    if (lower == null && upper == null) {
                        finish(null)
                    } else {
                        finish(mapOf("lower" to lower, "upper" to upper))
                    }
                }
                .addOnFailureListener { error ->
                    // 通信できない・Playストアが古いなどのときは、いつもどおり使えるようにする
                    Log.w(TAG, "年齢の信号を受け取れません: ${error.javaClass.simpleName}")
                    finish(null)
                }
        } catch (error: Exception) {
            Log.w(TAG, "年齢の信号を受け取れません: ${error.javaClass.simpleName}")
            finish(null)
        }
    }
}

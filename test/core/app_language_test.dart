import 'dart:ui';

import 'package:auto_diary_ai/core/language/app_language.dart';
import 'package:auto_diary_ai/features/diary/domain/entities/diary.dart';
import 'package:auto_diary_ai/features/diary_create/domain/services/material_text.dart';
import 'package:auto_diary_ai/features/diary_create/domain/services/summary_text.dart';
import 'package:auto_diary_ai/features/diary_create/domain/services/timeline_text.dart';
import 'package:auto_diary_ai/features/location/domain/entities/timeline_item.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('端末の言語から、アプリの言語を決める', () {
    test('対応している言語', () {
      expect(AppLanguage.fromLocale(const Locale('ja', 'JP')), AppLanguage.ja);
      expect(AppLanguage.fromLocale(const Locale('en', 'US')), AppLanguage.en);
      expect(AppLanguage.fromLocale(const Locale('ko', 'KR')), AppLanguage.ko);
      expect(AppLanguage.fromLocale(const Locale('pt', 'PT')), AppLanguage.ptBr);
      expect(AppLanguage.fromLocale(const Locale('de', 'AT')), AppLanguage.de);
    });

    test('中国語は、台湾・香港・マカオと Hant を繁体字にする', () {
      expect(AppLanguage.fromLocale(const Locale('zh', 'CN')), AppLanguage.zhHans);
      expect(AppLanguage.fromLocale(const Locale('zh', 'SG')), AppLanguage.zhHans);
      expect(AppLanguage.fromLocale(const Locale('zh', 'TW')), AppLanguage.zhHant);
      expect(AppLanguage.fromLocale(const Locale('zh', 'HK')), AppLanguage.zhHant);
      expect(
        AppLanguage.fromLocale(
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
        ),
        AppLanguage.zhHant,
      );
      expect(
        AppLanguage.fromLocale(
          const Locale.fromSubtags(
            languageCode: 'zh', scriptCode: 'Hans', countryCode: 'HK',
          ),
        ),
        AppLanguage.zhHans,
      );
    });

    test('インドネシア語は、古い「in」も受け付ける', () {
      expect(AppLanguage.fromLocale(const Locale('in', 'ID')), AppLanguage.id);
    });

    test('対応していない言語は、英語にする', () {
      expect(AppLanguage.fromLocale(const Locale('sw')), AppLanguage.en);
    });

    test('サーバーに送るコード', () {
      expect(
        AppLanguage.values.map((e) => e.code),
        ['ja', 'en', 'zh-hans', 'zh-hant', 'ko', 'vi', 'pt-br', 'es', 'id', 'hi', 'de', 'fr'],
      );
    });

    test('どの言語も、画面の言語(arb)がある', () {
      for (final language in AppLanguage.values) {
        expect(
          AppLocalizations.delegate.isSupported(language.locale),
          isTrue,
          reason: language.name,
        );
      }
    });
  });

  group('材料の書き方', () {
    test('日付は、サーバーの指示文と同じ形', () {
      final date = DateTime(2026, 1, 5);
      final expected = {
        AppLanguage.ja: '2026年1月5日',
        AppLanguage.en: 'January 5, 2026',
        AppLanguage.zhHans: '2026年1月5日',
        AppLanguage.zhHant: '2026年1月5日',
        AppLanguage.ko: '2026년 1월 5일',
        AppLanguage.vi: 'ngày 5 tháng 1 năm 2026',
        AppLanguage.ptBr: '5 de janeiro de 2026',
        AppLanguage.es: '5 de enero de 2026',
        AppLanguage.id: '5 Januari 2026',
        AppLanguage.hi: '5 जनवरी 2026',
        AppLanguage.de: '5. Januar 2026',
        AppLanguage.fr: '5 janvier 2026',
      };

      for (final language in AppLanguage.values) {
        expect(MaterialText.of(language).formatDate(date), expected[language]);
      }
      expect(MaterialText.of(AppLanguage.fr).formatDate(DateTime(2026, 1, 1)), '1er janvier 2026');
    });

    test('行動履歴の言葉', () {
      final timeline = [
        RecordingOff(start: DateTime(2026, 1, 5, 9), end: DateTime(2026, 1, 5, 10)),
      ];

      expect(TimelineText.format(timeline), '2026年1月5日\n09:00〜10:00 記録なし');
      expect(
        TimelineText.format(timeline, language: AppLanguage.ko),
        '2026년 1월 5일\n09:00-10:00 기록 없음',
      );
      expect(
        TimelineText.format(timeline, language: AppLanguage.de),
        '5. Januar 2026\n09:00-10:00 Keine Aufzeichnung',
      );
    });

    test('日記の日付', () {
      final diaries = [
        Diary(
          date: DateTime(2026, 3, 2),
          title: 't',
          content: 'c',
          isAiGenerated: false,
          createdAt: DateTime(2026, 3, 2),
        ),
      ];

      expect(SummaryText.formatForAi(diaries), '■2026年3月2日 t\nc');
      expect(
        SummaryText.formatForAi(diaries, language: AppLanguage.es),
        '■2 de marzo de 2026 t\nc',
      );
    });

    test('文字数で数える言語', () {
      expect(
        AppLanguage.values.where((e) => e.countsChars),
        [AppLanguage.ja, AppLanguage.zhHans, AppLanguage.zhHant, AppLanguage.ko],
      );
    });
  });
}

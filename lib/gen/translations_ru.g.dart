///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'translations.g.dart';

// Path: <root>
class TranslationsRu extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRu({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ru,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ru>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsRu _root = this; // ignore: unused_field

	@override 
	TranslationsRu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRu(meta: meta ?? this.$meta);

	// Translations
	@override late final Translations$common$ru common = Translations$common$ru._(_root);
	@override late final Translations$intro$ru intro = Translations$intro$ru._(_root);
	@override late final Translations$pages$ru pages = Translations$pages$ru._(_root);
	@override late final Translations$components$ru components = Translations$components$ru._(_root);
	@override late final Translations$dialogs$ru dialogs = Translations$dialogs$ru._(_root);
	@override late final Translations$connection$ru connection = Translations$connection$ru._(_root);
	@override late final Translations$errors$ru errors = Translations$errors$ru._(_root);
}

// Path: common
class Translations$common$ru extends Translations$common$en {
	Translations$common$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appTitle => 'Hiddify';
	@override String get start => 'Начать';
	@override String get version => 'Версия';
	@override String get ok => 'OK';
	@override String get cancel => 'Отмена';
	@override String get kContinue => 'Продолжить';
	@override String get undo => 'Отменить';
	@override String get showMore => 'Показать больше';
	@override String get showLess => 'Показать меньше';
	@override String get filter => 'Фильтр';
	@override String get all => 'Все';
	@override String get pause => 'Пауза';
	@override String get resume => 'Возобновить';
	@override String get clear => 'Очистить';
	@override String get close => 'Закрыть';
	@override String get auto => 'Авто';
	@override String get manually => 'Вручную';
	@override String get name => 'Имя';
	@override String get url => 'URL';
	@override String get add => 'Добавить';
	@override String get clipboard => 'Буфер обмена';
	@override String get addToClipboard => 'Копировать в буфер обмена';
	@override String get qrCode => 'QR-код';
	@override String get free => 'Бесплатно';
	@override String get warp => 'WARP';
	@override String get fragment => 'Фрагмент';
	@override String get help => 'Справка';
	@override String get save => 'Сохранить';
	@override String get update => 'Обновить';
	@override String get pin => 'Закрепить';
	@override String get unpin => 'Открепить';
	@override String get share => 'Поделиться';
	@override String get edit => 'Изменить';
	@override String get delete => 'Удалить';
	@override String get discard => 'Отменить';
	@override String get import => 'Импорт';
	@override String get export => 'Экспорт';
	@override String get later => 'Позже';
	@override String get ignore => 'Игнорировать';
	@override String get quit => 'Выход';
	@override String get notSet => 'Не задано';
	@override String get hide => 'Скрыть';
	@override String get exit => 'Выйти';
	@override String get reset => 'Сброс';
	@override String get done => 'Готово';
	@override String get decline => 'Отклонить';
	@override String get agree => 'Согласен';
	@override String get empty => 'Пусто';
	@override String get unknown => 'Неизвестно';
	@override String get hidden => 'Скрытый';
	@override String get timeout => 'Тайм-аут';
	@override String get sort => 'Сортировать';
	@override String get dashboard => 'Панель управления';
	@override String get disable => 'Отключить';
	@override String get psiphon => 'Psiphon';
	@override String get profile => 'Профиль';
	@override String get configuration => 'Конфигурация';
	@override String get file => 'Файл';
	@override late final Translations$common$interval$ru interval = Translations$common$interval$ru._(_root);
	@override late final Translations$common$msg$ru msg = Translations$common$msg$ru._(_root);
}

// Path: intro
class Translations$intro$ru extends Translations$intro$en {
	Translations$intro$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get banner => 'Всё, что Вам нужно для неограниченного доступа в интернет';
	@override TextSpan termsAndPolicyCaution({required InlineSpanBuilder tap}) => TextSpan(children: [
		const TextSpan(text: 'Продолжая, Вы соглашаетесь с '),
		tap(_root.pages.about.termsAndConditions),
	]);
	@override TextSpan info({required InlineSpanBuilder tap_source, required InlineSpanBuilder tap_license}) => TextSpan(children: [
		const TextSpan(text: 'Сделано с ❤️ Hiddify. '),
		tap_source('Открытый исходный код'),
		const TextSpan(text: ' и '),
		tap_license('Лицензия'),
	]);
}

// Path: pages
class Translations$pages$ru extends Translations$pages$en {
	Translations$pages$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$pages$home$ru home = Translations$pages$home$ru._(_root);
	@override late final Translations$pages$proxies$ru proxies = Translations$pages$proxies$ru._(_root);
	@override late final Translations$pages$profiles$ru profiles = Translations$pages$profiles$ru._(_root);
	@override late final Translations$pages$profileDetails$ru profileDetails = Translations$pages$profileDetails$ru._(_root);
	@override late final Translations$pages$logs$ru logs = Translations$pages$logs$ru._(_root);
	@override late final Translations$pages$about$ru about = Translations$pages$about$ru._(_root);
	@override late final Translations$pages$settings$ru settings = Translations$pages$settings$ru._(_root);
}

// Path: components
class Translations$components$ru extends Translations$components$en {
	Translations$components$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$components$stats$ru stats = Translations$components$stats$ru._(_root);
	@override late final Translations$components$subscriptionInfo$ru subscriptionInfo = Translations$components$subscriptionInfo$ru._(_root);
}

// Path: dialogs
class Translations$dialogs$ru extends Translations$dialogs$en {
	Translations$dialogs$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$dialogs$sortProfiles$ru sortProfiles = Translations$dialogs$sortProfiles$ru._(_root);
	@override late final Translations$dialogs$warpLicense$ru warpLicense = Translations$dialogs$warpLicense$ru._(_root);
	@override late final Translations$dialogs$psiphonLicense$ru psiphonLicense = Translations$dialogs$psiphonLicense$ru._(_root);
	@override late final Translations$dialogs$newVersion$ru newVersion = Translations$dialogs$newVersion$ru._(_root);
	@override late final Translations$dialogs$confirmation$ru confirmation = Translations$dialogs$confirmation$ru._(_root);
	@override late final Translations$dialogs$adminBgService$ru adminBgService = Translations$dialogs$adminBgService$ru._(_root);
	@override late final Translations$dialogs$experimentalNotice$ru experimentalNotice = Translations$dialogs$experimentalNotice$ru._(_root);
	@override late final Translations$dialogs$noActiveProfile$ru noActiveProfile = Translations$dialogs$noActiveProfile$ru._(_root);
	@override late final Translations$dialogs$unknownDomainsWarning$ru unknownDomainsWarning = Translations$dialogs$unknownDomainsWarning$ru._(_root);
	@override late final Translations$dialogs$proxyInfo$ru proxyInfo = Translations$dialogs$proxyInfo$ru._(_root);
	@override late final Translations$dialogs$windowClosing$ru windowClosing = Translations$dialogs$windowClosing$ru._(_root);
	@override late final Translations$dialogs$qrCode$ru qrCode = Translations$dialogs$qrCode$ru._(_root);
	@override late final Translations$dialogs$qrScanner$ru qrScanner = Translations$dialogs$qrScanner$ru._(_root);
	@override late final Translations$dialogs$crashReport$ru crashReport = Translations$dialogs$crashReport$ru._(_root);
	@override late final Translations$dialogs$keepTop$ru keepTop = Translations$dialogs$keepTop$ru._(_root);
	@override late final Translations$dialogs$keepTags$ru keepTags = Translations$dialogs$keepTags$ru._(_root);
	@override late final Translations$dialogs$localProxy$ru localProxy = Translations$dialogs$localProxy$ru._(_root);
	@override late final Translations$dialogs$dbNewerThanApp$ru dbNewerThanApp = Translations$dialogs$dbNewerThanApp$ru._(_root);
	@override late final Translations$dialogs$dbBroken$ru dbBroken = Translations$dialogs$dbBroken$ru._(_root);
	@override late final Translations$dialogs$telegramChannel$ru telegramChannel = Translations$dialogs$telegramChannel$ru._(_root);
}

// Path: connection
class Translations$connection$ru extends Translations$connection$en {
	Translations$connection$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get tapToConnect => 'Нажмите для подключения';
	@override String get connect => 'Подключить';
	@override String get connecting => 'Подключение…';
	@override String get waiting => 'В поисках свободы…';
	@override String get noAvailableProxies => 'Сбой подключения';
	@override String get hotReloading => 'Применение изменений…';
	@override String get connected => 'Подключено';
	@override String get disconnect => 'Отключить';
	@override String get disconnecting => 'Отключение…';
	@override String get failed => 'Не удалось подключиться';
	@override String get slow => 'Это занимает больше времени, чем обычно…';
	@override String get tapToRetry => 'Нажмите, чтобы повторить';
	@override String get errorDetails => 'Подробности ошибки';
	@override String get reconnect => 'Переподключить';
	@override String get reconnectMsg => 'Переподключение для применения изменений…';
	@override late final Translations$connection$health$ru health = Translations$connection$health$ru._(_root);
}

// Path: errors
class Translations$errors$ru extends Translations$errors$en {
	Translations$errors$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get unexpected => 'Непредвиденная ошибка';
	@override late final Translations$errors$connection$ru connection = Translations$errors$connection$ru._(_root);
	@override late final Translations$errors$profiles$ru profiles = Translations$errors$profiles$ru._(_root);
	@override late final Translations$errors$download$ru download = Translations$errors$download$ru._(_root);
	@override late final Translations$errors$connectivity$ru connectivity = Translations$errors$connectivity$ru._(_root);
	@override late final Translations$errors$singbox$ru singbox = Translations$errors$singbox$ru._(_root);
	@override late final Translations$errors$warp$ru warp = Translations$errors$warp$ru._(_root);
	@override late final Translations$errors$psiphon$ru psiphon = Translations$errors$psiphon$ru._(_root);
}

// Path: common.interval
class Translations$common$interval$ru extends Translations$common$interval$en {
	Translations$common$interval$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String day({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		zero: '',
		one: '${n} день',
		other: '${n} дня',
		few: '${n} дня',
		many: '${n} дней',
	);
	@override String hour({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		zero: '',
		one: '${n} час',
		other: '${n} часа',
		few: '${n} часа',
		many: '${n} часов',
	);
}

// Path: common.msg
class Translations$common$msg$ru extends Translations$common$msg$en {
	Translations$common$msg$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$common$msg$permission$ru permission = Translations$common$msg$permission$ru._(_root);
	@override late final Translations$common$msg$export$ru export = Translations$common$msg$export$ru._(_root);
	@override late final Translations$common$msg$import$ru import = Translations$common$msg$import$ru._(_root);
	@override late final Translations$common$msg$autoSave$ru autoSave = Translations$common$msg$autoSave$ru._(_root);
}

// Path: pages.home
class Translations$pages$home$ru extends Translations$pages$home$en {
	Translations$pages$home$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Главная';
	@override String get quickSettings => 'Быстрые настройки';
}

// Path: pages.proxies
class Translations$pages$proxies$ru extends Translations$pages$proxies$en {
	Translations$pages$proxies$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Прокси';
	@override String get sort => 'Сортировать прокси';
	@override String get testDelay => 'Проверить задержку';
	@override String get empty => 'Нет доступных прокси';
	@override String get connectToSeeProxies => 'Подключитесь, чтобы увидеть прокси';
	@override String get loadFailed => 'Не удалось загрузить прокси. Нажмите, чтобы повторить.';
	@override String get activeProxy => 'Активный прокси';
	@override String get unknownIp => 'Неизвестный IP';
	@override String get checkingIp => 'Проверка IP…';
	@override String get switchFailed => 'Не удалось переключиться на этот прокси. Попробуйте ещё раз.';
	@override String get notResponding => 'Не отвечает';
	@override String get noneResponding => 'Ни один прокси не отвечает';
	@override late final Translations$pages$proxies$sortOptions$ru sortOptions = Translations$pages$proxies$sortOptions$ru._(_root);
	@override late final Translations$pages$proxies$ipInfo$ru ipInfo = Translations$pages$proxies$ipInfo$ru._(_root);
	@override late final Translations$pages$proxies$delay$ru delay = Translations$pages$proxies$delay$ru._(_root);
	@override late final Translations$pages$proxies$status$ru status = Translations$pages$proxies$status$ru._(_root);
	@override String get signalStyle => 'Стиль сигнала';
	@override late final Translations$pages$proxies$keepTop$ru keepTop = Translations$pages$proxies$keepTop$ru._(_root);
	@override late final Translations$pages$proxies$upload$ru upload = Translations$pages$proxies$upload$ru._(_root);
	@override late final Translations$pages$proxies$speedTest$ru speedTest = Translations$pages$proxies$speedTest$ru._(_root);
	@override late final Translations$pages$proxies$single$ru single = Translations$pages$proxies$single$ru._(_root);
}

// Path: pages.profiles
class Translations$pages$profiles$ru extends Translations$pages$profiles$en {
	Translations$pages$profiles$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Профили';
	@override String get add => 'Добавить профиль';
	@override late final Translations$pages$profiles$fromPhone$ru fromPhone = Translations$pages$profiles$fromPhone$ru._(_root);
	@override String get update => 'Обновить профиль';
	@override String get viewAllProfiles => 'Посмотреть все профили';
	@override String activeProfileName({required Object name}) => 'Имя активного профиля: «${name}»';
	@override String nonActiveProfileName({required Object name}) => 'Выбрать «${name}» как активный профиль';
	@override String get freeSubNotFound => 'Бесплатная подписка не найдена';
	@override String freeSubNotFoundForRegion({required Object region}) => 'Бесплатная подписка для региона «${region}» не найдена';
	@override String get failedToLoad => 'Не удалось загрузить';
	@override String get updateSubscriptions => 'Обновить подписки';
	@override late final Translations$pages$profiles$share$ru share = Translations$pages$profiles$share$ru._(_root);
	@override late final Translations$pages$profiles$msg$ru msg = Translations$pages$profiles$msg$ru._(_root);
	@override late final Translations$pages$profiles$removeInactive$ru removeInactive = Translations$pages$profiles$removeInactive$ru._(_root);
}

// Path: pages.profileDetails
class Translations$pages$profileDetails$ru extends Translations$pages$profileDetails$en {
	Translations$pages$profileDetails$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Профиль';
	@override String get lastUpdate => 'Последнее обновление';
	@override late final Translations$pages$profileDetails$form$ru form = Translations$pages$profileDetails$form$ru._(_root);
}

// Path: pages.logs
class Translations$pages$logs$ru extends Translations$pages$logs$en {
	Translations$pages$logs$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Логи';
	@override String get category => 'Категория';
	@override String get level => 'Уровень';
	@override String get recentLogs => 'Недавние логи';
	@override String get recentLogsMsg => 'То, что Вы видите на этой странице';
	@override String get errorLog => 'Логи приложения и ядра';
	@override String get errorLogMsg => 'Ошибки обоих, за все запуски';
	@override String get coreLog => 'Логи ядра';
	@override String get coreLogMsg => 'Всё, что записало ядро';
	@override String get coreCrash => 'Сбой ядра';
	@override String get coreCrashMsg => 'Чем занималось ядро при последнем сбое';
	@override String get exportToFile => 'Экспорт в файл';
	@override String linesMatch({required Object count}) => 'Совпадений: ${count}';
	@override String get fileSaved => 'Файл сохранён';
	@override String get fileSaveFailed => 'Не удалось сохранить файл';
	@override String get coreLogLevel => 'Уровень ядра';
	@override String get coreLogLevelMsg => 'Применится после переподключения';
	@override String get buffer => 'Буфер';
	@override String get diagnostics => 'Диагностический отчёт';
	@override String get diagnosticsMsg => 'Отправляйте и сохраняйте отчёты о сбоях, логи, состояние соединения и Ваши настройки без серверов и паролей';
	@override String get fullReport => 'Полный отчёт';
}

// Path: pages.about
class Translations$pages$about$ru extends Translations$pages$about$en {
	Translations$pages$about$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'О программе';
	@override String get notAvailableMsg => 'Вы используете последнюю версию';
	@override String get checkForUpdate => 'Проверить обновления';
	@override String get betaUpdates => 'Бета-обновления';
	@override String get betaUpdatesMsg => 'Получайте новые версии до их официального релиза';
	@override String get openWorkingDir => 'Открыть рабочую папку';
	@override String get sourceCode => 'Исходный код';
	@override String get telegramChannel => 'Канал в Telegram';
	@override String get termsAndConditions => 'Условия использования';
	@override String get privacyPolicy => 'Политика конфиденциальности';
	@override String get reportProblem => 'Сообщить о проблеме';
	@override String get reportProblemMsg => 'Отправить разработчикам логи и состояние приложения';
}

// Path: pages.settings
class Translations$pages$settings$ru extends Translations$pages$settings$en {
	Translations$pages$settings$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Настройки';
	@override String get resetTunnel => 'Сбросить профиль VPN';
	@override late final Translations$pages$settings$options$ru options = Translations$pages$settings$options$ru._(_root);
	@override late final Translations$pages$settings$general$ru general = Translations$pages$settings$general$ru._(_root);
	@override late final Translations$pages$settings$routing$ru routing = Translations$pages$settings$routing$ru._(_root);
	@override late final Translations$pages$settings$dns$ru dns = Translations$pages$settings$dns$ru._(_root);
	@override late final Translations$pages$settings$inbound$ru inbound = Translations$pages$settings$inbound$ru._(_root);
	@override late final Translations$pages$settings$tlsTricks$ru tlsTricks = Translations$pages$settings$tlsTricks$ru._(_root);
	@override late final Translations$pages$settings$chain$ru chain = Translations$pages$settings$chain$ru._(_root);
}

// Path: components.stats
class Translations$components$stats$ru extends Translations$components$stats$en {
	Translations$components$stats$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get connection => 'Соединение';
	@override String get traffic => 'Трафик';
	@override String get trafficLive => 'Текущий трафик';
	@override String get trafficTotal => 'Общий трафик';
	@override String get uplink => 'Отправка';
	@override String get downlink => 'Прием';
	@override String get speed => 'Скорость';
	@override String get totalTransferred => 'Всего передано';
}

// Path: components.subscriptionInfo
class Translations$components$subscriptionInfo$ru extends Translations$components$subscriptionInfo$en {
	Translations$components$subscriptionInfo$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get upload => 'Отправлено';
	@override String get download => 'Получено';
	@override String get total => 'Всего трафика';
	@override String get expireDate => 'Дата окончания';
	@override String get expired => 'Истек';
	@override String get noTraffic => 'Квота исчерпана';
	@override String remainingDuration({required num days}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(days,
		one: 'Остался ${days} день',
		other: 'Осталось ${days} дня',
		few: 'Осталось ${days} дня',
		many: 'Осталось ${days} дней',
	);
	@override String get remainingUnlimited => 'Безлимитно';
	@override String remainingTrafficSemanticLabel({required Object consumed, required Object total}) => 'израсходовано ${consumed} из ${total} трафика';
	@override String get remainingTraffic => 'Оставшийся трафик';
	@override String get openWebPage => 'Открыть веб-страницу';
	@override String get support => 'Поддержка';
	@override String get openLinkTitle => 'Открыть эту ссылку?';
	@override String get openLinkAction => 'Открыть';
}

// Path: dialogs.sortProfiles
class Translations$dialogs$sortProfiles$ru extends Translations$dialogs$sortProfiles$en {
	Translations$dialogs$sortProfiles$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сортировка';
	@override late final Translations$dialogs$sortProfiles$sort$ru sort = Translations$dialogs$sortProfiles$sort$ru._(_root);
	@override late final Translations$dialogs$sortProfiles$direction$ru direction = Translations$dialogs$sortProfiles$direction$ru._(_root);
}

// Path: dialogs.warpLicense
class Translations$dialogs$warpLicense$ru extends Translations$dialogs$warpLicense$en {
	Translations$dialogs$warpLicense$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Соглашение о WARP от Cloudflare';
	@override TextSpan description({required InlineSpanBuilder tos, required InlineSpanBuilder privacy}) => TextSpan(children: [
		const TextSpan(text: 'Cloudflare WARP - это бесплатный провайдер WireGuard VPN. Включая эту опцию, Вы соглашаетесь с '),
		tos('Условиями обслуживания'),
		const TextSpan(text: ' и '),
		privacy('Политикой конфиденциальности'),
		const TextSpan(text: ' Cloudflare WARP.'),
	]);
}

// Path: dialogs.psiphonLicense
class Translations$dialogs$psiphonLicense$ru extends Translations$dialogs$psiphonLicense$en {
	Translations$dialogs$psiphonLicense$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Лицензионное соглашение Psiphon';
	@override TextSpan description({required InlineSpanBuilder tos, required InlineSpanBuilder privacy}) => TextSpan(children: [
		const TextSpan(text: 'Используя Psiphon, Вы соглашаетесь с '),
		tos('Условиями обслуживания'),
		const TextSpan(text: ' и подтверждаете '),
		privacy('Политику конфиденциальности'),
		const TextSpan(text: '. Внимательно прочитайте их перед продолжением.'),
	]);
}

// Path: dialogs.newVersion
class Translations$dialogs$newVersion$ru extends Translations$dialogs$newVersion$en {
	Translations$dialogs$newVersion$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Доступно обновление';
	@override String get msg => 'Новая версия ${_root.common.appTitle} доступна. Обновить сейчас?';
	@override String get currentVersion => 'Текущая версия';
	@override String get newVersion => 'Новая версия';
	@override String get changelog => 'Что нового';
	@override String get updateNow => 'Обновить сейчас';
	@override String get downloading => 'Загрузка…';
	@override String get installing => 'Запуск установщика…';
	@override String get allowInstall => 'Разрешите Hiddify устанавливать приложения в открывшихся настройках и попробуйте снова.';
	@override String get failed => 'Не удалось установить обновление.';
	@override String get openPage => 'Открыть страницу релиза';
	@override String get tryAgain => 'Повторить';
}

// Path: dialogs.confirmation
class Translations$dialogs$confirmation$ru extends Translations$dialogs$confirmation$en {
	Translations$dialogs$confirmation$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$dialogs$confirmation$settings$ru settings = Translations$dialogs$confirmation$settings$ru._(_root);
	@override late final Translations$dialogs$confirmation$profile$ru profile = Translations$dialogs$confirmation$profile$ru._(_root);
	@override late final Translations$dialogs$confirmation$appList$ru appList = Translations$dialogs$confirmation$appList$ru._(_root);
	@override late final Translations$dialogs$confirmation$routeRule$ru routeRule = Translations$dialogs$confirmation$routeRule$ru._(_root);
	@override late final Translations$dialogs$confirmation$addProfileByDeepLinkWarning$ru addProfileByDeepLinkWarning = Translations$dialogs$confirmation$addProfileByDeepLinkWarning$ru._(_root);
	@override late final Translations$dialogs$confirmation$importRouteRuleByDeepLinkWarning$ru importRouteRuleByDeepLinkWarning = Translations$dialogs$confirmation$importRouteRuleByDeepLinkWarning$ru._(_root);
}

// Path: dialogs.adminBgService
class Translations$dialogs$adminBgService$ru extends Translations$dialogs$adminBgService$en {
	Translations$dialogs$adminBgService$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$dialogs$adminBgService$vpnNeedsAdmin$ru vpnNeedsAdmin = Translations$dialogs$adminBgService$vpnNeedsAdmin$ru._(_root);
	@override late final Translations$dialogs$adminBgService$proxyNeedsAdmin$ru proxyNeedsAdmin = Translations$dialogs$adminBgService$proxyNeedsAdmin$ru._(_root);
}

// Path: dialogs.experimentalNotice
class Translations$dialogs$experimentalNotice$ru extends Translations$dialogs$experimentalNotice$en {
	Translations$dialogs$experimentalNotice$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Используются экспериментальные функции';
	@override String get msg => 'Вы включили некоторые экспериментальные функции, которые могут повлиять на качество соединения и вызвать непредвиденные ошибки. Вы всегда можете изменить или сбросить эти параметры в Настройках.';
	@override String get disable => 'Больше не показывать';
}

// Path: dialogs.noActiveProfile
class Translations$dialogs$noActiveProfile$ru extends Translations$dialogs$noActiveProfile$en {
	Translations$dialogs$noActiveProfile$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Выберите профиль';
	@override String get msg => 'Начнем. Добавьте профиль подключения с данными Вашего VPN-сервера.\n\nЕще нет сервера? Не проблема. Руководство ниже покажет, как бесплатно его настроить.';
	@override late final Translations$dialogs$noActiveProfile$helpBtn$ru helpBtn = Translations$dialogs$noActiveProfile$helpBtn$ru._(_root);
}

// Path: dialogs.unknownDomainsWarning
class Translations$dialogs$unknownDomainsWarning$ru extends Translations$dialogs$unknownDomainsWarning$en {
	Translations$dialogs$unknownDomainsWarning$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сначала проверьте эту ссылку';
	@override String get cannotVerify => 'Эта ссылка не проверена';
	@override String get avoidIfUnsure => 'Если Вы не уверены, не платите и не передавайте конфиденциальные данные';
	@override String get ownResponsibility => 'Вы продолжаете на свой страх и риск';
	@override String get open => 'Открыть';
	@override String openIn({required Object seconds}) => 'Открыть (${seconds})';
}

// Path: dialogs.proxyInfo
class Translations$dialogs$proxyInfo$ru extends Translations$dialogs$proxyInfo$en {
	Translations$dialogs$proxyInfo$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get fullTag => 'Полный тег';
	@override String get type => 'Тип';
	@override String get status => 'Статус';
	@override String get testTime => 'Время теста';
	@override String get testDelay => 'Задержка теста';
	@override String get isSelected => 'Выбран';
	@override String get isGroup => 'Группа';
	@override String get isSecure => 'Защищено';
	@override String get port => 'Порт';
	@override String get host => 'Хост';
	@override String get ip => 'IP';
	@override String get countryCode => 'Код страны';
	@override String get region => 'Регион';
	@override String get city => 'Город';
	@override String get asn => 'ASN';
	@override String get organization => 'Организация';
	@override String get location => 'Местоположение';
	@override String get postalCode => 'Почтовый индекс';
	@override String get download => 'Получено';
	@override String get upload => 'Отправлено';
	@override String get ping => 'Пинг';
	@override String get speed => 'Скорость';
	@override String get server => 'Сервер';
	@override String get country => 'Страна';
	@override String get tapToTest => 'Нажмите для проверки';
	@override String get error => 'Почему не удалось';
	@override String get realityRejected => 'Сервер не принял приложение: скорее всего, ссылка устарела (изменились ключ, short id или имя сервера). Получите ссылку заново у провайдера и проверьте, что дата и время на устройстве верны.';
	@override String get keepLoaded => 'Закрепить прокси';
	@override String get keepLoadedBody => 'Он остаётся загруженным и проверенным наряду с самыми быстрыми, каким бы ни был его пинг.';
}

// Path: dialogs.windowClosing
class Translations$dialogs$windowClosing$ru extends Translations$dialogs$windowClosing$en {
	Translations$dialogs$windowClosing$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get askEachTime => 'Спрашивать каждый раз';
	@override String get alertMessage => 'Скрыть или выйти из приложения?';
	@override String get remember => 'Запомнить мой выбор';
}

// Path: dialogs.qrCode
class Translations$dialogs$qrCode$ru extends Translations$dialogs$qrCode$en {
	Translations$dialogs$qrCode$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get copyFullLink => 'Копировать полную ссылку';
	@override String get copied => 'Скопировано';
	@override String get lanLine => 'SOCKS5 · только в этой сети';
	@override String get noLocalNetwork => 'Локальная сеть не найдена';
	@override String get ip => 'IP';
	@override String get port => 'Порт';
	@override String get username => 'Имя пользователя';
	@override String get password => 'Пароль';
	@override String get showPassword => 'Показать пароль';
	@override String get hidePassword => 'Скрыть пароль';
}

// Path: dialogs.qrScanner
class Translations$dialogs$qrScanner$ru extends Translations$dialogs$qrScanner$en {
	Translations$dialogs$qrScanner$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get notFound => 'На этом изображении нет QR-кода';
}

// Path: dialogs.crashReport
class Translations$dialogs$crashReport$ru extends Translations$dialogs$crashReport$en {
	Translations$dialogs$crashReport$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get recommended => 'Рекомендуется';
	@override String get email => 'Почта';
	@override String get localOnly => 'Только локально';
	@override String get localOnlyMsg => 'Ничего не отправляется: сохраните, посмотрите или отправьте сами позже.';
	@override String get scrubSecrets => 'Удаляем IP, домены и ключи';
	@override String get encryptingLogs => 'Шифруем логи';
	@override String get notEncrypted => 'Логи не зашифрованы';
	@override String get title => 'В прошлый раз Hiddify вылетел';
	@override String get msg => 'Отправить отчёт разработчикам, чтобы это исправили? Версия приложения, Ваша система и настройки без паролей остаются читаемыми. Детали сбоя, логи и Ваша конфигурация, из которой удалены серверы, ключи и пароли, зашифрованы, поэтому открыть их может только команда Hiddify.';
	@override String get sendHiddify => 'Отправить в Hiddify';
	@override String get sendHiddifyMsg => 'Приложение само отправит отчёт';
	@override String get sent => 'Отчёт отправлен. Спасибо!';
	@override String get sendFailed => 'Не удалось отправить отчёт. Попробуйте отправить его по Email или в Telegram.';
	@override String get subject => 'Отчёт о сбое Hiddify';
	@override String get problemTitle => 'Сообщить о проблеме';
	@override String get problemMsg => 'Расскажите разработчикам, что пошло не так. Версия приложения, Ваша система и настройки без паролей остаются читаемыми. Логи, состояние приложения и подключения, а также Ваша конфигурация, из которой удалены серверы, ключи и пароли, зашифрованы, поэтому открыть их может только команда Hiddify.';
	@override String get description => 'Что произошло? (необязательно)';
	@override String get descriptionHint => 'Что Вы сделали, чего ожидали, что увидели вместо этого';
	@override String get problemSubject => 'Отчёт о проблеме Hiddify';
	@override String get back => 'Назад';
	@override String get chooseHow => 'Как Вы хотите отправить его?';
	@override late final Translations$dialogs$crashReport$steps$ru steps = Translations$dialogs$crashReport$steps$ru._(_root);
	@override late final Translations$dialogs$crashReport$trace$ru trace = Translations$dialogs$crashReport$trace$ru._(_root);
}

// Path: dialogs.keepTop
class Translations$dialogs$keepTop$ru extends Translations$dialogs$keepTop$en {
	Translations$dialogs$keepTop$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Большая подписка';
	@override String subtitle({required Object count}) => 'Прокси: ${count} · если запускать все, расходуются батарея, трафик и память';
	@override String get hint => 'Включить их все снова можно в любой момент, в конце списка прокси.';
	@override String keeping({required Object keep}) => 'Работают ${keep} самых быстрых, остальные на паузе';
	@override String all({required Object count}) => 'Работают все ${count}';
	@override String keep({required Object keep}) => 'Оставить ${keep} самых быстрых';
	@override String useAll({required Object count}) => 'Использовать все ${count}';
	@override String get howMany => 'Сколько оставить';
	@override String get pickByHand => 'Выбрать прокси самому';
	@override String get region => 'Регион';
	@override String get anyRegion => 'Любой регион';
	@override String get keepAnswering => 'Оставить рабочие';
	@override String get keepingAnswering => 'Работают только рабочие';
	@override String get answering => 'Рабочие';
	@override String get everyOne => 'Все';
	@override String get quick => 'Быстрый тест';
	@override String get quickHint => 'Останавливается, как только найдены самые быстрые';
	@override String get quickHelp => 'Что это делает?';
	@override String get quickFirst => 'Сначала проверяются самые быстрые с прошлого раза';
	@override String get quickStop => 'Проверка останавливается, когда остальные раньше были медленнее';
	@override String get quickNew => 'Новые прокси и те, которые не проверялись сутки, проверяются всегда';
}

// Path: dialogs.keepTags
class Translations$dialogs$keepTags$ru extends Translations$dialogs$keepTags$en {
	Translations$dialogs$keepTags$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Выбор прокси';
	@override String get hint => 'Только они работают при каждом подключении.';
	@override String get search => 'Поиск';
	@override String get all => 'Выбрать все';
	@override String get none => 'Очистить';
	@override String run({required Object n}) => 'Использовать эти (${n})';
	@override String get sort => 'Сортировка';
	@override String get sortProfile => 'Порядок профиля';
	@override String get sortPing => 'Пинг';
	@override String get sortDownload => 'Загрузка';
	@override String get sortUpload => 'Отдача';
	@override String selectFastest({required Object n}) => '${n} самых быстрых';
	@override String get statusChosen => 'Выбранные';
	@override String get statusAnswering => 'Отвечают';
	@override String get statusPaused => 'Спят';
	@override String paused({required Object n}) => '${n} прокси спят: у них нет пинга, и их нельзя проверить, пока они не проснутся.';
	@override String get wake => 'Разбудить все для теста';
	@override String get offline => 'Подключитесь, чтобы увидеть пинг и проверить их.';
	@override String get offlineTitle => 'Нет подключения';
	@override String shown({required Object n}) => 'Показано: ${n}';
	@override String get noMatch => 'Нет подходящих прокси';
	@override String get chosenHint => 'Нажмите на прокси выше, чтобы выбрать его';
	@override String get allShown => 'Все они в списке выше';
	@override String get notShown => 'Не показаны:';
	@override String get protocol => 'Протокол';
	@override String get country => 'Страна';
	@override String get anyProtocol => 'Любой протокол';
	@override String get anyCountry => 'Любая страна';
	@override String get otherCountries => 'Другие';
}

// Path: dialogs.localProxy
class Translations$dialogs$localProxy$ru extends Translations$dialogs$localProxy$en {
	Translations$dialogs$localProxy$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get steps => [
		'Откройте настройки прокси в приложении',
		'Выберите SOCKS5 или HTTP',
		'Введите значения ниже · нажмите, чтобы скопировать',
		'Не отключайте Hiddify',
	];
	@override String get hint => 'Режим прокси · как пользоваться';
	@override String get setPassword => 'Задать пароль';
	@override String get removePassword => 'Убрать пароль';
	@override String get manual => 'Вручную';
	@override String get dontShowAgain => 'Больше не показывать';
	@override String get thisDevice => 'Это устройство';
	@override String get otherDevices => 'Другие устройства';
	@override String get server => 'Сервер';
	@override String get noPassword => 'Пароль не задан';
	@override String get turnOnSharing => 'Включить общий доступ';
	@override String get copyLink => 'Копировать ссылку';
	@override String get telegramLink => 'Ссылка для Telegram';
	@override String get fullLink => 'Полная ссылка';
	@override String get portRange => 'Укажите порт от 1024 до 65535';
	@override String get passwordTooShort => 'Не меньше 4 символов';
	@override String get edit => 'Изменить';
}

// Path: dialogs.dbNewerThanApp
class Translations$dialogs$dbNewerThanApp$ru extends Translations$dialogs$dbNewerThanApp$en {
	Translations$dialogs$dbNewerThanApp$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сохранённые данные из более новой версии';
	@override String get msg => 'Ваши профили и настройки сохранены более новой версией Hiddify, и эта старая версия не может их прочитать. Установите последнюю версию, чтобы сохранить их, или удалите их, чтобы использовать эту версию.';
	@override String get deleteData => 'Стереть данные';
	@override String get deleteConfirm => 'Сохранённые данные будут стёрты. Ваши подписки и локальные профили по возможности добавятся снова; всё остальное, сохранённое более новой версией, будет потеряно.';
	@override String get downloadLatest => 'Скачать последнюю версию';
}

// Path: dialogs.dbBroken
class Translations$dialogs$dbBroken$ru extends Translations$dialogs$dbBroken$en {
	Translations$dialogs$dbBroken$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Не удаётся открыть сохранённые данные';
	@override String get msg => 'Hiddify не смог открыть сохранённые профили. Сотрите сохранённые данные, чтобы начать заново: Ваши подписки и локальные профили по возможности добавятся снова, а настройки сохранятся.';
	@override String get wipeData => 'Стереть данные';
	@override String get wipeConfirm => 'Сохранённые данные будут стёрты, и Hiddify начнёт заново. Профили, которые ещё можно прочитать, добавятся снова; остальные восстановить нельзя.';
	@override String get copyError => 'Копировать ошибку';
}

// Path: dialogs.telegramChannel
class Translations$dialogs$telegramChannel$ru extends Translations$dialogs$telegramChannel$en {
	Translations$dialogs$telegramChannel$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hiddify в Telegram';
	@override String get msg => 'Подпишитесь на официальный канал Hiddify: новости, новые версии и советы, как оставаться на связи.';
	@override String get join => 'Подписаться';
}

// Path: connection.health
class Translations$connection$health$ru extends Translations$connection$health$en {
	Translations$connection$health$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Проверка подключения';
	@override String get allGood => 'Трафик проходит';
	@override String get pickDead => 'Выбранный прокси не отвечает';
	@override String hopPending({required Object chain}) => '${chain}: подключение…';
	@override String hopFailed({required Object chain}) => '${chain}: не удалось подключиться';
	@override String get coreTesting => 'Проверка серверов…';
	@override String get coreNone => 'Ни один сервер не отвечает';
	@override String get fastest => 'Самый быстрый сервер';
	@override String get yourServer => 'Выбранный прокси';
	@override String get notResponding => 'Не отвечает';
	@override String get testing => 'Проверка…';
	@override String get useFastest => 'Переключиться на самый быстрый';
	@override String get hopReady => 'Подключено';
	@override String get hopConnecting => 'Подключение…';
	@override String get hopBroken => 'Не удалось подключиться';
	@override String get hopNoReply => 'Подключено, но не отвечает';
	@override String get hopBlocked => 'Ждёт ответа выбранного прокси';
	@override String get retry => 'Проверить снова';
	@override String get change => 'Изменить';
	@override String get turnOff => 'Выключить';
}

// Path: errors.connection
class Translations$errors$connection$ru extends Translations$errors$connection$en {
	Translations$errors$connection$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get unexpected => 'Непредвиденная ошибка подключения';
	@override String get timeout => 'Тайм-аут подключения';
	@override String get badResponse => 'Неверный ответ сервера';
	@override String get connectionError => 'Ошибка подключения';
	@override String get badCertificate => 'Недействительный сертификат';
}

// Path: errors.profiles
class Translations$errors$profiles$ru extends Translations$errors$profiles$en {
	Translations$errors$profiles$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get unexpected => 'Непредвиденная ошибка';
	@override String get notFound => 'Профиль не найден';
	@override String get invalidConfig => 'Неверная конфигурация';
	@override String get invalidUrl => 'Неверный URL';
	@override String get canceledByUser => 'Отменено пользователем';
	@override late final Translations$errors$profiles$content$ru content = Translations$errors$profiles$content$ru._(_root);
}

// Path: errors.download
class Translations$errors$download$ru extends Translations$errors$download$en {
	Translations$errors$download$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get details => 'Подробности';
	@override String get errorCode => 'Код ошибки';
	@override String get technicalDetails => 'Технические подробности';
	@override String get whatToTry => 'Что можно попробовать';
	@override String get copyDetails => 'Скопировать подробности';
	@override late final Translations$errors$download$side$ru side = Translations$errors$download$side$ru._(_root);
	@override late final Translations$errors$download$path$ru path = Translations$errors$download$path$ru._(_root);
	@override late final Translations$errors$download$serverError$ru serverError = Translations$errors$download$serverError$ru._(_root);
	@override late final Translations$errors$download$notFound$ru notFound = Translations$errors$download$notFound$ru._(_root);
	@override late final Translations$errors$download$denied$ru denied = Translations$errors$download$denied$ru._(_root);
	@override late final Translations$errors$download$tooManyRequests$ru tooManyRequests = Translations$errors$download$tooManyRequests$ru._(_root);
	@override late final Translations$errors$download$badStatus$ru badStatus = Translations$errors$download$badStatus$ru._(_root);
	@override late final Translations$errors$download$tooLarge$ru tooLarge = Translations$errors$download$tooLarge$ru._(_root);
	@override late final Translations$errors$download$noInternet$ru noInternet = Translations$errors$download$noInternet$ru._(_root);
	@override late final Translations$errors$download$dns$ru dns = Translations$errors$download$dns$ru._(_root);
	@override late final Translations$errors$download$certificate$ru certificate = Translations$errors$download$certificate$ru._(_root);
	@override late final Translations$errors$download$reset$ru reset = Translations$errors$download$reset$ru._(_root);
	@override late final Translations$errors$download$tls$ru tls = Translations$errors$download$tls$ru._(_root);
	@override late final Translations$errors$download$refused$ru refused = Translations$errors$download$refused$ru._(_root);
	@override late final Translations$errors$download$timeout$ru timeout = Translations$errors$download$timeout$ru._(_root);
	@override late final Translations$errors$download$unknown$ru unknown = Translations$errors$download$unknown$ru._(_root);
}

// Path: errors.connectivity
class Translations$errors$connectivity$ru extends Translations$errors$connectivity$en {
	Translations$errors$connectivity$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get unexpected => 'Непредвиденный сбой';
	@override String get missingVpnPermission => 'Отсутствует разрешение на VPN';
	@override String get missingNotificationPermission => 'Отсутствует разрешение на уведомления';
	@override String get core => 'Ошибка ядра';
}

// Path: errors.singbox
class Translations$errors$singbox$ru extends Translations$errors$singbox$en {
	Translations$errors$singbox$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get serviceNotRunning => 'Служба не запущена';
	@override String get missingPrivilege => 'Отсутствуют права';
	@override String get missingPrivilegeMsg => 'Режим VPN не может запуститься. Перезапустите приложение от имени администратора или измените режим службы.';
	@override String get tunAddressInUse => 'Другой VPN активен';
	@override String get tunAddressInUseMsg => 'Режим VPN не может запуститься. Отключите другой VPN или измените режим службы.';
	@override String get invalidConfigOptions => 'Неверные параметры конфигурации';
	@override String get invalidConfig => 'Неверная конфигурация';
	@override String get missingConfig => 'Конфигурация этого профиля отсутствует. Обновите профиль или добавьте его снова.';
}

// Path: errors.warp
class Translations$errors$warp$ru extends Translations$errors$warp$en {
	Translations$errors$warp$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get missingLicense => 'Отсутствует лицензия WARP';
	@override String get missingLicenseMsg => 'Этот профиль использует WARP. Примите лицензию WARP, чтобы продолжить.';
}

// Path: errors.psiphon
class Translations$errors$psiphon$ru extends Translations$errors$psiphon$en {
	Translations$errors$psiphon$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get missingLicense => 'Требуется лицензия Psiphon';
	@override String get missingLicenseMsg => 'Этот профиль использует Psiphon. Примите лицензию Psiphon, чтобы продолжить.';
}

// Path: common.msg.permission
class Translations$common$msg$permission$ru extends Translations$common$msg$permission$en {
	Translations$common$msg$permission$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get denied => 'Доступ запрещен';
}

// Path: common.msg.export
class Translations$common$msg$export$ru extends Translations$common$msg$export$en {
	Translations$common$msg$export$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$common$msg$export$clipboard$ru clipboard = Translations$common$msg$export$clipboard$ru._(_root);
	@override late final Translations$common$msg$export$file$ru file = Translations$common$msg$export$file$ru._(_root);
}

// Path: common.msg.import
class Translations$common$msg$import$ru extends Translations$common$msg$import$en {
	Translations$common$msg$import$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get confirm => 'Подтвердить импорт';
	@override String get success => 'Импортировано';
	@override String get failure => 'Не удалось импортировать';
}

// Path: common.msg.autoSave
class Translations$common$msg$autoSave$ru extends Translations$common$msg$autoSave$en {
	Translations$common$msg$autoSave$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get success => 'Изменения автоматически сохранены';
}

// Path: pages.proxies.sortOptions
class Translations$pages$proxies$sortOptions$ru extends Translations$pages$proxies$sortOptions$en {
	Translations$pages$proxies$sortOptions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get unsorted => 'По умолчанию';
	@override String get name => 'По алфавиту';
	@override String get delay => 'По задержке';
	@override String get usage => 'По использованию';
	@override String get upload => 'По скорости отдачи';
	@override String get download => 'По скорости загрузки';
}

// Path: pages.proxies.ipInfo
class Translations$pages$proxies$ipInfo$ru extends Translations$pages$proxies$ipInfo$en {
	Translations$pages$proxies$ipInfo$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get address => 'IP-адрес';
	@override String get country => 'Страна';
	@override String get organization => 'Организация';
}

// Path: pages.proxies.delay
class Translations$pages$proxies$delay$ru extends Translations$pages$proxies$delay$en {
	Translations$pages$proxies$delay$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String result({required Object delay}) => 'Задержка: ${delay} мс';
	@override String get timeout => 'Тайм-аут теста задержки';
	@override String get unavailable => 'Недоступен';
	@override String get testing => 'Задержка: тестирование…';
}

// Path: pages.proxies.status
class Translations$pages$proxies$status$ru extends Translations$pages$proxies$status$en {
	Translations$pages$proxies$status$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get connecting => 'Подключение';
	@override String get registering => 'Регистрация';
	@override String get failed => 'Ошибка';
	@override String get ready => 'Готов';
	@override String get searching => 'Поиск';
	@override String get reconnecting => 'Переподключение';
	@override String get resting => 'Спит';
}

// Path: pages.proxies.keepTop
class Translations$pages$proxies$keepTop$ru extends Translations$pages$proxies$keepTop$en {
	Translations$pages$proxies$keepTop$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String picking({required Object keep, required Object count}) => 'Поиск ${keep} самых быстрых из ${count}…';
	@override String get pickingBody => 'Все прокси проверяются один раз, затем активными остаются только самые быстрые.';
	@override String thenFastest({required Object keep, required Object where}) => 'После теста продолжат работать только ${keep} самых быстрых${where}.';
	@override String thenWorking({required Object where}) => 'После теста продолжат работать только рабочие прокси${where}.';
	@override String thenAll({required Object where}) => 'После теста продолжат работать только прокси${where}.';
	@override String inRegions({required Object flags}) => ' в ${flags}';
	@override String pickingAnswering({required Object count}) => 'Проверка всех прокси: ${count}…';
	@override String keptAnswering({required Object n, required Object where}) => 'Работают ${n} рабочих прокси${where}';
	@override String kept({required Object n}) => 'Работают ${n} самых быстрых';
	@override String keptFastest({required Object n, required Object where}) => 'Работают ${n} самых быстрых${where}';
	@override String keptBody({required Object paused}) => 'Остальные ${paused} прокси спят, чтобы беречь батарею и трафик.';
	@override String showAll({required Object count}) => 'Показать все ${count}';
	@override String big({required Object count}) => 'Работают ${count} прокси';
	@override String bigBody({required Object keep}) => 'Оставьте только ${keep} самых быстрых, чтобы беречь батарею и трафик.';
	@override String keep({required Object keep}) => 'Оставить ${keep} самых быстрых';
	@override String get change => 'Изменить количество';
	@override String chosen({required Object n}) => 'Работают выбранные Вами прокси: ${n}';
	@override String get choose => 'Выбрать';
	@override String restingShow({required Object n}) => 'Показать ${n} спящих прокси';
	@override String get restingHide => 'Скрыть спящие прокси';
	@override String get restingHint => 'Спящий прокси не загружен. Нажмите на него, чтобы разбудить: он загрузится и будет проверен. Нажмите и удерживайте, чтобы закрепить.';
	@override String restingTitle({required Object n}) => '${n} прокси спят';
	@override String get restingWhy => 'Только самые быстрые остаются активными, чтобы устройство работало быстро и экономило заряд и трафик. Нажмите на любой из них, чтобы разбудить.';
	@override String fasterElsewhere({required Object n}) => '${n} прокси в других регионах быстрее';
	@override String get anyRegion => 'Показать все регионы';
	@override String get running => 'работает';
	@override String get testing => 'тестирование…';
	@override String get untested => 'осталось проверить…';
	@override String modeTop({required Object keep}) => 'Лучшие ${keep}';
	@override String get modeWorking => 'Только работающие';
	@override String get modeChosen => 'Ваш выбор';
	@override String onlyAnswer({required Object keep, required Object n}) => 'Лучшие ${keep} · отвечает только ${n}';
	@override String get working => 'работают';
	@override String get failing => 'не работают';
}

// Path: pages.proxies.upload
class Translations$pages$proxies$upload$ru extends Translations$pages$proxies$upload$en {
	Translations$pages$proxies$upload$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get test => 'Проверить скорость отдачи';
	@override String get failed => 'Не удалось начать проверку скорости';
	@override String get hint => 'Нажатие: скорость отдачи · Удержание: скорость загрузки';
	@override String get hintBoth => 'Нажатие: обе скорости · Удержание: скорость загрузки';
}

// Path: pages.proxies.speedTest
class Translations$pages$proxies$speedTest$ru extends Translations$pages$proxies$speedTest$en {
	Translations$pages$proxies$speedTest$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Тест скорости';
	@override String get what => 'Что проверять';
	@override String get download => 'Загрузка';
	@override String get upload => 'Отдача';
	@override String get amount => 'Объём на прокси';
	@override String get proxies => 'Какие прокси';
	@override String get proxiesHint => 'Самые быстрые по пингу';
	@override String get all => 'Все';
	@override String fastest({required Object n}) => '${n} самых быстрых';
	@override String through({required Object n, required Object count}) => '${n} МБ через каждый из ${count} самых быстрых';
	@override String throughAll({required Object n, required Object count}) => '${n} МБ через каждый из ${count} прокси';
	@override String throughEach({required Object n}) => '${n} МБ через каждый прокси';
	@override String get start => 'Начать тест';
	@override String get save => 'Сохранить';
	@override String get testDownload => 'Проверить скорость загрузки';
	@override String get both => 'Оба';
	@override String get bothWays => 'на загрузку и отдачу';
	@override String get amountHint => 'больше — точнее';
	@override String get clear => 'Очистить сохранённые результаты';
	@override String get cleared => 'Очищено';
	@override String get which => 'Какие прокси';
	@override String shown({required Object n}) => 'Показанные (${n})';
	@override String chosen({required Object n}) => 'Выбранные (${n})';
}

// Path: pages.proxies.single
class Translations$pages$proxies$single$ru extends Translations$pages$proxies$single$en {
	Translations$pages$proxies$single$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get share => 'Поделиться';
	@override String get edit => 'Изменить';
	@override String get shareTitle => 'Поделиться прокси';
	@override String get configHint => 'Только этот прокси и все прокси, через которые он подключается. Hiddify импортирует его как любую конфигурацию.';
	@override String get editTitle => 'Изменить как новый профиль';
	@override String editMsg({required Object name}) => '«${name}» копируется в новый профиль, который можно изменить. Оригинал остаётся без изменений, так как подписка заменяет свои прокси при каждом обновлении.';
	@override String get editConfirm => 'Копировать и изменить';
	@override String savedAsProfile({required Object name}) => 'Скопировано в новый профиль «${name}»';
	@override String get failed => 'Не удалось прочитать конфигурацию этого прокси';
}

// Path: pages.profiles.fromPhone
class Translations$pages$profiles$fromPhone$ru extends Translations$pages$profiles$fromPhone$en {
	Translations$pages$profiles$fromPhone$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Добавить с телефона';
	@override String get scan => 'Отсканируйте этот код камерой телефона, вставьте ссылку на подписку и отправьте её.';
	@override String get sameNetwork => 'Телефон и этот телевизор должны быть подключены к одной сети Wi-Fi.';
	@override String get noNetwork => 'Телевизор не подключён к локальной сети. Подключите его к Wi-Fi, чтобы добавить ссылку с телефона.';
	@override String get locked => 'Было введено слишком много неверных кодов, поэтому доступ заблокирован. Закройте и откройте снова, чтобы получить новый код.';
	@override String get received => 'Получено с телефона';
	@override String from({required Object address}) => 'С адреса ${address}';
	@override late final Translations$pages$profiles$fromPhone$page$ru page = Translations$pages$profiles$fromPhone$page$ru._(_root);
}

// Path: pages.profiles.share
class Translations$pages$profiles$share$ru extends Translations$pages$profiles$share$en {
	Translations$pages$profiles$share$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Поделиться профилем';
	@override String get scanHint => 'Отсканируйте его в Hiddify на другом устройстве, чтобы добавить этот профиль';
	@override String get link => 'Ссылка на подписку';
	@override String get config => 'Конфигурация';
	@override String get configHint => 'Полный JSON, с которым работает этот профиль, включая Ваши настройки';
	@override String get configFailed => 'Не удалось собрать конфигурацию';
	@override String get copy => 'Копировать';
	@override String get shareFile => 'Поделиться';
	@override String get saveFile => 'Сохранить';
	@override String get tooLargeToCopy => 'Слишком большой размер для буфера обмена: поделитесь или сохраните файлом';
	@override late final Translations$pages$profiles$share$toTv$ru toTv = Translations$pages$profiles$share$toTv$ru._(_root);
}

// Path: pages.profiles.msg
class Translations$pages$profiles$msg$ru extends Translations$pages$profiles$msg$en {
	Translations$pages$profiles$msg$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$pages$profiles$msg$save$ru save = Translations$pages$profiles$msg$save$ru._(_root);
	@override String get invalidUrl => 'Неверный URL';
	@override late final Translations$pages$profiles$msg$add$ru add = Translations$pages$profiles$msg$add$ru._(_root);
	@override late final Translations$pages$profiles$msg$update$ru update = Translations$pages$profiles$msg$update$ru._(_root);
	@override late final Translations$pages$profiles$msg$delete$ru delete = Translations$pages$profiles$msg$delete$ru._(_root);
}

// Path: pages.profiles.removeInactive
class Translations$pages$profiles$removeInactive$ru extends Translations$pages$profiles$removeInactive$en {
	Translations$pages$profiles$removeInactive$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get action => 'Удалить неактивные подписки';
	@override String get title => 'Удалить неактивные подписки';
	@override String get hint => 'Эти подписки больше не работают. Отмеченные будут удалены; снимите отметку с тех, которые хотите оставить.';
	@override String get none => 'Нет неактивных подписок';
	@override String remove({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count,
		one: 'Удалить: ${count}',
		other: 'Удалить: ${count}',
	);
	@override late final Translations$pages$profiles$removeInactive$reason$ru reason = Translations$pages$profiles$removeInactive$reason$ru._(_root);
}

// Path: pages.profileDetails.form
class Translations$pages$profileDetails$form$ru extends Translations$pages$profileDetails$form$en {
	Translations$pages$profileDetails$form$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get nameHint => 'Имя профиля';
	@override String get emptyName => 'Имя обязательно для заполнения';
	@override String get invalidUrl => 'Неверный URL';
	@override String get urlHint => 'Полный URL конфигурации';
	@override String get disableAutoUpdate => 'Отключить автообновление';
	@override String get autoUpdateInterval => 'Интервал автообновления';
	@override String get loading => 'Добавление профиля…';
	@override String retrying({required Object failed, required Object reason}) => 'Попытка ${failed} не удалась: ${reason}';
	@override String retryingNext({required Object next, required Object of}) => 'Пробуем ещё раз (${next} из ${of})…';
	@override String get adminPreference => 'Права администратора';
	@override String get adminPreferenceAskEachTime => 'Спрашивать каждый раз';
	@override String get adminPreferencePreferAdmin => 'Всегда с правами администратора';
	@override String get adminPreferencePreferNoAdmin => 'Всегда продолжать без прав администратора';
	@override String get adminPreferenceReset => 'Спрашивать каждый раз о правах администратора';
}

// Path: pages.settings.options
class Translations$pages$settings$options$ru extends Translations$pages$settings$options$en {
	Translations$pages$settings$options$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$pages$settings$options$import$ru import = Translations$pages$settings$options$import$ru._(_root);
	@override late final Translations$pages$settings$options$export$ru export = Translations$pages$settings$options$export$ru._(_root);
	@override String get reset => 'Сбросить настройки';
}

// Path: pages.settings.general
class Translations$pages$settings$general$ru extends Translations$pages$settings$general$en {
	Translations$pages$settings$general$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Общие';
	@override String get locale => 'Язык';
	@override String get themeMode => 'Тема оформления';
	@override late final Translations$pages$settings$general$themeModes$ru themeModes = Translations$pages$settings$general$themeModes$ru._(_root);
	@override String get enableAnalytics => 'Включить аналитику';
	@override String get enableAnalyticsMsg => 'Отправлять аналитику и отчеты о сбоях с Вашего устройства, чтобы помочь улучшить приложение';
	@override String get reduceAnimations => 'Меньше анимации';
	@override String get reduceAnimationsMsg => 'Свечение вокруг кнопки подключения не движется, пока есть подключение, — это экономит батарею';
	@override String get dynamicNotification => 'Отображать скорость в уведомлении';
	@override String get hapticFeedback => 'Тактильный отклик';
	@override String get alwaysOnVpn => 'Постоянное VPN-подключение';
	@override String get actionAtClosing => 'При закрытии окна';
	@override String get autoStart => 'Запускать при входе в систему';
	@override String get silentStart => 'Запускать свернутым';
	@override String get ignoreBatteryOptimizations => 'Отключить оптимизацию батареи';
	@override String get ignoreBatteryOptimizationsMsg => 'Снять ограничения для оптимальной работы VPN';
	@override String get memoryLimit => 'Ограничение памяти';
	@override String get memoryLimitMsg => 'Включите, если Вы сталкиваетесь с ошибками нехватки памяти или частыми сбоями приложения';
	@override String get connectionTestUrl => 'URL для теста соединения';
	@override String get clashApiPort => 'Порт Clash API';
	@override String get useSystemTlsEngine => 'Использовать TLS системы, если доступен';
	@override String get useSystemTlsEngineMsg => 'Подключения без отпечатка TLS используют TLS macOS, iOS или Windows, если он прошёл проверку на этом устройстве; иначе они выглядят как Chrome.';
	@override String get uploadTestSize => 'Объём проверки отдачи';
	@override String megabytes({required Object n}) => '${n} МБ';
	@override String get speedTest => 'Тест скорости';
	@override String get subscriptionUserAgent => 'User agent подписки';
	@override String subscriptionUserAgentDefault({required Object userAgent}) => 'По умолчанию: ${userAgent}';
	@override String get sendHwid => 'Отправлять ID устройства (HWID)';
	@override String get sendHwidMsg => 'Позволяет провайдеру считать ваши устройства для подписок с ограничением числа устройств';
	@override String get hwid => 'ID устройства (HWID)';
	@override String get hwidMsg => 'Для каждого домена подписки из него создаётся свой ID. Можно задать любое значение или сбросить, чтобы создать новый случайный.';
	@override String get hwidAsIsMsg => 'Отправляется как есть во все подписки. Можно задать любое значение, например HWID другого приложения, или сбросить, чтобы создать новый случайный.';
	@override String get uniqueHwid => 'Свой ID устройства для каждого провайдера';
	@override String get uniqueHwidMsg => 'Разные провайдеры не смогут понять, что это одно устройство. Выключите, чтобы отправлять ID ниже как есть.';
}

// Path: pages.settings.routing
class Translations$pages$settings$routing$ru extends Translations$pages$settings$routing$en {
	Translations$pages$settings$routing$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Маршрутизация';
	@override late final Translations$pages$settings$routing$routeRule$ru routeRule = Translations$pages$settings$routing$routeRule$ru._(_root);
	@override late final Translations$pages$settings$routing$builtinRules$ru builtinRules = Translations$pages$settings$routing$builtinRules$ru._(_root);
	@override late final Translations$pages$settings$routing$appBasedRouting$ru appBasedRouting = Translations$pages$settings$routing$appBasedRouting$ru._(_root);
	@override String get region => 'Регион';
	@override late final Translations$pages$settings$routing$regions$ru regions = Translations$pages$settings$routing$regions$ru._(_root);
	@override String get resolveDestination => 'Определять адрес назначения';
	@override String get resolveDestinationHint => 'Сначала определяет IP доменов, чтобы к ним применялись и IP-правила (регион, локальная сеть); немного медленнее';
	@override String get ipv6Route => 'IPv6';
	@override String get ipv6RouteHelpTitle => 'Почему IPv6 выключен?';
	@override String get ipv6RouteTurnOnTitle => 'Включить IPv6?';
	@override String get ipv6RouteTurnOn => 'Включить';
	@override String get ipv6RouteHelp => 'У большинства прокси на выходе нет IPv6.\n\nПодключение, которое прокси не может передать, обрывается сразу после открытия, а браузеры не повторяют его по IPv4, поэтому Google и YouTube не загружаются.\n\nКогда функция включена, каждый прокси один раз проверяется при тесте соединения. IPv6 используется только через прокси, который его поддерживает; всё остальное незаметно идёт по IPv4.\n\nIPv6 всегда идёт внутри VPN, а не в обход него.';
	@override late final Translations$pages$settings$routing$ipv6Modes$ru ipv6Modes = Translations$pages$settings$routing$ipv6Modes$ru._(_root);
}

// Path: pages.settings.dns
class Translations$pages$settings$dns$ru extends Translations$pages$settings$dns$en {
	Translations$pages$settings$dns$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'DNS';
	@override String get remoteDns => 'Удаленный DNS';
	@override String get remoteDnsDomainStrategy => 'Стратегия домена удаленного DNS';
	@override String get directDns => 'Распознаватель исходящего сервера (напрямую)';
	@override String get directDnsDomainStrategy => 'Стратегия исходящего домена';
	@override String get enableFakeDns => 'Включить поддельный DNS';
	@override late final Translations$pages$settings$dns$domainStrategy$ru domainStrategy = Translations$pages$settings$dns$domainStrategy$ru._(_root);
}

// Path: pages.settings.inbound
class Translations$pages$settings$inbound$ru extends Translations$pages$settings$inbound$en {
	Translations$pages$settings$inbound$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Входящие';
	@override String get serviceMode => 'Режим службы';
	@override late final Translations$pages$settings$inbound$serviceModes$ru serviceModes = Translations$pages$settings$inbound$serviceModes$ru._(_root);
	@override late final Translations$pages$settings$inbound$shortServiceModes$ru shortServiceModes = Translations$pages$settings$inbound$shortServiceModes$ru._(_root);
	@override String get strictRoute => 'Строгая маршрутизация';
	@override String get tunImplementation => 'Реализация TUN';
	@override late final Translations$pages$settings$inbound$tunImplementations$ru tunImplementations = Translations$pages$settings$inbound$tunImplementations$ru._(_root);
	@override String get mixedPort => 'Порт прокси (SOCKS5/4, HTTP)';
	@override String get tproxyPort => 'Порт прозрачного прокси';
	@override String get directPort => 'Локальный порт direct';
	@override String get redirectPort => 'Порт перенаправления';
	@override String get lanSharing => 'Безопасный общий доступ к VPN';
	@override String get connectionSharing => 'Общий доступ к подключению';
	@override String get qrCode => 'QR-код';
	@override String get closedInVpn => 'закрыт в режиме VPN, если не открыт для сети';
	@override String get proxySecret => 'Пароль прокси';
	@override String get noSecret => 'Без пароля: порт может использовать любое приложение или устройство';
	@override String get generateSecret => 'Создать новый';
	@override String get removeSecret => 'Удалить пароль?';
	@override String get removeSecretMsg => 'Без пароля прокси сможет использовать любое приложение на этом устройстве, а при общем доступе — любое устройство в сети, без пользователя и пароля. Удаляйте на свой риск.';
	@override String get localProxy => 'Локальный прокси';
	@override String get localProxyInVpn => 'Оставлять открытым в режиме VPN';
	@override String get localProxyInVpnHint => 'Приложения и так идут через VPN; только для приложений, настроенных на прокси';
	@override String get localProxyAuth => 'Требовать пароль';
	@override String get localProxyAuthHint => 'Некоторые приложения, например браузеры, не умеют передавать пароль SOCKS';
	@override String get notAsSystemProxy => 'Не запрашивается для системного прокси — он не умеет его передать';
	@override String get lanGroup => 'Общий доступ в локальной сети';
	@override String get lanSharingPort => 'Порт общего доступа';
	@override String get otherPorts => 'Другие порты';
	@override String get closedInVpnLocal => 'закрыт в режиме VPN';
}

// Path: pages.settings.tlsTricks
class Translations$pages$settings$tlsTricks$ru extends Translations$pages$settings$tlsTricks$en {
	Translations$pages$settings$tlsTricks$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Хитрости TLS';
	@override String get enable => 'Включить фрагментацию';
	@override String get packets => 'Пакеты фрагментации';
	@override String get packetsTlsHello => 'TLS Hello';
	@override String get packets1_1 => '1-1';
	@override String get packets1_2 => '1-2';
	@override String get packets1_3 => '1-3';
	@override String get packets1_4 => '1-4';
	@override String get packets1_5 => '1-5';
	@override String get size => 'Размер фрагмента';
	@override String get sleep => 'Задержка фрагмента';
	@override late final Translations$pages$settings$tlsTricks$mixedSniCase$ru mixedSniCase = Translations$pages$settings$tlsTricks$mixedSniCase$ru._(_root);
	@override late final Translations$pages$settings$tlsTricks$padding$ru padding = Translations$pages$settings$tlsTricks$padding$ru._(_root);
}

// Path: pages.settings.chain
class Translations$pages$settings$chain$ru extends Translations$pages$settings$chain$en {
	Translations$pages$settings$chain$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$pages$settings$chain$quick$ru quick = Translations$pages$settings$chain$quick$ru._(_root);
	@override String get title => 'Цепь';
	@override String get subtitle => 'Дополнительная защита и обход блокировок';
	@override String get needProfile => 'Сначала добавьте профиль, чтобы использовать цепочку';
	@override String get finalIp => 'Конечный IP';
	@override late final Translations$pages$settings$chain$levels$ru levels = Translations$pages$settings$chain$levels$ru._(_root);
	@override late final Translations$pages$settings$chain$warp$ru warp = Translations$pages$settings$chain$warp$ru._(_root);
	@override late final Translations$pages$settings$chain$psiphon$ru psiphon = Translations$pages$settings$chain$psiphon$ru._(_root);
	@override late final Translations$pages$settings$chain$profile$ru profile = Translations$pages$settings$chain$profile$ru._(_root);
}

// Path: dialogs.sortProfiles.sort
class Translations$dialogs$sortProfiles$sort$ru extends Translations$dialogs$sortProfiles$sort$en {
	Translations$dialogs$sortProfiles$sort$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get name => 'По алфавиту';
	@override String get lastUpdate => 'По последнему обновлению';
}

// Path: dialogs.sortProfiles.direction
class Translations$dialogs$sortProfiles$direction$ru extends Translations$dialogs$sortProfiles$direction$en {
	Translations$dialogs$sortProfiles$direction$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get newestFirst => 'Сначала новые';
	@override String get oldestFirst => 'Сначала старые';
}

// Path: dialogs.confirmation.settings
class Translations$dialogs$confirmation$settings$ru extends Translations$dialogs$confirmation$settings$en {
	Translations$dialogs$confirmation$settings$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$dialogs$confirmation$settings$import$ru import = Translations$dialogs$confirmation$settings$import$ru._(_root);
}

// Path: dialogs.confirmation.profile
class Translations$dialogs$confirmation$profile$ru extends Translations$dialogs$confirmation$profile$en {
	Translations$dialogs$confirmation$profile$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$dialogs$confirmation$profile$delete$ru delete = Translations$dialogs$confirmation$profile$delete$ru._(_root);
}

// Path: dialogs.confirmation.appList
class Translations$dialogs$confirmation$appList$ru extends Translations$dialogs$confirmation$appList$en {
	Translations$dialogs$confirmation$appList$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$dialogs$confirmation$appList$import$ru import = Translations$dialogs$confirmation$appList$import$ru._(_root);
}

// Path: dialogs.confirmation.routeRule
class Translations$dialogs$confirmation$routeRule$ru extends Translations$dialogs$confirmation$routeRule$en {
	Translations$dialogs$confirmation$routeRule$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$dialogs$confirmation$routeRule$delete$ru delete = Translations$dialogs$confirmation$routeRule$delete$ru._(_root);
}

// Path: dialogs.confirmation.addProfileByDeepLinkWarning
class Translations$dialogs$confirmation$addProfileByDeepLinkWarning$ru extends Translations$dialogs$confirmation$addProfileByDeepLinkWarning$en {
	Translations$dialogs$confirmation$addProfileByDeepLinkWarning$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Добавить профиль?';
	@override String message({required Object host}) => 'Внешняя ссылка от «${host}» хочет добавить новый профиль. Импортировать?';
}

// Path: dialogs.confirmation.importRouteRuleByDeepLinkWarning
class Translations$dialogs$confirmation$importRouteRuleByDeepLinkWarning$ru extends Translations$dialogs$confirmation$importRouteRuleByDeepLinkWarning$en {
	Translations$dialogs$confirmation$importRouteRuleByDeepLinkWarning$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Импортировать правило маршрутизации?';
	@override String get message => 'Правила маршрутизации определяют, куда идет Ваш трафик.\nИмпортируйте их только из источника, которому доверяете.';
}

// Path: dialogs.adminBgService.vpnNeedsAdmin
class Translations$dialogs$adminBgService$vpnNeedsAdmin$ru extends Translations$dialogs$adminBgService$vpnNeedsAdmin$en {
	Translations$dialogs$adminBgService$vpnNeedsAdmin$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Нужны права администратора';
	@override String get vpnMode => 'Режим VPN';
	@override String get allApps => 'Все приложения';
	@override String get recommended => 'Рекомендуется';
	@override String get systemProxyMode => 'Системный прокси';
	@override String get someApps => 'Браузеры и большинство приложений';
	@override String get switched => 'Включён режим системного прокси. Его можно изменить в настройках.';
	@override String get waitingTitle => 'Ожидание прав администратора';
	@override String get waitingMsg => 'Hiddify ждёт, пока Вы разрешите режим VPN.';
	@override String get waitingWhere => 'В открывшемся окне:';
	@override String get waitingWindows => 'Нажмите «Да».';
	@override String get waitingMac => 'Введите пароль от Mac и подтвердите.';
	@override String get waitingLinux => 'Введите пароль и подтвердите.';
	@override String get back => 'Назад';
	@override String get needsAdmin => 'Нужны права администратора, один раз';
	@override String get needsAdminAppImage => 'Нужны права администратора при каждом запуске';
	@override String get noAdmin => 'Права администратора не нужны';
	@override String get someAppsExcept => 'Telegram и несколько приложений не охвачены';
	@override String get useVpn => 'Использовать режим VPN';
	@override String get useSystemProxy => 'Использовать системный прокси';
	@override String get helpTooltip => 'Что это?';
	@override String get helpWhatTitle => 'Как это работает';
	@override String get helpProsTitle => 'Плюсы';
	@override String get helpConsTitle => 'Что учесть';
	@override late final Translations$dialogs$adminBgService$vpnNeedsAdmin$helpVpn$ru helpVpn = Translations$dialogs$adminBgService$vpnNeedsAdmin$helpVpn$ru._(_root);
	@override late final Translations$dialogs$adminBgService$vpnNeedsAdmin$helpSystemProxy$ru helpSystemProxy = Translations$dialogs$adminBgService$vpnNeedsAdmin$helpSystemProxy$ru._(_root);
}

// Path: dialogs.adminBgService.proxyNeedsAdmin
class Translations$dialogs$adminBgService$proxyNeedsAdmin$ru extends Translations$dialogs$adminBgService$proxyNeedsAdmin$en {
	Translations$dialogs$adminBgService$proxyNeedsAdmin$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Рекомендуются права администратора';
	@override String get msg => 'Некоторые настройки этого профиля лучше работают с правами администратора. Можно запустить с правами администратора или продолжить без них и отключить эти настройки для этого подключения.';
	@override String get seeConfigs => 'Показать конфигурации';
	@override String get hideConfigs => 'Скрыть конфигурации';
	@override String get neverAskAgain => 'Больше не спрашивать для этого профиля';
	@override String get runAsAdmin => 'Запустить от имени администратора';
	@override String get continueWithoutAdmin => 'Продолжить без прав администратора';
	@override String get elevationFailedTitle => 'Не удалось получить права администратора';
	@override String get elevationFailedMsg => 'Запрос прав администратора отклонён или завершился ошибкой. Попробуйте ещё раз или продолжите без прав администратора для этого подключения.';
	@override String get tryAgain => 'Попробовать ещё раз';
}

// Path: dialogs.noActiveProfile.helpBtn
class Translations$dialogs$noActiveProfile$helpBtn$ru extends Translations$dialogs$noActiveProfile$helpBtn$en {
	Translations$dialogs$noActiveProfile$helpBtn$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => 'Покажите, как';
	@override String get url => 'https://hiddify.com/manager/';
}

// Path: dialogs.crashReport.steps
class Translations$dialogs$crashReport$steps$ru extends Translations$dialogs$crashReport$steps$en {
	Translations$dialogs$crashReport$steps$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get preparing => 'Сбор логов и настроек…';
	@override String get prepareFailed => 'Не удалось подготовить отчёт. Вернитесь назад и попробуйте снова.';
	@override String get uploading => 'Загрузка…';
	@override String get save => 'Сохранить отчёт';
	@override String get saveDesktopMsg => 'Выберите, где его сохранить';
	@override String get saveMobileMsg => 'В меню выберите «Сохранить в Файлы» или «Загрузки»';
	@override String get openBot => 'Откройте бота поддержки и нажмите «Start»';
	@override String get openBotButton => 'Открыть бота';
	@override String get openMail => 'Откройте почтовое приложение';
	@override String openMailMsg({required Object address}) => 'Новое письмо на ${address} с заполненной темой';
	@override String get openMailButton => 'Открыть почту';
	@override String get attachSend => 'Прикрепите отчёт к новому письму и отправьте его';
	@override String get openGithub => 'Открыть новый тикет о проблеме на GitHub';
	@override String get openGithubMsg => 'Войдите в GitHub. Ваше описание, платформа, версия и система уже заполнены.';
	@override String get openGithubButton => 'Открыть GitHub';
	@override String get dropInIssue => 'Прикрепите отчёт и нажмите «Create»';
	@override String get telegramPrivate => 'Приватно: отчёт видит только команда поддержки Hiddify.';
	@override String get emailPrivate => 'Приватно: отчёт читает только команда Hiddify.';
	@override String get attachInChat => 'Прикрепите отчёт в чате с ботом и отправьте его';
	@override String get attachHow => 'Перетащите файл или используйте скрепку';
	@override String get dropInIssueHow => 'Перетащите файл в «Additional Context» или нажмите на полосу под этим полем';
	@override String get ready => 'Отчёт готов';
	@override String get saveUnencryptedCopy => 'Сохранить незашифрованную копию';
}

// Path: dialogs.crashReport.trace
class Translations$dialogs$crashReport$trace$ru extends Translations$dialogs$crashReport$trace$en {
	Translations$dialogs$crashReport$trace$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get offerTitle => 'Поймать проблему с поличным';
	@override String get offerMsg => 'Включите подробные логи, повторите проблему ещё раз и отправьте отчёт. Так мы найдём причину гораздо быстрее.';
	@override String step1({required Object minutes}) => 'Подробные логи включатся на ${minutes} минут';
	@override String get step1Msg => 'Потом они выключатся сами';
	@override String get step2 => 'Подключитесь снова и повторите проблему';
	@override String get step2Msg => 'Сделайте в точности то же, что и в тот раз';
	@override String get step2Connected => 'Hiddify сам переподключится, чтобы начать запись. Теперь повторите то, что не работало.';
	@override String get step3 => 'Вернитесь сюда и отправьте отчёт';
	@override String get step3Msg => 'Снова откройте «Сообщить о проблеме» и опишите, что Вы увидели';
	@override String privacy({required Object minutes}) => 'IP, домены и ключи удаляются до того, как что-либо покинет Ваше устройство. Через ${minutes} минут логи вернутся в обычный режим.';
	@override String get start => 'Включить подробные логи';
	@override String get skip => 'Пропустить';
	@override String get gotIt => 'Понятно';
	@override String get connect => 'Подключить';
	@override String get onTitle => 'Подробные логи включены';
	@override String get onMsg => 'Повторите проблему. Вернитесь сюда, когда увидите её.';
	@override String bannerTitle({required Object time}) => 'Подробные логи · осталось ${time}';
	@override String get bannerMsg => 'Опишите, что произошло, и нажмите «Продолжить»';
	@override String get stop => 'Остановить';
	@override String get ended => 'Подробные логи выключены. Отправьте отчёт через «Сообщить о проблеме».';
}

// Path: errors.profiles.content
class Translations$errors$profiles$content$ru extends Translations$errors$profiles$content$en {
	Translations$errors$profiles$content$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$errors$profiles$content$empty$ru empty = Translations$errors$profiles$content$empty$ru._(_root);
	@override late final Translations$errors$profiles$content$html$ru html = Translations$errors$profiles$content$html$ru._(_root);
	@override late final Translations$errors$profiles$content$unreadable$ru unreadable = Translations$errors$profiles$content$unreadable$ru._(_root);
	@override List<String> get tips => [
		'Получите ссылку у VPN-провайдера заново и скопируйте её целиком',
		'Возможно, ссылка предназначена для другого приложения: попросите у VPN-провайдера ссылку для Hiddify',
	];
	@override String get received => 'Полученные данные';
	@override String get headers => 'Заголовки';
	@override String get body => 'Содержимое';
	@override String get noHeaders => 'Заголовков нет: содержимое вставлено или открыто из файла';
	@override String truncated({required Object shown, required Object total}) => 'Первые ${shown} из ${total} байт';
	@override String get copy => 'Скопировать полученные данные';
	@override String get reason => 'Причина';
}

// Path: errors.download.side
class Translations$errors$download$side$ru extends Translations$errors$download$side$en {
	Translations$errors$download$side$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get provider => 'Сервер VPN-провайдера';
	@override String get subscription => 'Ваша подписка';
	@override String get network => 'Ваше соединение';
	@override String get unknown => 'Причина неизвестна';
}

// Path: errors.download.path
class Translations$errors$download$path$ru extends Translations$errors$download$path$en {
	Translations$errors$download$path$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Где остановилось';
	@override String get device => 'Ваше устройство';
	@override String get internet => 'Интернет';
	@override String get provider => 'VPN-провайдер';
}

// Path: errors.download.serverError
class Translations$errors$download$serverError$ru extends Translations$errors$download$serverError$en {
	Translations$errors$download$serverError$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'У сервера VPN-провайдера проблема';
	@override String why({required Object code}) => 'Сервер Вашего VPN-провайдера ответил ошибкой (код ${code}). С Вашим устройством и приложением всё в порядке.';
	@override List<String> get tips => [
		'Повторите попытку через несколько минут',
		'Если это повторяется, обратитесь к своему VPN-провайдеру',
	];
}

// Path: errors.download.notFound
class Translations$errors$download$notFound$ru extends Translations$errors$download$notFound$en {
	Translations$errors$download$notFound$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Подписка не найдена';
	@override String get why => 'По этой ссылке нет подписки.';
	@override List<String> get tips => [
		'Проверьте, что Вы скопировали ссылку целиком',
		'Попросите у VPN-провайдера новую ссылку: возможно, подписку удалили',
	];
}

// Path: errors.download.denied
class Translations$errors$download$denied$ru extends Translations$errors$download$denied$en {
	Translations$errors$download$denied$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'VPN-провайдер отклонил эту ссылку';
	@override String get why => 'Сервер VPN-провайдера не принял эту подписку.';
	@override List<String> get tips => [
		'Возможно, подписка истекла, отключена или в ней закончился трафик',
		'Обратитесь к VPN-провайдеру, чтобы проверить или продлить её',
	];
}

// Path: errors.download.tooManyRequests
class Translations$errors$download$tooManyRequests$ru extends Translations$errors$download$tooManyRequests$en {
	Translations$errors$download$tooManyRequests$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Слишком много попыток';
	@override String get why => 'Сервер VPN-провайдера получает от Вас слишком много запросов.';
	@override List<String> get tips => [
		'Подождите несколько минут и повторите попытку',
	];
}

// Path: errors.download.badStatus
class Translations$errors$download$badStatus$ru extends Translations$errors$download$badStatus$en {
	Translations$errors$download$badStatus$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сервер ответил ошибкой';
	@override String why({required Object code}) => 'Сервер VPN-провайдера ответил неожиданной ошибкой (код ${code}).';
	@override List<String> get tips => [
		'Проверьте ссылку',
		'Обратитесь к своему VPN-провайдеру',
	];
}

// Path: errors.download.tooLarge
class Translations$errors$download$tooLarge$ru extends Translations$errors$download$tooLarge$en {
	Translations$errors$download$tooLarge$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Подписка слишком большая';
	@override String get why => 'Сервер прислал больше данных, чем приложение может прочитать.';
	@override List<String> get tips => [
		'Убедитесь, что это ссылка на подписку',
		'Свяжитесь с вашим VPN-провайдером',
	];
}

// Path: errors.download.noInternet
class Translations$errors$download$noInternet$ru extends Translations$errors$download$noInternet$en {
	Translations$errors$download$noInternet$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Нет подключения к интернету';
	@override String get why => 'Ваше устройство не подключено к интернету.';
	@override List<String> get tips => [
		'Проверьте Wi-Fi или мобильный интернет',
		'Убедитесь, что режим полёта выключен',
	];
}

// Path: errors.download.dns
class Translations$errors$download$dns$ru extends Translations$errors$download$dns$en {
	Translations$errors$download$dns$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Адрес сервера не найден';
	@override String get why => 'Не удалось найти имя сервера.';
	@override List<String> get tips => [
		'Проверьте ссылку на опечатки',
		'Ваша сеть может блокировать этот адрес: попробуйте другую сеть, например мобильный интернет вместо Wi-Fi',
		'Попросите у вашего VPN-провайдера другую ссылку',
	];
}

// Path: errors.download.certificate
class Translations$errors$download$certificate$ru extends Translations$errors$download$certificate$en {
	Translations$errors$download$certificate$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сертификат сервера не заслуживает доверия';
	@override String get why => 'Сертификат безопасности сервера недействителен, или что-то в вашей сети перехватывает соединение.';
	@override List<String> get tips => [
		'Проверьте, что на устройстве верные дата и время',
		'Попробуйте другую сеть',
		'Свяжитесь с вашим VPN-провайдером',
	];
}

// Path: errors.download.reset
class Translations$errors$download$reset$ru extends Translations$errors$download$reset$en {
	Translations$errors$download$reset$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Соединение разорвано: возможна блокировка';
	@override String get why => 'Соединение с сервером было разорвано при установке. Обычно это значит, что ваша сеть или интернет-провайдер блокирует этот сервер.';
	@override List<String> get tips => [
		'Ваша сеть может блокировать этот адрес: попробуйте другую сеть, например мобильный интернет вместо Wi-Fi',
		'Попросите у вашего VPN-провайдера другую ссылку',
	];
}

// Path: errors.download.tls
class Translations$errors$download$tls$ru extends Translations$errors$download$tls$en {
	Translations$errors$download$tls$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Не удалось установить защищённое соединение';
	@override String get why => 'Не удалось установить защищённое соединение с сервером. Возможно, ваша сеть его блокирует.';
	@override List<String> get tips => [
		'Попробуйте другую сеть',
		'Попросите у вашего VPN-провайдера другую ссылку',
	];
}

// Path: errors.download.refused
class Translations$errors$download$refused$ru extends Translations$errors$download$refused$en {
	Translations$errors$download$refused$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сервер отклонил соединение';
	@override String get why => 'Сервер не принимает соединения. Возможно, он не работает или ссылка неверна.';
	@override List<String> get tips => [
		'Повторите попытку позже',
		'Проверьте ссылку',
		'Свяжитесь с вашим VPN-провайдером',
	];
}

// Path: errors.download.timeout
class Translations$errors$download$timeout$ru extends Translations$errors$download$timeout$en {
	Translations$errors$download$timeout$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сервер не ответил';
	@override String get why => 'Сервер не ответил вовремя. Возможно, он не работает или ваша сеть его блокирует.';
	@override List<String> get tips => [
		'Повторите попытку',
		'Ваша сеть может блокировать этот адрес: попробуйте другую сеть, например мобильный интернет вместо Wi-Fi',
		'Свяжитесь с вашим VPN-провайдером',
	];
}

// Path: errors.download.unknown
class Translations$errors$download$unknown$ru extends Translations$errors$download$unknown$en {
	Translations$errors$download$unknown$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Не удалось загрузить подписку';
	@override String get why => 'Что-то пошло не так при загрузке подписки.';
	@override List<String> get tips => [
		'Проверьте подключение к интернету и ссылку, затем повторите попытку',
		'Если не получается, скопируйте подробности и отправьте их вашему VPN-провайдеру',
	];
}

// Path: common.msg.export.clipboard
class Translations$common$msg$export$clipboard$ru extends Translations$common$msg$export$clipboard$en {
	Translations$common$msg$export$clipboard$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get success => 'Скопировано в буфер обмена';
	@override String get failure => 'Не удалось скопировать в буфер обмена';
	@override String get contentTooLarge => 'Слишком большое содержимое, используйте файл экспорта';
}

// Path: common.msg.export.file
class Translations$common$msg$export$file$ru extends Translations$common$msg$export$file$en {
	Translations$common$msg$export$file$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get success => 'Файл JSON создан';
	@override String get failure => 'Не удалось создать файл';
}

// Path: pages.profiles.fromPhone.page
class Translations$pages$profiles$fromPhone$page$ru extends Translations$pages$profiles$fromPhone$page$en {
	Translations$pages$profiles$fromPhone$page$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Отправить в Hiddify на телевизоре';
	@override String get intro => 'Добавьте подписку на телевизор за четыре шага, не набирая её пультом.';
	@override late final Translations$pages$profiles$fromPhone$page$steps$ru steps = Translations$pages$profiles$fromPhone$page$steps$ru._(_root);
	@override String get label => 'Ссылка на подписку';
	@override String get hint => 'Вставьте ссылку на подписку или конфигурацию';
	@override String get send => 'Отправить на телевизор';
	@override String get sentTitle => 'Отправлено на телевизор';
	@override String get sent => 'Теперь нажмите «Импорт» на телевизоре, чтобы добавить её. Ниже можно отправить ещё одну ссылку.';
	@override String get empty => 'Сначала вставьте ссылку.';
	@override String get footer => 'Страница работает, только пока на телевизоре открыто «Добавить профиль», и только в Вашей локальной сети.';
}

// Path: pages.profiles.share.toTv
class Translations$pages$profiles$share$toTv$ru extends Translations$pages$profiles$share$toTv$en {
	Translations$pages$profiles$share$toTv$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get button => 'Отправить на телевизор';
	@override String get scanHint => 'На телевизоре откройте Hiddify и нажмите +, чтобы добавить профиль, затем отсканируйте показанный код. Оба устройства должны быть в одной сети Wi-Fi.';
	@override String get sent => 'Отправлено. Нажмите «Импорт» на телевизоре, чтобы добавить.';
	@override String get notTvCode => 'Это не код Hiddify для телевизора. На телевизоре нажмите +, чтобы добавить профиль и показать его.';
	@override String get expired => 'Телевизор больше не принимает ссылки по этому коду. Снова откройте экран добавления профиля на телевизоре и отсканируйте новый код.';
	@override String get busy => 'На телевизоре слишком много ссылок в ожидании. Импортируйте или удалите их на телевизоре и попробуйте снова.';
	@override String get unreachable => 'Не удалось связаться с телевизором. Убедитесь, что телефон и телевизор в одной сети Wi-Fi.';
}

// Path: pages.profiles.msg.save
class Translations$pages$profiles$msg$save$ru extends Translations$pages$profiles$msg$save$en {
	Translations$pages$profiles$msg$save$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get success => 'Профиль сохранен';
}

// Path: pages.profiles.msg.add
class Translations$pages$profiles$msg$add$ru extends Translations$pages$profiles$msg$add$en {
	Translations$pages$profiles$msg$add$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get failure => 'Не удалось добавить профиль';
}

// Path: pages.profiles.msg.update
class Translations$pages$profiles$msg$update$ru extends Translations$pages$profiles$msg$update$en {
	Translations$pages$profiles$msg$update$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get success => 'Профиль обновлен';
	@override String get failure => 'Не удалось обновить профиль';
	@override String failureNamed({required Object name}) => 'Не удалось обновить «${name}»';
	@override String bulkSuccess({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count,
		one: '${count} профиль обновлен',
		other: '${count} профиля обновлено',
		few: '${count} профиля обновлено',
		many: '${count} профилей обновлено',
	);
	@override String bulkPartial({required Object success, required Object failed, required Object names}) => '${success} обновлено\n${failed} с ошибкой: ${names}';
}

// Path: pages.profiles.msg.delete
class Translations$pages$profiles$msg$delete$ru extends Translations$pages$profiles$msg$delete$en {
	Translations$pages$profiles$msg$delete$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get success => 'Профиль удален';
	@override String bulkSuccess({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count,
		one: '${count} профиль удален',
		other: '${count} профиля удалено',
	);
	@override String bulkPartial({required Object deleted, required Object total}) => 'Удалено профилей: ${deleted} из ${total}';
}

// Path: pages.profiles.removeInactive.reason
class Translations$pages$profiles$removeInactive$reason$ru extends Translations$pages$profiles$removeInactive$reason$en {
	Translations$pages$profiles$removeInactive$reason$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get expired => 'Срок истёк';
	@override String expiredOn({required Object date}) => 'Срок истёк ${date}';
	@override String get noTraffic => 'Трафик закончился';
	@override String get updateFailing => 'Обновления постоянно завершаются ошибкой';
	@override String updateFailingSince({required Object date}) => 'Обновления завершаются ошибкой с ${date}';
}

// Path: pages.settings.options.import
class Translations$pages$settings$options$import$ru extends Translations$pages$settings$options$import$en {
	Translations$pages$settings$options$import$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get clipboard => 'Импортировать настройки из буфера обмена';
	@override String get file => 'Импортировать настройки из файла';
}

// Path: pages.settings.options.export
class Translations$pages$settings$options$export$ru extends Translations$pages$settings$options$export$en {
	Translations$pages$settings$options$export$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get anonymousToClipboard => 'Копировать анонимные настройки в буфер обмена';
	@override String get anonymousToFile => 'Экспортировать анонимные настройки в файл';
	@override String get allToClipboard => 'Копировать все настройки в буфер обмена';
	@override String get allToFile => 'Экспортировать все настройки в файл';
}

// Path: pages.settings.general.themeModes
class Translations$pages$settings$general$themeModes$ru extends Translations$pages$settings$general$themeModes$en {
	Translations$pages$settings$general$themeModes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get system => 'Системная';
	@override String get dark => 'Темная';
	@override String get light => 'Светлая';
	@override String get black => 'Черная';
}

// Path: pages.settings.routing.routeRule
class Translations$pages$settings$routing$routeRule$ru extends Translations$pages$settings$routing$routeRule$en {
	Translations$pages$settings$routing$routeRule$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get add => 'Добавить правило';
	@override String get delete => 'Удалить правило';
	@override String get duplicate => 'Дублировать правило';
	@override String get duplicated => 'Скопировано как новое правило: измените его по своему усмотрению';
	@override String get copyAll => 'Копировать все';
	@override late final Translations$pages$settings$routing$routeRule$options$ru options = Translations$pages$settings$routing$routeRule$options$ru._(_root);
	@override late final Translations$pages$settings$routing$routeRule$rule$ru rule = Translations$pages$settings$routing$routeRule$rule$ru._(_root);
	@override late final Translations$pages$settings$routing$routeRule$genericList$ru genericList = Translations$pages$settings$routing$routeRule$genericList$ru._(_root);
}

// Path: pages.settings.routing.builtinRules
class Translations$pages$settings$routing$builtinRules$ru extends Translations$pages$settings$routing$builtinRules$en {
	Translations$pages$settings$routing$builtinRules$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get tag => 'Встроенное';
	@override String get bypassLan => 'Обход LAN';
	@override late final Translations$pages$settings$routing$builtinRules$systemDirect$ru systemDirect = Translations$pages$settings$routing$builtinRules$systemDirect$ru._(_root);
	@override String get blockAds => 'Блокировка рекламы и вирусов';
	@override String bypassRegion({required Object region}) => 'Обход сайтов региона ${region}';
}

// Path: pages.settings.routing.appBasedRouting
class Translations$pages$settings$routing$appBasedRouting$ru extends Translations$pages$settings$routing$appBasedRouting$en {
	Translations$pages$settings$routing$appBasedRouting$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Маршрутизация по приложениям';
	@override String get hideSysApps => 'Скрыть системные приложения';
	@override late final Translations$pages$settings$routing$appBasedRouting$listTitle$ru listTitle = Translations$pages$settings$routing$appBasedRouting$listTitle$ru._(_root);
	@override String get chooseApps => 'Выбрать приложения';
	@override String apps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'приложение',
		other: 'приложения',
		few: 'приложения',
		many: 'приложения',
	);
	@override String moreApps({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '+${n} приложение',
		other: '+${n} приложения',
		few: '+${n} приложения',
		many: '+${n} приложений',
	);
	@override String get autoTag => 'Авто';
	@override String get outsideVpn => 'Вне VPN';
	@override String get ruleWontApply => 'Вне VPN · правило не сработает';
	@override String get notInstalled => 'Не установлено';
	@override late final Translations$pages$settings$routing$appBasedRouting$share$ru share = Translations$pages$settings$routing$appBasedRouting$share$ru._(_root);
	@override late final Translations$pages$settings$routing$appBasedRouting$options$ru options = Translations$pages$settings$routing$appBasedRouting$options$ru._(_root);
	@override late final Translations$pages$settings$routing$appBasedRouting$modes$ru modes = Translations$pages$settings$routing$appBasedRouting$modes$ru._(_root);
	@override late final Translations$pages$settings$routing$appBasedRouting$autoSelection$ru autoSelection = Translations$pages$settings$routing$appBasedRouting$autoSelection$ru._(_root);
}

// Path: pages.settings.routing.regions
class Translations$pages$settings$routing$regions$ru extends Translations$pages$settings$routing$regions$en {
	Translations$pages$settings$routing$regions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get ir => 'Иран (ir)';
	@override String get cn => 'Китай (cn)';
	@override String get ru => 'Россия (ru)';
	@override String get af => 'Афганистан (af)';
	@override String get id => 'Индонезия (id)';
	@override String get tr => 'Турция (tr)';
	@override String get br => 'Бразилия (br)';
	@override String get other => 'Другой';
}

// Path: pages.settings.routing.ipv6Modes
class Translations$pages$settings$routing$ipv6Modes$ru extends Translations$pages$settings$routing$ipv6Modes$en {
	Translations$pages$settings$routing$ipv6Modes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get ipv4Only => 'Выкл. (только IPv4)';
	@override String get preferIpv4 => 'Сначала IPv4';
	@override String get preferIpv6 => 'Сначала IPv6';
	@override String get ipv4OnlyDescription => 'Приложения используют только IPv4. IPv6 сразу отклоняется.';
	@override String get preferIpv4Description => 'Сначала IPv4. IPv6 только через прокси, для которого проверена его поддержка.';
	@override String get preferIpv6Description => 'Сначала IPv6, только через прокси, для которого проверена его поддержка.';
}

// Path: pages.settings.dns.domainStrategy
class Translations$pages$settings$dns$domainStrategy$ru extends Translations$pages$settings$dns$domainStrategy$en {
	Translations$pages$settings$dns$domainStrategy$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Авто';
	@override String get preferIpv6 => 'Предпочитать IPv6';
	@override String get preferIpv4 => 'Предпочитать IPv4';
	@override String get ipv4Only => 'Только IPv4';
	@override String get ipv6Only => 'Только IPv6';
}

// Path: pages.settings.inbound.serviceModes
class Translations$pages$settings$inbound$serviceModes$ru extends Translations$pages$settings$inbound$serviceModes$en {
	Translations$pages$settings$inbound$serviceModes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get proxy => 'Только прокси';
	@override String get systemProxy => 'Установить системный прокси';
	@override String get tun => 'VPN';
	@override String get router => 'Роутер (вся сеть)';
}

// Path: pages.settings.inbound.shortServiceModes
class Translations$pages$settings$inbound$shortServiceModes$ru extends Translations$pages$settings$inbound$shortServiceModes$en {
	Translations$pages$settings$inbound$shortServiceModes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get proxy => 'Прокси';
	@override String get systemProxy => 'Системный прокси';
	@override String get tun => 'VPN';
	@override String get router => 'Роутер';
}

// Path: pages.settings.inbound.tunImplementations
class Translations$pages$settings$inbound$tunImplementations$ru extends Translations$pages$settings$inbound$tunImplementations$en {
	Translations$pages$settings$inbound$tunImplementations$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get sing15 => 'Sing 15';
	@override String get mixed => 'Смешанная';
	@override String get system => 'Системная';
	@override String get gvisor => 'gVisor';
}

// Path: pages.settings.tlsTricks.mixedSniCase
class Translations$pages$settings$tlsTricks$mixedSniCase$ru extends Translations$pages$settings$tlsTricks$mixedSniCase$en {
	Translations$pages$settings$tlsTricks$mixedSniCase$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get enable => 'Включить смешанный регистр SNI';
}

// Path: pages.settings.tlsTricks.padding
class Translations$pages$settings$tlsTricks$padding$ru extends Translations$pages$settings$tlsTricks$padding$en {
	Translations$pages$settings$tlsTricks$padding$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get enable => 'Включить padding';
	@override String get size => 'Размер padding';
}

// Path: pages.settings.chain.quick
class Translations$pages$settings$chain$quick$ru extends Translations$pages$settings$chain$quick$en {
	Translations$pages$settings$chain$quick$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get off => 'Выключено';
	@override late final Translations$pages$settings$chain$quick$extraSecurity$ru extraSecurity = Translations$pages$settings$chain$quick$extraSecurity$ru._(_root);
	@override late final Translations$pages$settings$chain$quick$unblocker$ru unblocker = Translations$pages$settings$chain$quick$unblocker$ru._(_root);
}

// Path: pages.settings.chain.levels
class Translations$pages$settings$chain$levels$ru extends Translations$pages$settings$chain$levels$en {
	Translations$pages$settings$chain$levels$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$pages$settings$chain$levels$app$ru app = Translations$pages$settings$chain$levels$app$ru._(_root);
	@override late final Translations$pages$settings$chain$levels$extraSecurity$ru extraSecurity = Translations$pages$settings$chain$levels$extraSecurity$ru._(_root);
	@override late final Translations$pages$settings$chain$levels$mainProfile$ru mainProfile = Translations$pages$settings$chain$levels$mainProfile$ru._(_root);
	@override late final Translations$pages$settings$chain$levels$unblocker$ru unblocker = Translations$pages$settings$chain$levels$unblocker$ru._(_root);
	@override late final Translations$pages$settings$chain$levels$filtering$ru filtering = Translations$pages$settings$chain$levels$filtering$ru._(_root);
}

// Path: pages.settings.chain.warp
class Translations$pages$settings$chain$warp$ru extends Translations$pages$settings$chain$warp$en {
	Translations$pages$settings$chain$warp$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get missingConfig => 'Отсутствует конфигурация WARP';
	@override String get licenseKey => 'Лицензионный ключ';
	@override String get tunnel => 'Туннель';
	@override String get cleanIp => 'Чистый IP';
	@override String get port => 'Порт';
	@override late final Translations$pages$settings$chain$warp$noise$ru noise = Translations$pages$settings$chain$warp$noise$ru._(_root);
	@override String get endpoint => 'Точка подключения';
	@override late final Translations$pages$settings$chain$warp$endpointSources$ru endpointSources = Translations$pages$settings$chain$warp$endpointSources$ru._(_root);
	@override String get customServer => 'Адрес';
	@override String get mtu => 'MTU';
	@override String get customized => 'Настроено';
	@override late final Translations$pages$settings$chain$warp$scanner$ru scanner = Translations$pages$settings$chain$warp$scanner$ru._(_root);
	@override late final Translations$pages$settings$chain$warp$masque$ru masque = Translations$pages$settings$chain$warp$masque$ru._(_root);
	@override late final Translations$pages$settings$chain$warp$awg$ru awg = Translations$pages$settings$chain$warp$awg$ru._(_root);
}

// Path: pages.settings.chain.psiphon
class Translations$pages$settings$chain$psiphon$ru extends Translations$pages$settings$chain$psiphon$en {
	Translations$pages$settings$chain$psiphon$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get selectServerRegion => 'Выберите регион сервера';
	@override late final Translations$pages$settings$chain$psiphon$regions$ru regions = Translations$pages$settings$chain$psiphon$regions$ru._(_root);
}

// Path: pages.settings.chain.profile
class Translations$pages$settings$chain$profile$ru extends Translations$pages$settings$chain$profile$en {
	Translations$pages$settings$chain$profile$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get selectProfile => 'Выберите профиль';
	@override String get conduitPairingId => 'ID сопряжения Conduit';
}

// Path: dialogs.confirmation.settings.import
class Translations$dialogs$confirmation$settings$import$ru extends Translations$dialogs$confirmation$settings$import$en {
	Translations$dialogs$confirmation$settings$import$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get msg => 'Это перезапишет все параметры конфигурации импортированными значениями. Продолжить?';
}

// Path: dialogs.confirmation.profile.delete
class Translations$dialogs$confirmation$profile$delete$ru extends Translations$dialogs$confirmation$profile$delete$en {
	Translations$dialogs$confirmation$profile$delete$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Удалить профиль';
	@override String get msg => 'Удалить этот профиль? Это действие нельзя отменить.';
}

// Path: dialogs.confirmation.appList.import
class Translations$dialogs$confirmation$appList$import$ru extends Translations$dialogs$confirmation$appList$import$en {
	Translations$dialogs$confirmation$appList$import$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get msg => 'Это заменит Ваши приложения «В обход» и «Только прокси». Продолжить?';
}

// Path: dialogs.confirmation.routeRule.delete
class Translations$dialogs$confirmation$routeRule$delete$ru extends Translations$dialogs$confirmation$routeRule$delete$en {
	Translations$dialogs$confirmation$routeRule$delete$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Удалить правило';
	@override String msg({required Object rulename}) => 'Удалить правило «${rulename}»? Это действие нельзя отменить.';
}

// Path: dialogs.adminBgService.vpnNeedsAdmin.helpVpn
class Translations$dialogs$adminBgService$vpnNeedsAdmin$helpVpn$ru extends Translations$dialogs$adminBgService$vpnNeedsAdmin$helpVpn$en {
	Translations$dialogs$adminBgService$vpnNeedsAdmin$helpVpn$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get what => 'Hiddify добавляет на компьютер виртуальную сеть, и интернет-трафик каждого приложения идёт через неё сам: браузеры, Telegram, игры, обновления и всё остальное. Ничего не нужно настраивать в каждом приложении.';
	@override List<String> get pros => [
		'Все приложения идут через Hiddify без настроек в каждом из них.',
		'Работают и приложения, которые игнорируют настройки прокси, например Telegram и игры.',
		'Запросы имён (DNS) тоже идут через Hiddify, поэтому открываются и сайты, заблокированные таким способом.',
	];
	@override List<String> get cons => [
		'В первый раз компьютер запросит права администратора, чтобы установить фоновую службу Hiddify. После этого подключение идёт без запросов.',
		'Отключите другие VPN-приложения, пока пользуетесь этим: два сразу мешают друг другу.',
	];
}

// Path: dialogs.adminBgService.vpnNeedsAdmin.helpSystemProxy
class Translations$dialogs$adminBgService$vpnNeedsAdmin$helpSystemProxy$ru extends Translations$dialogs$adminBgService$vpnNeedsAdmin$helpSystemProxy$en {
	Translations$dialogs$adminBgService$vpnNeedsAdmin$helpSystemProxy$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get what => 'Hiddify меняет настройку прокси на Вашем компьютере. Приложения, которые её учитывают, например веб-браузеры, отправляют трафик через Hiddify; остальные подключаются напрямую, как будто Hiddify выключен.';
	@override List<String> get pros => [
		'Права администратора не нужны.',
		'Быстро включается и выключается, а при отключении Hiddify возвращает настройку на место.',
		'Работает рядом с другими сетевыми инструментами на Вашем компьютере.',
	];
	@override List<String> get cons => [
		'Приложения, которые игнорируют системный прокси, например Telegram, многие игры и некоторые средства обновления, не защищены.',
		'Если они перестанут работать, выберите режим VPN.',
	];
}

// Path: errors.profiles.content.empty
class Translations$errors$profiles$content$empty$ru extends Translations$errors$profiles$content$empty$en {
	Translations$errors$profiles$content$empty$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Подписка пуста';
	@override String get why => 'Сервер VPN-провайдера ничего не прислал по этой ссылке.';
}

// Path: errors.profiles.content.html
class Translations$errors$profiles$content$html$ru extends Translations$errors$profiles$content$html$en {
	Translations$errors$profiles$content$html$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ссылка открыла веб-страницу';
	@override String get why => 'Сервер VPN-провайдера прислал веб-страницу, а не подписку. Возможно, ссылка неверна или страница просит войти в аккаунт.';
}

// Path: errors.profiles.content.unreadable
class Translations$errors$profiles$content$unreadable$ru extends Translations$errors$profiles$content$unreadable$en {
	Translations$errors$profiles$content$unreadable$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'В подписке не найдено серверов';
	@override String get why => 'Hiddify не удалось прочитать ни одного сервера в полученных данных.';
}

// Path: pages.profiles.fromPhone.page.steps
class Translations$pages$profiles$fromPhone$page$steps$ru extends Translations$pages$profiles$fromPhone$page$steps$en {
	Translations$pages$profiles$fromPhone$page$steps$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$pages$profiles$fromPhone$page$steps$network$ru network = Translations$pages$profiles$fromPhone$page$steps$network$ru._(_root);
	@override late final Translations$pages$profiles$fromPhone$page$steps$copy$ru copy = Translations$pages$profiles$fromPhone$page$steps$copy$ru._(_root);
	@override late final Translations$pages$profiles$fromPhone$page$steps$paste$ru paste = Translations$pages$profiles$fromPhone$page$steps$paste$ru._(_root);
	@override late final Translations$pages$profiles$fromPhone$page$steps$confirm$ru confirm = Translations$pages$profiles$fromPhone$page$steps$confirm$ru._(_root);
}

// Path: pages.settings.routing.routeRule.options
class Translations$pages$settings$routing$routeRule$options$ru extends Translations$pages$settings$routing$routeRule$options$en {
	Translations$pages$settings$routing$routeRule$options$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$pages$settings$routing$routeRule$options$import$ru import = Translations$pages$settings$routing$routeRule$options$import$ru._(_root);
	@override late final Translations$pages$settings$routing$routeRule$options$export$ru export = Translations$pages$settings$routing$routeRule$options$export$ru._(_root);
	@override String get reset => 'Восстановить правила по умолчанию';
}

// Path: pages.settings.routing.routeRule.rule
class Translations$pages$settings$routing$routeRule$rule$ru extends Translations$pages$settings$routing$routeRule$rule$en {
	Translations$pages$settings$routing$routeRule$rule$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Правило';
	@override String get onlyTunMode => 'Доступно только в режиме TUN';
	@override String get notAvailableInThisPlatform => 'Недоступно на этой платформе';
	@override String get canNotBeEmpty => 'Не может быть пустым';
	@override String get validUrlEx => 'https://example.com';
	@override String get validUrl => 'Валидный «URL», например\n${_root.pages.settings.routing.routeRule.rule.validUrlEx}';
	@override String get validProcessNameEx => 'Chrome.exe или google chrome или chrome';
	@override String get validProcessName => 'Валидное «Имя процесса», например\n${_root.pages.settings.routing.routeRule.rule.validProcessNameEx}';
	@override String get validProcessPathEx => 'C:\Pro...\chrome.exe\n/App.../Google Chrome\n/usr/lib.../chrome';
	@override String get validProcessPath => 'Валидный «Путь к процессу», например\n${_root.pages.settings.routing.routeRule.rule.validProcessPathEx}';
	@override String get validPortRangeEx => '80 или 1:65000';
	@override String get validPortRange => 'Валидный «Порт» или «Диапазон портов», например\n${_root.pages.settings.routing.routeRule.rule.validPortRangeEx}';
	@override String get validIpCidrEx => '8.8.8.8, 10.0.0.0/24 или fd00::/8';
	@override String get validIpCidr => 'Валидный IP CIDR, например\n${_root.pages.settings.routing.routeRule.rule.validIpCidrEx}';
	@override String get validDomainEx => 'Google.com или dl.google.com';
	@override String get validDomain => 'Валидный «Домен», например\n${_root.pages.settings.routing.routeRule.rule.validDomainEx}';
	@override String get validDomainSuffixEx => '.com или .ru';
	@override String get validDomainSuffix => 'Валидный «Суффикс домена», например\n${_root.pages.settings.routing.routeRule.rule.validDomainSuffixEx}';
	@override String get builtinReadOnly => 'Встроенное правило нельзя изменить. Дублируйте его и измените копию.';
	@override Map<String, String> get tileTitle => {
		'name': 'Имя',
		'outbound': 'Исходящий при совпадении',
		'rule_set': 'URL набора правил',
		'package_name': 'Имена пакетов',
		'process_name': 'Имена процессов',
		'process_path': 'Пути к процессам',
		'network': 'Сети',
		'port_range': 'Порты назначения',
		'source_port_range': 'Исходные порты',
		'protocol': 'Протокол',
		'ip_cidr': 'IP CIDR назначения',
		'source_ip_cidr': 'Исходный IP CIDR',
		'domain': 'Домен',
		'domain_suffixe': 'Суффикс домена',
		'domain_keyword': 'Ключевое слово домена',
		'domain_regex': 'Регулярное выражение домена',
	};
	@override Map<String, String> get outbound => {
		'proxy': 'Прокси',
		'direct': 'Напрямую',
		'direct_with_fragment': 'Напрямую с фрагментом',
		'block': 'Блокировать',
	};
	@override Map<String, String> get network => {
		'all': 'Все',
		'tcp': 'TCP',
		'udp': 'UDP',
	};
	@override Map<String, String> get protocol => {
		'': 'Все',
		'tls': 'TLS',
		'http': 'HTTP',
		'quic': 'QUIC',
		'stun': 'STUN',
		'dns': 'DNS',
		'bittorrent': 'BitTorrent',
	};
}

// Path: pages.settings.routing.routeRule.genericList
class Translations$pages$settings$routing$routeRule$genericList$ru extends Translations$pages$settings$routing$routeRule$genericList$en {
	Translations$pages$settings$routing$routeRule$genericList$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get addNew => 'Добавить новое значение';
	@override String get update => 'Обновить значение';
	@override String get clearList => 'Очистить список';
	@override String get clearListMsg => 'Все элементы будут удалены';
}

// Path: pages.settings.routing.builtinRules.systemDirect
class Translations$pages$settings$routing$builtinRules$systemDirect$ru extends Translations$pages$settings$routing$builtinRules$systemDirect$en {
	Translations$pages$settings$routing$builtinRules$systemDirect$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get apple => 'Службы Apple';
	@override String get microsoft => 'Службы Microsoft';
	@override String get android => 'Службы Android';
	@override String get linux => 'Обновления Linux';
}

// Path: pages.settings.routing.appBasedRouting.listTitle
class Translations$pages$settings$routing$appBasedRouting$listTitle$ru extends Translations$pages$settings$routing$appBasedRouting$listTitle$en {
	Translations$pages$settings$routing$appBasedRouting$listTitle$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get bypass => 'Приложения в обход';
	@override String get proxy => 'Приложения через прокси';
}

// Path: pages.settings.routing.appBasedRouting.share
class Translations$pages$settings$routing$appBasedRouting$share$ru extends Translations$pages$settings$routing$appBasedRouting$share$en {
	Translations$pages$settings$routing$appBasedRouting$share$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get invite => 'Помогите улучшить автовыбор';
	@override String removed({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'Удалено: ${n}',
		other: 'Удалено: ${n}',
		few: 'Удалено: ${n}',
		many: 'Удалено: ${n}',
	);
	@override String added({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'Добавлено: ${n}',
		other: 'Добавлено: ${n}',
		few: 'Добавлено: ${n}',
		many: 'Добавлено: ${n}',
	);
	@override String get title => 'Поделитесь изменениями';
	@override String get action => 'Продолжить на GitHub';
}

// Path: pages.settings.routing.appBasedRouting.options
class Translations$pages$settings$routing$appBasedRouting$options$ru extends Translations$pages$settings$routing$appBasedRouting$options$en {
	Translations$pages$settings$routing$appBasedRouting$options$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final Translations$pages$settings$routing$appBasedRouting$options$import$ru import = Translations$pages$settings$routing$appBasedRouting$options$import$ru._(_root);
	@override late final Translations$pages$settings$routing$appBasedRouting$options$export$ru export = Translations$pages$settings$routing$appBasedRouting$options$export$ru._(_root);
	@override String get clearAllSelections => 'Очистить весь выбор';
}

// Path: pages.settings.routing.appBasedRouting.modes
class Translations$pages$settings$routing$appBasedRouting$modes$ru extends Translations$pages$settings$routing$appBasedRouting$modes$en {
	Translations$pages$settings$routing$appBasedRouting$modes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get proxy => 'Только прокси';
	@override String get bypass => 'В обход';
}

// Path: pages.settings.routing.appBasedRouting.autoSelection
class Translations$pages$settings$routing$appBasedRouting$autoSelection$ru extends Translations$pages$settings$routing$appBasedRouting$autoSelection$en {
	Translations$pages$settings$routing$appBasedRouting$autoSelection$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String title({required Object region}) => 'Автовыбор по региону ${region}';
	@override String get performNow => 'Обновить сейчас';
	@override String updated({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		zero: 'Обновлено сегодня',
		one: 'Обновлено ${n} день назад',
		other: 'Обновлено ${n} дня назад',
		few: 'Обновлено ${n} дня назад',
		many: 'Обновлено ${n} дней назад',
	);
	@override String get noList => 'Нет списка для этого региона';
	@override String get loadFailed => 'Не удалось загрузить список';
	@override String restore({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'Вернуть ${n} приложение из автовыбора',
		other: 'Вернуть ${n} приложения из автовыбора',
		few: 'Вернуть ${n} приложения из автовыбора',
		many: 'Вернуть ${n} приложений из автовыбора',
	);
	@override String restored({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} приложение из автовыбора возвращено',
		other: '${n} приложения из автовыбора возвращены',
		few: '${n} приложения из автовыбора возвращены',
		many: '${n} приложений из автовыбора возвращено',
	);
}

// Path: pages.settings.chain.quick.extraSecurity
class Translations$pages$settings$chain$quick$extraSecurity$ru extends Translations$pages$settings$chain$quick$extraSecurity$en {
	Translations$pages$settings$chain$quick$extraSecurity$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Дополнительная безопасность';
	@override String get subtitle => 'Когда Вы не доверяете прокси';
	@override String ipBy({required Object mode}) => 'Ваш IP определяет ${mode}';
	@override String get notTracked => 'Ваш VPN-провайдер не видит Ваш трафик';
	@override String get forPublic => 'Подходит для публичных и анонимных прокси';
	@override String get slower => 'Может снизить скорость';
}

// Path: pages.settings.chain.quick.unblocker
class Translations$pages$settings$chain$quick$unblocker$ru extends Translations$pages$settings$chain$quick$unblocker$en {
	Translations$pages$settings$chain$quick$unblocker$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Обход блокировок прокси';
	@override String get subtitle => 'Помогает прокси пройти фильтрацию';
	@override String get mayConnect => 'Заблокированный прокси может подключиться';
	@override String get personalOnly => 'Полезно только для личного прокси';
	@override String get notForPublic => 'Не подходит для публичных прокси';
	@override String get slower => 'Прокси становится немного медленнее';
}

// Path: pages.settings.chain.levels.app
class Translations$pages$settings$chain$levels$app$ru extends Translations$pages$settings$chain$levels$app$en {
	Translations$pages$settings$chain$levels$app$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Приложение';
	@override String get msg => 'Точка входа: трафик Вашего приложения попадает в цепочку в этом месте и проходит через следующие слои для подготовки к финальному обходу';
}

// Path: pages.settings.chain.levels.extraSecurity
class Translations$pages$settings$chain$levels$extraSecurity$ru extends Translations$pages$settings$chain$levels$extraSecurity$en {
	Translations$pages$settings$chain$levels$extraSecurity$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Дополнительная безопасность';
	@override String get msg => 'Добавляет дополнительный уровень защиты для обеспечения конфиденциальности Ваших данных, даже если Ваш основной профиль не заслуживает доверия';
}

// Path: pages.settings.chain.levels.mainProfile
class Translations$pages$settings$chain$levels$mainProfile$ru extends Translations$pages$settings$chain$levels$mainProfile$en {
	Translations$pages$settings$chain$levels$mainProfile$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Основной профиль';
}

// Path: pages.settings.chain.levels.unblocker
class Translations$pages$settings$chain$levels$unblocker$ru extends Translations$pages$settings$chain$levels$unblocker$en {
	Translations$pages$settings$chain$levels$unblocker$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Обход блокировок';
	@override String get msg => 'Помогает обходить сетевые ограничения. Если помощник подключается, Ваш основной профиль может продолжать работать, даже если он заблокирован в данный момент.';
}

// Path: pages.settings.chain.levels.filtering
class Translations$pages$settings$chain$levels$filtering$ru extends Translations$pages$settings$chain$levels$filtering$en {
	Translations$pages$settings$chain$levels$filtering$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Фильтрация';
	@override String get msg => 'Финальный выход: Ваш трафик проходит через активные слои, то есть «Дополнительная безопасность», «Основной профиль» или «Обход блокировок». После применения их эффектов он направляется в обход фильтрации локальной сети.';
}

// Path: pages.settings.chain.warp.noise
class Translations$pages$settings$chain$warp$noise$ru extends Translations$pages$settings$chain$warp$noise$en {
	Translations$pages$settings$chain$warp$noise$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get count => 'Количество шума';
	@override String get mode => 'Режим шума';
	@override String get size => 'Размер шума';
	@override String get delay => 'Задержка шума';
	@override late final Translations$pages$settings$chain$warp$noise$modes$ru modes = Translations$pages$settings$chain$warp$noise$modes$ru._(_root);
	@override String get title => 'Шум WireGuard';
}

// Path: pages.settings.chain.warp.endpointSources
class Translations$pages$settings$chain$warp$endpointSources$ru extends Translations$pages$settings$chain$warp$endpointSources$en {
	Translations$pages$settings$chain$warp$endpointSources$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Назначенная Cloudflare';
	@override String get scan => 'Сканирование';
	@override String get custom => 'Вручную';
}

// Path: pages.settings.chain.warp.scanner
class Translations$pages$settings$chain$warp$scanner$ru extends Translations$pages$settings$chain$warp$scanner$en {
	Translations$pages$settings$chain$warp$scanner$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сканер';
	@override String get searchNoise => 'Шум поиска';
	@override String get maxRtt => 'Макс. RTT (мс)';
	@override String get timeout => 'Тайм-аут проверки (мс)';
	@override String get count => 'Адресов для проверки';
	@override String get concurrency => 'Параллельных проверок';
	@override String get ports => 'Порты';
	@override String get cidrs => 'Диапазоны';
}

// Path: pages.settings.chain.warp.masque
class Translations$pages$settings$chain$warp$masque$ru extends Translations$pages$settings$chain$warp$masque$en {
	Translations$pages$settings$chain$warp$masque$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'MASQUE';
	@override String get vhttp => 'Версия HTTP';
	@override String get serverName => 'Имя сервера';
	@override String get useIpv6 => 'Предпочитать IPv6';
	@override String get udpTimeout => 'Тайм-аут UDP (с)';
	@override String get keepalive => 'Keepalive UDP (с)';
	@override String get packetSize => 'Начальный размер пакета';
	@override String get reconnectDelay => 'Задержка переподключения (с)';
	@override String get tlsInsecure => 'Пропустить проверку TLS';
	@override String get fragment => 'Фрагментировать TLS';
	@override String get fragmentDelay => 'Резервная задержка фрагментации (мс)';
	@override String get recordFragment => 'Фрагментировать записи TLS';
	@override String get ech => 'Encrypted Client Hello';
	@override String get echConfig => 'Конфигурация ECH';
	@override String get echQueryServerName => 'Имя запроса ECH';
}

// Path: pages.settings.chain.warp.awg
class Translations$pages$settings$chain$warp$awg$ru extends Translations$pages$settings$chain$warp$awg$en {
	Translations$pages$settings$chain$warp$awg$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'AmneziaWG';
	@override String get jc => 'Мусорные пакеты';
	@override String get jmin => 'Мин. размер мусора';
	@override String get jmax => 'Макс. размер мусора';
}

// Path: pages.settings.chain.psiphon.regions
class Translations$pages$settings$chain$psiphon$regions$ru extends Translations$pages$settings$chain$psiphon$regions$en {
	Translations$pages$settings$chain$psiphon$regions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get auto => _root.common.auto;
	@override String get at => 'Австрия (at)';
	@override String get au => 'Австралия (au)';
	@override String get be => 'Бельгия (be)';
	@override String get bg => 'Болгария (bg)';
	@override String get ca => 'Канада (ca)';
	@override String get ch => 'Швейцария (ch)';
	@override String get cz => 'Чехия (cz)';
	@override String get de => 'Германия (de)';
	@override String get dk => 'Дания (dk)';
	@override String get ee => 'Эстония (ee)';
	@override String get es => 'Испания (es)';
	@override String get fi => 'Финляндия (fi)';
	@override String get fr => 'Франция (fr)';
	@override String get gb => 'Великобритания (gb)';
	@override String get hr => 'Хорватия (hr)';
	@override String get hu => 'Венгрия (hu)';
	@override String get ie => 'Ирландия (ie)';
	@override String get kIn => 'Индия (in)';
	@override String get it => 'Италия (it)';
	@override String get jp => 'Япония (jp)';
	@override String get lv => 'Латвия (lv)';
	@override String get nl => 'Нидерланды (nl)';
	@override String get no => 'Норвегия (no)';
	@override String get pl => 'Польша (pl)';
	@override String get pt => 'Португалия (pt)';
	@override String get ro => 'Румыния (ro)';
	@override String get rs => 'Сербия (rs)';
	@override String get se => 'Швеция (se)';
	@override String get sg => 'Сингапур (sg)';
	@override String get sk => 'Словакия (sk)';
	@override String get us => 'США (us)';
}

// Path: pages.profiles.fromPhone.page.steps.network
class Translations$pages$profiles$fromPhone$page$steps$network$ru extends Translations$pages$profiles$fromPhone$page$steps$network$en {
	Translations$pages$profiles$fromPhone$page$steps$network$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Подключитесь к той же Wi-Fi';
	@override String get body => 'Телефон и телевизор должны быть в одной сети Wi-Fi, иначе страница не достучится до телевизора.';
}

// Path: pages.profiles.fromPhone.page.steps.copy
class Translations$pages$profiles$fromPhone$page$steps$copy$ru extends Translations$pages$profiles$fromPhone$page$steps$copy$en {
	Translations$pages$profiles$fromPhone$page$steps$copy$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Скопируйте ссылку';
	@override String get body => 'Скопируйте ссылку на подписку у провайдера или любую ссылку на прокси или конфигурацию.';
}

// Path: pages.profiles.fromPhone.page.steps.paste
class Translations$pages$profiles$fromPhone$page$steps$paste$ru extends Translations$pages$profiles$fromPhone$page$steps$paste$en {
	Translations$pages$profiles$fromPhone$page$steps$paste$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Вставьте её сюда';
	@override String get body => 'Нажмите на поле ниже, вставьте ссылку и нажмите «Отправить на телевизор».';
}

// Path: pages.profiles.fromPhone.page.steps.confirm
class Translations$pages$profiles$fromPhone$page$steps$confirm$ru extends Translations$pages$profiles$fromPhone$page$steps$confirm$en {
	Translations$pages$profiles$fromPhone$page$steps$confirm$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Подтвердите на телевизоре';
	@override String get body => 'Ссылка появится на телевизоре. Нажмите «Импорт» пультом. Пока Вы этого не сделаете, ничего не добавится.';
}

// Path: pages.settings.routing.routeRule.options.import
class Translations$pages$settings$routing$routeRule$options$import$ru extends Translations$pages$settings$routing$routeRule$options$import$en {
	Translations$pages$settings$routing$routeRule$options$import$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get clipboard => 'Импортировать правила из буфера обмена';
	@override String get file => 'Импортировать правила из файла';
}

// Path: pages.settings.routing.routeRule.options.export
class Translations$pages$settings$routing$routeRule$options$export$ru extends Translations$pages$settings$routing$routeRule$options$export$en {
	Translations$pages$settings$routing$routeRule$options$export$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get clipboard => 'Копировать правила в буфер обмена';
	@override String get file => 'Сохранить правила в файл';
}

// Path: pages.settings.routing.appBasedRouting.options.import
class Translations$pages$settings$routing$appBasedRouting$options$import$ru extends Translations$pages$settings$routing$appBasedRouting$options$import$en {
	Translations$pages$settings$routing$appBasedRouting$options$import$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get clipboard => 'Импортировать выбор из буфера обмена';
	@override String get file => 'Импортировать выбор из файла';
	@override String get msg => 'Импорт заменяет Ваш текущий выбор. Продолжить?';
}

// Path: pages.settings.routing.appBasedRouting.options.export
class Translations$pages$settings$routing$appBasedRouting$options$export$ru extends Translations$pages$settings$routing$appBasedRouting$options$export$en {
	Translations$pages$settings$routing$appBasedRouting$options$export$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get clipboard => 'Копировать выбор в буфер обмена';
	@override String get file => 'Экспортировать выбор в файл';
}

// Path: pages.settings.chain.warp.noise.modes
class Translations$pages$settings$chain$warp$noise$modes$ru extends Translations$pages$settings$chain$warp$noise$modes$en {
	Translations$pages$settings$chain$warp$noise$modes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get standard => 'Стандартный';
	@override String get random => 'Случайный';
	@override String get quic => 'QUIC (HTTPS)';
	@override String get quicMimic => 'Рукопожатие QUIC';
	@override String get dns => 'DNS (google.com)';
	@override String get dnsCloudflare => 'DNS (cloudflare.com)';
	@override String get sip => 'SIP (VoIP-звонок)';
	@override String get stun => 'STUN (видеозвонок)';
}

/// The flat map containing all translations for locale <ru>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRu {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.appTitle' => 'Hiddify',
			'common.start' => 'Начать',
			'common.version' => 'Версия',
			'common.ok' => 'OK',
			'common.cancel' => 'Отмена',
			'common.kContinue' => 'Продолжить',
			'common.undo' => 'Отменить',
			'common.showMore' => 'Показать больше',
			'common.showLess' => 'Показать меньше',
			'common.filter' => 'Фильтр',
			'common.all' => 'Все',
			'common.pause' => 'Пауза',
			'common.resume' => 'Возобновить',
			'common.clear' => 'Очистить',
			'common.close' => 'Закрыть',
			'common.auto' => 'Авто',
			'common.manually' => 'Вручную',
			'common.name' => 'Имя',
			'common.url' => 'URL',
			'common.add' => 'Добавить',
			'common.clipboard' => 'Буфер обмена',
			'common.addToClipboard' => 'Копировать в буфер обмена',
			'common.qrCode' => 'QR-код',
			'common.free' => 'Бесплатно',
			'common.warp' => 'WARP',
			'common.fragment' => 'Фрагмент',
			'common.help' => 'Справка',
			'common.save' => 'Сохранить',
			'common.update' => 'Обновить',
			'common.pin' => 'Закрепить',
			'common.unpin' => 'Открепить',
			'common.share' => 'Поделиться',
			'common.edit' => 'Изменить',
			'common.delete' => 'Удалить',
			'common.discard' => 'Отменить',
			'common.import' => 'Импорт',
			'common.export' => 'Экспорт',
			'common.later' => 'Позже',
			'common.ignore' => 'Игнорировать',
			'common.quit' => 'Выход',
			'common.notSet' => 'Не задано',
			'common.hide' => 'Скрыть',
			'common.exit' => 'Выйти',
			'common.reset' => 'Сброс',
			'common.done' => 'Готово',
			'common.decline' => 'Отклонить',
			'common.agree' => 'Согласен',
			'common.empty' => 'Пусто',
			'common.unknown' => 'Неизвестно',
			'common.hidden' => 'Скрытый',
			'common.timeout' => 'Тайм-аут',
			'common.sort' => 'Сортировать',
			'common.dashboard' => 'Панель управления',
			'common.disable' => 'Отключить',
			'common.psiphon' => 'Psiphon',
			'common.profile' => 'Профиль',
			'common.configuration' => 'Конфигурация',
			'common.file' => 'Файл',
			'common.interval.day' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, zero: '', one: '${n} день', other: '${n} дня', few: '${n} дня', many: '${n} дней', ), 
			'common.interval.hour' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, zero: '', one: '${n} час', other: '${n} часа', few: '${n} часа', many: '${n} часов', ), 
			'common.msg.permission.denied' => 'Доступ запрещен',
			'common.msg.export.clipboard.success' => 'Скопировано в буфер обмена',
			'common.msg.export.clipboard.failure' => 'Не удалось скопировать в буфер обмена',
			'common.msg.export.clipboard.contentTooLarge' => 'Слишком большое содержимое, используйте файл экспорта',
			'common.msg.export.file.success' => 'Файл JSON создан',
			'common.msg.export.file.failure' => 'Не удалось создать файл',
			'common.msg.import.confirm' => 'Подтвердить импорт',
			'common.msg.import.success' => 'Импортировано',
			'common.msg.import.failure' => 'Не удалось импортировать',
			'common.msg.autoSave.success' => 'Изменения автоматически сохранены',
			'intro.banner' => 'Всё, что Вам нужно для неограниченного доступа в интернет',
			'intro.termsAndPolicyCaution' => ({required InlineSpanBuilder tap}) => TextSpan(children: [ const TextSpan(text: 'Продолжая, Вы соглашаетесь с '), tap(_root.pages.about.termsAndConditions), ]), 
			'intro.info' => ({required InlineSpanBuilder tap_source, required InlineSpanBuilder tap_license}) => TextSpan(children: [ const TextSpan(text: 'Сделано с ❤️ Hiddify. '), tap_source('Открытый исходный код'), const TextSpan(text: ' и '), tap_license('Лицензия'), ]), 
			'pages.home.title' => 'Главная',
			'pages.home.quickSettings' => 'Быстрые настройки',
			'pages.proxies.title' => 'Прокси',
			'pages.proxies.sort' => 'Сортировать прокси',
			'pages.proxies.testDelay' => 'Проверить задержку',
			'pages.proxies.empty' => 'Нет доступных прокси',
			'pages.proxies.connectToSeeProxies' => 'Подключитесь, чтобы увидеть прокси',
			'pages.proxies.loadFailed' => 'Не удалось загрузить прокси. Нажмите, чтобы повторить.',
			'pages.proxies.activeProxy' => 'Активный прокси',
			'pages.proxies.unknownIp' => 'Неизвестный IP',
			'pages.proxies.checkingIp' => 'Проверка IP…',
			'pages.proxies.switchFailed' => 'Не удалось переключиться на этот прокси. Попробуйте ещё раз.',
			'pages.proxies.notResponding' => 'Не отвечает',
			'pages.proxies.noneResponding' => 'Ни один прокси не отвечает',
			'pages.proxies.sortOptions.unsorted' => 'По умолчанию',
			'pages.proxies.sortOptions.name' => 'По алфавиту',
			'pages.proxies.sortOptions.delay' => 'По задержке',
			'pages.proxies.sortOptions.usage' => 'По использованию',
			'pages.proxies.sortOptions.upload' => 'По скорости отдачи',
			'pages.proxies.sortOptions.download' => 'По скорости загрузки',
			'pages.proxies.ipInfo.address' => 'IP-адрес',
			'pages.proxies.ipInfo.country' => 'Страна',
			'pages.proxies.ipInfo.organization' => 'Организация',
			'pages.proxies.delay.result' => ({required Object delay}) => 'Задержка: ${delay} мс',
			'pages.proxies.delay.timeout' => 'Тайм-аут теста задержки',
			'pages.proxies.delay.unavailable' => 'Недоступен',
			'pages.proxies.delay.testing' => 'Задержка: тестирование…',
			'pages.proxies.status.connecting' => 'Подключение',
			'pages.proxies.status.registering' => 'Регистрация',
			'pages.proxies.status.failed' => 'Ошибка',
			'pages.proxies.status.ready' => 'Готов',
			'pages.proxies.status.searching' => 'Поиск',
			'pages.proxies.status.reconnecting' => 'Переподключение',
			'pages.proxies.status.resting' => 'Спит',
			'pages.proxies.signalStyle' => 'Стиль сигнала',
			'pages.proxies.keepTop.picking' => ({required Object keep, required Object count}) => 'Поиск ${keep} самых быстрых из ${count}…',
			'pages.proxies.keepTop.pickingBody' => 'Все прокси проверяются один раз, затем активными остаются только самые быстрые.',
			'pages.proxies.keepTop.thenFastest' => ({required Object keep, required Object where}) => 'После теста продолжат работать только ${keep} самых быстрых${where}.',
			'pages.proxies.keepTop.thenWorking' => ({required Object where}) => 'После теста продолжат работать только рабочие прокси${where}.',
			'pages.proxies.keepTop.thenAll' => ({required Object where}) => 'После теста продолжат работать только прокси${where}.',
			'pages.proxies.keepTop.inRegions' => ({required Object flags}) => ' в ${flags}',
			'pages.proxies.keepTop.pickingAnswering' => ({required Object count}) => 'Проверка всех прокси: ${count}…',
			'pages.proxies.keepTop.keptAnswering' => ({required Object n, required Object where}) => 'Работают ${n} рабочих прокси${where}',
			'pages.proxies.keepTop.kept' => ({required Object n}) => 'Работают ${n} самых быстрых',
			'pages.proxies.keepTop.keptFastest' => ({required Object n, required Object where}) => 'Работают ${n} самых быстрых${where}',
			'pages.proxies.keepTop.keptBody' => ({required Object paused}) => 'Остальные ${paused} прокси спят, чтобы беречь батарею и трафик.',
			'pages.proxies.keepTop.showAll' => ({required Object count}) => 'Показать все ${count}',
			'pages.proxies.keepTop.big' => ({required Object count}) => 'Работают ${count} прокси',
			'pages.proxies.keepTop.bigBody' => ({required Object keep}) => 'Оставьте только ${keep} самых быстрых, чтобы беречь батарею и трафик.',
			'pages.proxies.keepTop.keep' => ({required Object keep}) => 'Оставить ${keep} самых быстрых',
			'pages.proxies.keepTop.change' => 'Изменить количество',
			'pages.proxies.keepTop.chosen' => ({required Object n}) => 'Работают выбранные Вами прокси: ${n}',
			'pages.proxies.keepTop.choose' => 'Выбрать',
			'pages.proxies.keepTop.restingShow' => ({required Object n}) => 'Показать ${n} спящих прокси',
			'pages.proxies.keepTop.restingHide' => 'Скрыть спящие прокси',
			'pages.proxies.keepTop.restingHint' => 'Спящий прокси не загружен. Нажмите на него, чтобы разбудить: он загрузится и будет проверен. Нажмите и удерживайте, чтобы закрепить.',
			'pages.proxies.keepTop.restingTitle' => ({required Object n}) => '${n} прокси спят',
			'pages.proxies.keepTop.restingWhy' => 'Только самые быстрые остаются активными, чтобы устройство работало быстро и экономило заряд и трафик. Нажмите на любой из них, чтобы разбудить.',
			'pages.proxies.keepTop.fasterElsewhere' => ({required Object n}) => '${n} прокси в других регионах быстрее',
			'pages.proxies.keepTop.anyRegion' => 'Показать все регионы',
			'pages.proxies.keepTop.running' => 'работает',
			'pages.proxies.keepTop.testing' => 'тестирование…',
			'pages.proxies.keepTop.untested' => 'осталось проверить…',
			'pages.proxies.keepTop.modeTop' => ({required Object keep}) => 'Лучшие ${keep}',
			'pages.proxies.keepTop.modeWorking' => 'Только работающие',
			'pages.proxies.keepTop.modeChosen' => 'Ваш выбор',
			'pages.proxies.keepTop.onlyAnswer' => ({required Object keep, required Object n}) => 'Лучшие ${keep} · отвечает только ${n}',
			'pages.proxies.keepTop.working' => 'работают',
			'pages.proxies.keepTop.failing' => 'не работают',
			'pages.proxies.upload.test' => 'Проверить скорость отдачи',
			'pages.proxies.upload.failed' => 'Не удалось начать проверку скорости',
			'pages.proxies.upload.hint' => 'Нажатие: скорость отдачи · Удержание: скорость загрузки',
			'pages.proxies.upload.hintBoth' => 'Нажатие: обе скорости · Удержание: скорость загрузки',
			'pages.proxies.speedTest.title' => 'Тест скорости',
			'pages.proxies.speedTest.what' => 'Что проверять',
			'pages.proxies.speedTest.download' => 'Загрузка',
			'pages.proxies.speedTest.upload' => 'Отдача',
			'pages.proxies.speedTest.amount' => 'Объём на прокси',
			'pages.proxies.speedTest.proxies' => 'Какие прокси',
			'pages.proxies.speedTest.proxiesHint' => 'Самые быстрые по пингу',
			'pages.proxies.speedTest.all' => 'Все',
			'pages.proxies.speedTest.fastest' => ({required Object n}) => '${n} самых быстрых',
			'pages.proxies.speedTest.through' => ({required Object n, required Object count}) => '${n} МБ через каждый из ${count} самых быстрых',
			'pages.proxies.speedTest.throughAll' => ({required Object n, required Object count}) => '${n} МБ через каждый из ${count} прокси',
			'pages.proxies.speedTest.throughEach' => ({required Object n}) => '${n} МБ через каждый прокси',
			'pages.proxies.speedTest.start' => 'Начать тест',
			'pages.proxies.speedTest.save' => 'Сохранить',
			'pages.proxies.speedTest.testDownload' => 'Проверить скорость загрузки',
			'pages.proxies.speedTest.both' => 'Оба',
			'pages.proxies.speedTest.bothWays' => 'на загрузку и отдачу',
			'pages.proxies.speedTest.amountHint' => 'больше — точнее',
			'pages.proxies.speedTest.clear' => 'Очистить сохранённые результаты',
			'pages.proxies.speedTest.cleared' => 'Очищено',
			'pages.proxies.speedTest.which' => 'Какие прокси',
			'pages.proxies.speedTest.shown' => ({required Object n}) => 'Показанные (${n})',
			'pages.proxies.speedTest.chosen' => ({required Object n}) => 'Выбранные (${n})',
			'pages.proxies.single.share' => 'Поделиться',
			'pages.proxies.single.edit' => 'Изменить',
			'pages.proxies.single.shareTitle' => 'Поделиться прокси',
			'pages.proxies.single.configHint' => 'Только этот прокси и все прокси, через которые он подключается. Hiddify импортирует его как любую конфигурацию.',
			'pages.proxies.single.editTitle' => 'Изменить как новый профиль',
			'pages.proxies.single.editMsg' => ({required Object name}) => '«${name}» копируется в новый профиль, который можно изменить. Оригинал остаётся без изменений, так как подписка заменяет свои прокси при каждом обновлении.',
			'pages.proxies.single.editConfirm' => 'Копировать и изменить',
			'pages.proxies.single.savedAsProfile' => ({required Object name}) => 'Скопировано в новый профиль «${name}»',
			'pages.proxies.single.failed' => 'Не удалось прочитать конфигурацию этого прокси',
			'pages.profiles.title' => 'Профили',
			'pages.profiles.add' => 'Добавить профиль',
			'pages.profiles.fromPhone.title' => 'Добавить с телефона',
			'pages.profiles.fromPhone.scan' => 'Отсканируйте этот код камерой телефона, вставьте ссылку на подписку и отправьте её.',
			'pages.profiles.fromPhone.sameNetwork' => 'Телефон и этот телевизор должны быть подключены к одной сети Wi-Fi.',
			'pages.profiles.fromPhone.noNetwork' => 'Телевизор не подключён к локальной сети. Подключите его к Wi-Fi, чтобы добавить ссылку с телефона.',
			'pages.profiles.fromPhone.locked' => 'Было введено слишком много неверных кодов, поэтому доступ заблокирован. Закройте и откройте снова, чтобы получить новый код.',
			'pages.profiles.fromPhone.received' => 'Получено с телефона',
			'pages.profiles.fromPhone.from' => ({required Object address}) => 'С адреса ${address}',
			'pages.profiles.fromPhone.page.title' => 'Отправить в Hiddify на телевизоре',
			'pages.profiles.fromPhone.page.intro' => 'Добавьте подписку на телевизор за четыре шага, не набирая её пультом.',
			'pages.profiles.fromPhone.page.steps.network.title' => 'Подключитесь к той же Wi-Fi',
			'pages.profiles.fromPhone.page.steps.network.body' => 'Телефон и телевизор должны быть в одной сети Wi-Fi, иначе страница не достучится до телевизора.',
			'pages.profiles.fromPhone.page.steps.copy.title' => 'Скопируйте ссылку',
			'pages.profiles.fromPhone.page.steps.copy.body' => 'Скопируйте ссылку на подписку у провайдера или любую ссылку на прокси или конфигурацию.',
			'pages.profiles.fromPhone.page.steps.paste.title' => 'Вставьте её сюда',
			'pages.profiles.fromPhone.page.steps.paste.body' => 'Нажмите на поле ниже, вставьте ссылку и нажмите «Отправить на телевизор».',
			'pages.profiles.fromPhone.page.steps.confirm.title' => 'Подтвердите на телевизоре',
			'pages.profiles.fromPhone.page.steps.confirm.body' => 'Ссылка появится на телевизоре. Нажмите «Импорт» пультом. Пока Вы этого не сделаете, ничего не добавится.',
			'pages.profiles.fromPhone.page.label' => 'Ссылка на подписку',
			'pages.profiles.fromPhone.page.hint' => 'Вставьте ссылку на подписку или конфигурацию',
			'pages.profiles.fromPhone.page.send' => 'Отправить на телевизор',
			'pages.profiles.fromPhone.page.sentTitle' => 'Отправлено на телевизор',
			'pages.profiles.fromPhone.page.sent' => 'Теперь нажмите «Импорт» на телевизоре, чтобы добавить её. Ниже можно отправить ещё одну ссылку.',
			'pages.profiles.fromPhone.page.empty' => 'Сначала вставьте ссылку.',
			'pages.profiles.fromPhone.page.footer' => 'Страница работает, только пока на телевизоре открыто «Добавить профиль», и только в Вашей локальной сети.',
			'pages.profiles.update' => 'Обновить профиль',
			'pages.profiles.viewAllProfiles' => 'Посмотреть все профили',
			'pages.profiles.activeProfileName' => ({required Object name}) => 'Имя активного профиля: «${name}»',
			'pages.profiles.nonActiveProfileName' => ({required Object name}) => 'Выбрать «${name}» как активный профиль',
			'pages.profiles.freeSubNotFound' => 'Бесплатная подписка не найдена',
			'pages.profiles.freeSubNotFoundForRegion' => ({required Object region}) => 'Бесплатная подписка для региона «${region}» не найдена',
			'pages.profiles.failedToLoad' => 'Не удалось загрузить',
			'pages.profiles.updateSubscriptions' => 'Обновить подписки',
			'pages.profiles.share.title' => 'Поделиться профилем',
			'pages.profiles.share.scanHint' => 'Отсканируйте его в Hiddify на другом устройстве, чтобы добавить этот профиль',
			'pages.profiles.share.link' => 'Ссылка на подписку',
			'pages.profiles.share.config' => 'Конфигурация',
			'pages.profiles.share.configHint' => 'Полный JSON, с которым работает этот профиль, включая Ваши настройки',
			'pages.profiles.share.configFailed' => 'Не удалось собрать конфигурацию',
			'pages.profiles.share.copy' => 'Копировать',
			'pages.profiles.share.shareFile' => 'Поделиться',
			'pages.profiles.share.saveFile' => 'Сохранить',
			'pages.profiles.share.tooLargeToCopy' => 'Слишком большой размер для буфера обмена: поделитесь или сохраните файлом',
			'pages.profiles.share.toTv.button' => 'Отправить на телевизор',
			'pages.profiles.share.toTv.scanHint' => 'На телевизоре откройте Hiddify и нажмите +, чтобы добавить профиль, затем отсканируйте показанный код. Оба устройства должны быть в одной сети Wi-Fi.',
			'pages.profiles.share.toTv.sent' => 'Отправлено. Нажмите «Импорт» на телевизоре, чтобы добавить.',
			'pages.profiles.share.toTv.notTvCode' => 'Это не код Hiddify для телевизора. На телевизоре нажмите +, чтобы добавить профиль и показать его.',
			'pages.profiles.share.toTv.expired' => 'Телевизор больше не принимает ссылки по этому коду. Снова откройте экран добавления профиля на телевизоре и отсканируйте новый код.',
			'pages.profiles.share.toTv.busy' => 'На телевизоре слишком много ссылок в ожидании. Импортируйте или удалите их на телевизоре и попробуйте снова.',
			'pages.profiles.share.toTv.unreachable' => 'Не удалось связаться с телевизором. Убедитесь, что телефон и телевизор в одной сети Wi-Fi.',
			'pages.profiles.msg.save.success' => 'Профиль сохранен',
			'pages.profiles.msg.invalidUrl' => 'Неверный URL',
			'pages.profiles.msg.add.failure' => 'Не удалось добавить профиль',
			'pages.profiles.msg.update.success' => 'Профиль обновлен',
			'pages.profiles.msg.update.failure' => 'Не удалось обновить профиль',
			'pages.profiles.msg.update.failureNamed' => ({required Object name}) => 'Не удалось обновить «${name}»',
			'pages.profiles.msg.update.bulkSuccess' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count, one: '${count} профиль обновлен', other: '${count} профиля обновлено', few: '${count} профиля обновлено', many: '${count} профилей обновлено', ), 
			'pages.profiles.msg.update.bulkPartial' => ({required Object success, required Object failed, required Object names}) => '${success} обновлено\n${failed} с ошибкой: ${names}',
			'pages.profiles.msg.delete.success' => 'Профиль удален',
			'pages.profiles.msg.delete.bulkSuccess' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count, one: '${count} профиль удален', other: '${count} профиля удалено', ), 
			'pages.profiles.msg.delete.bulkPartial' => ({required Object deleted, required Object total}) => 'Удалено профилей: ${deleted} из ${total}',
			'pages.profiles.removeInactive.action' => 'Удалить неактивные подписки',
			'pages.profiles.removeInactive.title' => 'Удалить неактивные подписки',
			'pages.profiles.removeInactive.hint' => 'Эти подписки больше не работают. Отмеченные будут удалены; снимите отметку с тех, которые хотите оставить.',
			'pages.profiles.removeInactive.none' => 'Нет неактивных подписок',
			'pages.profiles.removeInactive.remove' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count, one: 'Удалить: ${count}', other: 'Удалить: ${count}', ), 
			'pages.profiles.removeInactive.reason.expired' => 'Срок истёк',
			'pages.profiles.removeInactive.reason.expiredOn' => ({required Object date}) => 'Срок истёк ${date}',
			'pages.profiles.removeInactive.reason.noTraffic' => 'Трафик закончился',
			'pages.profiles.removeInactive.reason.updateFailing' => 'Обновления постоянно завершаются ошибкой',
			'pages.profiles.removeInactive.reason.updateFailingSince' => ({required Object date}) => 'Обновления завершаются ошибкой с ${date}',
			'pages.profileDetails.title' => 'Профиль',
			'pages.profileDetails.lastUpdate' => 'Последнее обновление',
			'pages.profileDetails.form.nameHint' => 'Имя профиля',
			'pages.profileDetails.form.emptyName' => 'Имя обязательно для заполнения',
			'pages.profileDetails.form.invalidUrl' => 'Неверный URL',
			'pages.profileDetails.form.urlHint' => 'Полный URL конфигурации',
			'pages.profileDetails.form.disableAutoUpdate' => 'Отключить автообновление',
			'pages.profileDetails.form.autoUpdateInterval' => 'Интервал автообновления',
			'pages.profileDetails.form.loading' => 'Добавление профиля…',
			'pages.profileDetails.form.retrying' => ({required Object failed, required Object reason}) => 'Попытка ${failed} не удалась: ${reason}',
			'pages.profileDetails.form.retryingNext' => ({required Object next, required Object of}) => 'Пробуем ещё раз (${next} из ${of})…',
			'pages.profileDetails.form.adminPreference' => 'Права администратора',
			'pages.profileDetails.form.adminPreferenceAskEachTime' => 'Спрашивать каждый раз',
			'pages.profileDetails.form.adminPreferencePreferAdmin' => 'Всегда с правами администратора',
			'pages.profileDetails.form.adminPreferencePreferNoAdmin' => 'Всегда продолжать без прав администратора',
			'pages.profileDetails.form.adminPreferenceReset' => 'Спрашивать каждый раз о правах администратора',
			'pages.logs.title' => 'Логи',
			'pages.logs.category' => 'Категория',
			'pages.logs.level' => 'Уровень',
			'pages.logs.recentLogs' => 'Недавние логи',
			'pages.logs.recentLogsMsg' => 'То, что Вы видите на этой странице',
			'pages.logs.errorLog' => 'Логи приложения и ядра',
			'pages.logs.errorLogMsg' => 'Ошибки обоих, за все запуски',
			'pages.logs.coreLog' => 'Логи ядра',
			'pages.logs.coreLogMsg' => 'Всё, что записало ядро',
			'pages.logs.coreCrash' => 'Сбой ядра',
			'pages.logs.coreCrashMsg' => 'Чем занималось ядро при последнем сбое',
			'pages.logs.exportToFile' => 'Экспорт в файл',
			'pages.logs.linesMatch' => ({required Object count}) => 'Совпадений: ${count}',
			'pages.logs.fileSaved' => 'Файл сохранён',
			'pages.logs.fileSaveFailed' => 'Не удалось сохранить файл',
			'pages.logs.coreLogLevel' => 'Уровень ядра',
			'pages.logs.coreLogLevelMsg' => 'Применится после переподключения',
			'pages.logs.buffer' => 'Буфер',
			'pages.logs.diagnostics' => 'Диагностический отчёт',
			'pages.logs.diagnosticsMsg' => 'Отправляйте и сохраняйте отчёты о сбоях, логи, состояние соединения и Ваши настройки без серверов и паролей',
			'pages.logs.fullReport' => 'Полный отчёт',
			'pages.about.title' => 'О программе',
			'pages.about.notAvailableMsg' => 'Вы используете последнюю версию',
			'pages.about.checkForUpdate' => 'Проверить обновления',
			'pages.about.betaUpdates' => 'Бета-обновления',
			'pages.about.betaUpdatesMsg' => 'Получайте новые версии до их официального релиза',
			'pages.about.openWorkingDir' => 'Открыть рабочую папку',
			'pages.about.sourceCode' => 'Исходный код',
			'pages.about.telegramChannel' => 'Канал в Telegram',
			'pages.about.termsAndConditions' => 'Условия использования',
			'pages.about.privacyPolicy' => 'Политика конфиденциальности',
			'pages.about.reportProblem' => 'Сообщить о проблеме',
			'pages.about.reportProblemMsg' => 'Отправить разработчикам логи и состояние приложения',
			'pages.settings.title' => 'Настройки',
			'pages.settings.resetTunnel' => 'Сбросить профиль VPN',
			'pages.settings.options.import.clipboard' => 'Импортировать настройки из буфера обмена',
			'pages.settings.options.import.file' => 'Импортировать настройки из файла',
			'pages.settings.options.export.anonymousToClipboard' => 'Копировать анонимные настройки в буфер обмена',
			'pages.settings.options.export.anonymousToFile' => 'Экспортировать анонимные настройки в файл',
			'pages.settings.options.export.allToClipboard' => 'Копировать все настройки в буфер обмена',
			'pages.settings.options.export.allToFile' => 'Экспортировать все настройки в файл',
			'pages.settings.options.reset' => 'Сбросить настройки',
			'pages.settings.general.title' => 'Общие',
			'pages.settings.general.locale' => 'Язык',
			'pages.settings.general.themeMode' => 'Тема оформления',
			'pages.settings.general.themeModes.system' => 'Системная',
			'pages.settings.general.themeModes.dark' => 'Темная',
			'pages.settings.general.themeModes.light' => 'Светлая',
			'pages.settings.general.themeModes.black' => 'Черная',
			'pages.settings.general.enableAnalytics' => 'Включить аналитику',
			'pages.settings.general.enableAnalyticsMsg' => 'Отправлять аналитику и отчеты о сбоях с Вашего устройства, чтобы помочь улучшить приложение',
			'pages.settings.general.reduceAnimations' => 'Меньше анимации',
			'pages.settings.general.reduceAnimationsMsg' => 'Свечение вокруг кнопки подключения не движется, пока есть подключение, — это экономит батарею',
			'pages.settings.general.dynamicNotification' => 'Отображать скорость в уведомлении',
			'pages.settings.general.hapticFeedback' => 'Тактильный отклик',
			'pages.settings.general.alwaysOnVpn' => 'Постоянное VPN-подключение',
			'pages.settings.general.actionAtClosing' => 'При закрытии окна',
			'pages.settings.general.autoStart' => 'Запускать при входе в систему',
			'pages.settings.general.silentStart' => 'Запускать свернутым',
			'pages.settings.general.ignoreBatteryOptimizations' => 'Отключить оптимизацию батареи',
			'pages.settings.general.ignoreBatteryOptimizationsMsg' => 'Снять ограничения для оптимальной работы VPN',
			'pages.settings.general.memoryLimit' => 'Ограничение памяти',
			'pages.settings.general.memoryLimitMsg' => 'Включите, если Вы сталкиваетесь с ошибками нехватки памяти или частыми сбоями приложения',
			'pages.settings.general.connectionTestUrl' => 'URL для теста соединения',
			'pages.settings.general.clashApiPort' => 'Порт Clash API',
			'pages.settings.general.useSystemTlsEngine' => 'Использовать TLS системы, если доступен',
			'pages.settings.general.useSystemTlsEngineMsg' => 'Подключения без отпечатка TLS используют TLS macOS, iOS или Windows, если он прошёл проверку на этом устройстве; иначе они выглядят как Chrome.',
			'pages.settings.general.uploadTestSize' => 'Объём проверки отдачи',
			'pages.settings.general.megabytes' => ({required Object n}) => '${n} МБ',
			'pages.settings.general.speedTest' => 'Тест скорости',
			'pages.settings.general.subscriptionUserAgent' => 'User agent подписки',
			'pages.settings.general.subscriptionUserAgentDefault' => ({required Object userAgent}) => 'По умолчанию: ${userAgent}',
			'pages.settings.general.sendHwid' => 'Отправлять ID устройства (HWID)',
			'pages.settings.general.sendHwidMsg' => 'Позволяет провайдеру считать ваши устройства для подписок с ограничением числа устройств',
			'pages.settings.general.hwid' => 'ID устройства (HWID)',
			'pages.settings.general.hwidMsg' => 'Для каждого домена подписки из него создаётся свой ID. Можно задать любое значение или сбросить, чтобы создать новый случайный.',
			'pages.settings.general.hwidAsIsMsg' => 'Отправляется как есть во все подписки. Можно задать любое значение, например HWID другого приложения, или сбросить, чтобы создать новый случайный.',
			'pages.settings.general.uniqueHwid' => 'Свой ID устройства для каждого провайдера',
			'pages.settings.general.uniqueHwidMsg' => 'Разные провайдеры не смогут понять, что это одно устройство. Выключите, чтобы отправлять ID ниже как есть.',
			'pages.settings.routing.title' => 'Маршрутизация',
			'pages.settings.routing.routeRule.add' => 'Добавить правило',
			'pages.settings.routing.routeRule.delete' => 'Удалить правило',
			'pages.settings.routing.routeRule.duplicate' => 'Дублировать правило',
			'pages.settings.routing.routeRule.duplicated' => 'Скопировано как новое правило: измените его по своему усмотрению',
			'pages.settings.routing.routeRule.copyAll' => 'Копировать все',
			'pages.settings.routing.routeRule.options.import.clipboard' => 'Импортировать правила из буфера обмена',
			'pages.settings.routing.routeRule.options.import.file' => 'Импортировать правила из файла',
			'pages.settings.routing.routeRule.options.export.clipboard' => 'Копировать правила в буфер обмена',
			'pages.settings.routing.routeRule.options.export.file' => 'Сохранить правила в файл',
			'pages.settings.routing.routeRule.options.reset' => 'Восстановить правила по умолчанию',
			'pages.settings.routing.routeRule.rule.title' => 'Правило',
			'pages.settings.routing.routeRule.rule.onlyTunMode' => 'Доступно только в режиме TUN',
			'pages.settings.routing.routeRule.rule.notAvailableInThisPlatform' => 'Недоступно на этой платформе',
			'pages.settings.routing.routeRule.rule.canNotBeEmpty' => 'Не может быть пустым',
			'pages.settings.routing.routeRule.rule.validUrlEx' => 'https://example.com',
			'pages.settings.routing.routeRule.rule.validUrl' => 'Валидный «URL», например\n${_root.pages.settings.routing.routeRule.rule.validUrlEx}',
			'pages.settings.routing.routeRule.rule.validProcessNameEx' => 'Chrome.exe или google chrome или chrome',
			'pages.settings.routing.routeRule.rule.validProcessName' => 'Валидное «Имя процесса», например\n${_root.pages.settings.routing.routeRule.rule.validProcessNameEx}',
			'pages.settings.routing.routeRule.rule.validProcessPathEx' => 'C:\Pro...\chrome.exe\n/App.../Google Chrome\n/usr/lib.../chrome',
			'pages.settings.routing.routeRule.rule.validProcessPath' => 'Валидный «Путь к процессу», например\n${_root.pages.settings.routing.routeRule.rule.validProcessPathEx}',
			'pages.settings.routing.routeRule.rule.validPortRangeEx' => '80 или 1:65000',
			'pages.settings.routing.routeRule.rule.validPortRange' => 'Валидный «Порт» или «Диапазон портов», например\n${_root.pages.settings.routing.routeRule.rule.validPortRangeEx}',
			'pages.settings.routing.routeRule.rule.validIpCidrEx' => '8.8.8.8, 10.0.0.0/24 или fd00::/8',
			'pages.settings.routing.routeRule.rule.validIpCidr' => 'Валидный IP CIDR, например\n${_root.pages.settings.routing.routeRule.rule.validIpCidrEx}',
			'pages.settings.routing.routeRule.rule.validDomainEx' => 'Google.com или dl.google.com',
			'pages.settings.routing.routeRule.rule.validDomain' => 'Валидный «Домен», например\n${_root.pages.settings.routing.routeRule.rule.validDomainEx}',
			'pages.settings.routing.routeRule.rule.validDomainSuffixEx' => '.com или .ru',
			'pages.settings.routing.routeRule.rule.validDomainSuffix' => 'Валидный «Суффикс домена», например\n${_root.pages.settings.routing.routeRule.rule.validDomainSuffixEx}',
			'pages.settings.routing.routeRule.rule.builtinReadOnly' => 'Встроенное правило нельзя изменить. Дублируйте его и измените копию.',
			'pages.settings.routing.routeRule.rule.tileTitle.name' => 'Имя',
			'pages.settings.routing.routeRule.rule.tileTitle.outbound' => 'Исходящий при совпадении',
			'pages.settings.routing.routeRule.rule.tileTitle.rule_set' => 'URL набора правил',
			'pages.settings.routing.routeRule.rule.tileTitle.package_name' => 'Имена пакетов',
			'pages.settings.routing.routeRule.rule.tileTitle.process_name' => 'Имена процессов',
			'pages.settings.routing.routeRule.rule.tileTitle.process_path' => 'Пути к процессам',
			'pages.settings.routing.routeRule.rule.tileTitle.network' => 'Сети',
			'pages.settings.routing.routeRule.rule.tileTitle.port_range' => 'Порты назначения',
			'pages.settings.routing.routeRule.rule.tileTitle.source_port_range' => 'Исходные порты',
			'pages.settings.routing.routeRule.rule.tileTitle.protocol' => 'Протокол',
			'pages.settings.routing.routeRule.rule.tileTitle.ip_cidr' => 'IP CIDR назначения',
			'pages.settings.routing.routeRule.rule.tileTitle.source_ip_cidr' => 'Исходный IP CIDR',
			'pages.settings.routing.routeRule.rule.tileTitle.domain' => 'Домен',
			'pages.settings.routing.routeRule.rule.tileTitle.domain_suffixe' => 'Суффикс домена',
			'pages.settings.routing.routeRule.rule.tileTitle.domain_keyword' => 'Ключевое слово домена',
			'pages.settings.routing.routeRule.rule.tileTitle.domain_regex' => 'Регулярное выражение домена',
			'pages.settings.routing.routeRule.rule.outbound.proxy' => 'Прокси',
			'pages.settings.routing.routeRule.rule.outbound.direct' => 'Напрямую',
			'pages.settings.routing.routeRule.rule.outbound.direct_with_fragment' => 'Напрямую с фрагментом',
			'pages.settings.routing.routeRule.rule.outbound.block' => 'Блокировать',
			'pages.settings.routing.routeRule.rule.network.all' => 'Все',
			'pages.settings.routing.routeRule.rule.network.tcp' => 'TCP',
			'pages.settings.routing.routeRule.rule.network.udp' => 'UDP',
			'pages.settings.routing.routeRule.rule.protocol.' => 'Все',
			'pages.settings.routing.routeRule.rule.protocol.tls' => 'TLS',
			'pages.settings.routing.routeRule.rule.protocol.http' => 'HTTP',
			'pages.settings.routing.routeRule.rule.protocol.quic' => 'QUIC',
			'pages.settings.routing.routeRule.rule.protocol.stun' => 'STUN',
			'pages.settings.routing.routeRule.rule.protocol.dns' => 'DNS',
			'pages.settings.routing.routeRule.rule.protocol.bittorrent' => 'BitTorrent',
			'pages.settings.routing.routeRule.genericList.addNew' => 'Добавить новое значение',
			'pages.settings.routing.routeRule.genericList.update' => 'Обновить значение',
			'pages.settings.routing.routeRule.genericList.clearList' => 'Очистить список',
			'pages.settings.routing.routeRule.genericList.clearListMsg' => 'Все элементы будут удалены',
			'pages.settings.routing.builtinRules.tag' => 'Встроенное',
			'pages.settings.routing.builtinRules.bypassLan' => 'Обход LAN',
			'pages.settings.routing.builtinRules.systemDirect.apple' => 'Службы Apple',
			'pages.settings.routing.builtinRules.systemDirect.microsoft' => 'Службы Microsoft',
			'pages.settings.routing.builtinRules.systemDirect.android' => 'Службы Android',
			'pages.settings.routing.builtinRules.systemDirect.linux' => 'Обновления Linux',
			'pages.settings.routing.builtinRules.blockAds' => 'Блокировка рекламы и вирусов',
			'pages.settings.routing.builtinRules.bypassRegion' => ({required Object region}) => 'Обход сайтов региона ${region}',
			'pages.settings.routing.appBasedRouting.title' => 'Маршрутизация по приложениям',
			'pages.settings.routing.appBasedRouting.hideSysApps' => 'Скрыть системные приложения',
			'pages.settings.routing.appBasedRouting.listTitle.bypass' => 'Приложения в обход',
			'pages.settings.routing.appBasedRouting.listTitle.proxy' => 'Приложения через прокси',
			'pages.settings.routing.appBasedRouting.chooseApps' => 'Выбрать приложения',
			'pages.settings.routing.appBasedRouting.apps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'приложение', other: 'приложения', few: 'приложения', many: 'приложения', ), 
			'pages.settings.routing.appBasedRouting.moreApps' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '+${n} приложение', other: '+${n} приложения', few: '+${n} приложения', many: '+${n} приложений', ), 
			'pages.settings.routing.appBasedRouting.autoTag' => 'Авто',
			'pages.settings.routing.appBasedRouting.outsideVpn' => 'Вне VPN',
			'pages.settings.routing.appBasedRouting.ruleWontApply' => 'Вне VPN · правило не сработает',
			'pages.settings.routing.appBasedRouting.notInstalled' => 'Не установлено',
			'pages.settings.routing.appBasedRouting.share.invite' => 'Помогите улучшить автовыбор',
			'pages.settings.routing.appBasedRouting.share.removed' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'Удалено: ${n}', other: 'Удалено: ${n}', few: 'Удалено: ${n}', many: 'Удалено: ${n}', ), 
			'pages.settings.routing.appBasedRouting.share.added' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'Добавлено: ${n}', other: 'Добавлено: ${n}', few: 'Добавлено: ${n}', many: 'Добавлено: ${n}', ), 
			'pages.settings.routing.appBasedRouting.share.title' => 'Поделитесь изменениями',
			'pages.settings.routing.appBasedRouting.share.action' => 'Продолжить на GitHub',
			'pages.settings.routing.appBasedRouting.options.import.clipboard' => 'Импортировать выбор из буфера обмена',
			'pages.settings.routing.appBasedRouting.options.import.file' => 'Импортировать выбор из файла',
			'pages.settings.routing.appBasedRouting.options.import.msg' => 'Импорт заменяет Ваш текущий выбор. Продолжить?',
			'pages.settings.routing.appBasedRouting.options.export.clipboard' => 'Копировать выбор в буфер обмена',
			'pages.settings.routing.appBasedRouting.options.export.file' => 'Экспортировать выбор в файл',
			'pages.settings.routing.appBasedRouting.options.clearAllSelections' => 'Очистить весь выбор',
			'pages.settings.routing.appBasedRouting.modes.proxy' => 'Только прокси',
			'pages.settings.routing.appBasedRouting.modes.bypass' => 'В обход',
			'pages.settings.routing.appBasedRouting.autoSelection.title' => ({required Object region}) => 'Автовыбор по региону ${region}',
			'pages.settings.routing.appBasedRouting.autoSelection.performNow' => 'Обновить сейчас',
			'pages.settings.routing.appBasedRouting.autoSelection.updated' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, zero: 'Обновлено сегодня', one: 'Обновлено ${n} день назад', other: 'Обновлено ${n} дня назад', few: 'Обновлено ${n} дня назад', many: 'Обновлено ${n} дней назад', ), 
			'pages.settings.routing.appBasedRouting.autoSelection.noList' => 'Нет списка для этого региона',
			'pages.settings.routing.appBasedRouting.autoSelection.loadFailed' => 'Не удалось загрузить список',
			'pages.settings.routing.appBasedRouting.autoSelection.restore' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'Вернуть ${n} приложение из автовыбора', other: 'Вернуть ${n} приложения из автовыбора', few: 'Вернуть ${n} приложения из автовыбора', many: 'Вернуть ${n} приложений из автовыбора', ), 
			'pages.settings.routing.appBasedRouting.autoSelection.restored' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} приложение из автовыбора возвращено', other: '${n} приложения из автовыбора возвращены', few: '${n} приложения из автовыбора возвращены', many: '${n} приложений из автовыбора возвращено', ), 
			'pages.settings.routing.region' => 'Регион',
			'pages.settings.routing.regions.ir' => 'Иран (ir)',
			'pages.settings.routing.regions.cn' => 'Китай (cn)',
			'pages.settings.routing.regions.ru' => 'Россия (ru)',
			'pages.settings.routing.regions.af' => 'Афганистан (af)',
			'pages.settings.routing.regions.id' => 'Индонезия (id)',
			'pages.settings.routing.regions.tr' => 'Турция (tr)',
			'pages.settings.routing.regions.br' => 'Бразилия (br)',
			'pages.settings.routing.regions.other' => 'Другой',
			'pages.settings.routing.resolveDestination' => 'Определять адрес назначения',
			'pages.settings.routing.resolveDestinationHint' => 'Сначала определяет IP доменов, чтобы к ним применялись и IP-правила (регион, локальная сеть); немного медленнее',
			'pages.settings.routing.ipv6Route' => 'IPv6',
			'pages.settings.routing.ipv6RouteHelpTitle' => 'Почему IPv6 выключен?',
			'pages.settings.routing.ipv6RouteTurnOnTitle' => 'Включить IPv6?',
			'pages.settings.routing.ipv6RouteTurnOn' => 'Включить',
			'pages.settings.routing.ipv6RouteHelp' => 'У большинства прокси на выходе нет IPv6.\n\nПодключение, которое прокси не может передать, обрывается сразу после открытия, а браузеры не повторяют его по IPv4, поэтому Google и YouTube не загружаются.\n\nКогда функция включена, каждый прокси один раз проверяется при тесте соединения. IPv6 используется только через прокси, который его поддерживает; всё остальное незаметно идёт по IPv4.\n\nIPv6 всегда идёт внутри VPN, а не в обход него.',
			'pages.settings.routing.ipv6Modes.ipv4Only' => 'Выкл. (только IPv4)',
			'pages.settings.routing.ipv6Modes.preferIpv4' => 'Сначала IPv4',
			'pages.settings.routing.ipv6Modes.preferIpv6' => 'Сначала IPv6',
			'pages.settings.routing.ipv6Modes.ipv4OnlyDescription' => 'Приложения используют только IPv4. IPv6 сразу отклоняется.',
			'pages.settings.routing.ipv6Modes.preferIpv4Description' => 'Сначала IPv4. IPv6 только через прокси, для которого проверена его поддержка.',
			'pages.settings.routing.ipv6Modes.preferIpv6Description' => 'Сначала IPv6, только через прокси, для которого проверена его поддержка.',
			'pages.settings.dns.title' => 'DNS',
			'pages.settings.dns.remoteDns' => 'Удаленный DNS',
			'pages.settings.dns.remoteDnsDomainStrategy' => 'Стратегия домена удаленного DNS',
			'pages.settings.dns.directDns' => 'Распознаватель исходящего сервера (напрямую)',
			'pages.settings.dns.directDnsDomainStrategy' => 'Стратегия исходящего домена',
			'pages.settings.dns.enableFakeDns' => 'Включить поддельный DNS',
			'pages.settings.dns.domainStrategy.auto' => 'Авто',
			'pages.settings.dns.domainStrategy.preferIpv6' => 'Предпочитать IPv6',
			'pages.settings.dns.domainStrategy.preferIpv4' => 'Предпочитать IPv4',
			'pages.settings.dns.domainStrategy.ipv4Only' => 'Только IPv4',
			'pages.settings.dns.domainStrategy.ipv6Only' => 'Только IPv6',
			'pages.settings.inbound.title' => 'Входящие',
			'pages.settings.inbound.serviceMode' => 'Режим службы',
			'pages.settings.inbound.serviceModes.proxy' => 'Только прокси',
			'pages.settings.inbound.serviceModes.systemProxy' => 'Установить системный прокси',
			'pages.settings.inbound.serviceModes.tun' => 'VPN',
			'pages.settings.inbound.serviceModes.router' => 'Роутер (вся сеть)',
			'pages.settings.inbound.shortServiceModes.proxy' => 'Прокси',
			'pages.settings.inbound.shortServiceModes.systemProxy' => 'Системный прокси',
			'pages.settings.inbound.shortServiceModes.tun' => 'VPN',
			'pages.settings.inbound.shortServiceModes.router' => 'Роутер',
			'pages.settings.inbound.strictRoute' => 'Строгая маршрутизация',
			'pages.settings.inbound.tunImplementation' => 'Реализация TUN',
			'pages.settings.inbound.tunImplementations.sing15' => 'Sing 15',
			'pages.settings.inbound.tunImplementations.mixed' => 'Смешанная',
			'pages.settings.inbound.tunImplementations.system' => 'Системная',
			'pages.settings.inbound.tunImplementations.gvisor' => 'gVisor',
			'pages.settings.inbound.mixedPort' => 'Порт прокси (SOCKS5/4, HTTP)',
			'pages.settings.inbound.tproxyPort' => 'Порт прозрачного прокси',
			'pages.settings.inbound.directPort' => 'Локальный порт direct',
			'pages.settings.inbound.redirectPort' => 'Порт перенаправления',
			'pages.settings.inbound.lanSharing' => 'Безопасный общий доступ к VPN',
			'pages.settings.inbound.connectionSharing' => 'Общий доступ к подключению',
			'pages.settings.inbound.qrCode' => 'QR-код',
			'pages.settings.inbound.closedInVpn' => 'закрыт в режиме VPN, если не открыт для сети',
			'pages.settings.inbound.proxySecret' => 'Пароль прокси',
			'pages.settings.inbound.noSecret' => 'Без пароля: порт может использовать любое приложение или устройство',
			'pages.settings.inbound.generateSecret' => 'Создать новый',
			'pages.settings.inbound.removeSecret' => 'Удалить пароль?',
			'pages.settings.inbound.removeSecretMsg' => 'Без пароля прокси сможет использовать любое приложение на этом устройстве, а при общем доступе — любое устройство в сети, без пользователя и пароля. Удаляйте на свой риск.',
			'pages.settings.inbound.localProxy' => 'Локальный прокси',
			'pages.settings.inbound.localProxyInVpn' => 'Оставлять открытым в режиме VPN',
			_ => null,
		} ?? switch (path) {
			'pages.settings.inbound.localProxyInVpnHint' => 'Приложения и так идут через VPN; только для приложений, настроенных на прокси',
			'pages.settings.inbound.localProxyAuth' => 'Требовать пароль',
			'pages.settings.inbound.localProxyAuthHint' => 'Некоторые приложения, например браузеры, не умеют передавать пароль SOCKS',
			'pages.settings.inbound.notAsSystemProxy' => 'Не запрашивается для системного прокси — он не умеет его передать',
			'pages.settings.inbound.lanGroup' => 'Общий доступ в локальной сети',
			'pages.settings.inbound.lanSharingPort' => 'Порт общего доступа',
			'pages.settings.inbound.otherPorts' => 'Другие порты',
			'pages.settings.inbound.closedInVpnLocal' => 'закрыт в режиме VPN',
			'pages.settings.tlsTricks.title' => 'Хитрости TLS',
			'pages.settings.tlsTricks.enable' => 'Включить фрагментацию',
			'pages.settings.tlsTricks.packets' => 'Пакеты фрагментации',
			'pages.settings.tlsTricks.packetsTlsHello' => 'TLS Hello',
			'pages.settings.tlsTricks.packets1_1' => '1-1',
			'pages.settings.tlsTricks.packets1_2' => '1-2',
			'pages.settings.tlsTricks.packets1_3' => '1-3',
			'pages.settings.tlsTricks.packets1_4' => '1-4',
			'pages.settings.tlsTricks.packets1_5' => '1-5',
			'pages.settings.tlsTricks.size' => 'Размер фрагмента',
			'pages.settings.tlsTricks.sleep' => 'Задержка фрагмента',
			'pages.settings.tlsTricks.mixedSniCase.enable' => 'Включить смешанный регистр SNI',
			'pages.settings.tlsTricks.padding.enable' => 'Включить padding',
			'pages.settings.tlsTricks.padding.size' => 'Размер padding',
			'pages.settings.chain.quick.off' => 'Выключено',
			'pages.settings.chain.quick.extraSecurity.title' => 'Дополнительная безопасность',
			'pages.settings.chain.quick.extraSecurity.subtitle' => 'Когда Вы не доверяете прокси',
			'pages.settings.chain.quick.extraSecurity.ipBy' => ({required Object mode}) => 'Ваш IP определяет ${mode}',
			'pages.settings.chain.quick.extraSecurity.notTracked' => 'Ваш VPN-провайдер не видит Ваш трафик',
			'pages.settings.chain.quick.extraSecurity.forPublic' => 'Подходит для публичных и анонимных прокси',
			'pages.settings.chain.quick.extraSecurity.slower' => 'Может снизить скорость',
			'pages.settings.chain.quick.unblocker.title' => 'Обход блокировок прокси',
			'pages.settings.chain.quick.unblocker.subtitle' => 'Помогает прокси пройти фильтрацию',
			'pages.settings.chain.quick.unblocker.mayConnect' => 'Заблокированный прокси может подключиться',
			'pages.settings.chain.quick.unblocker.personalOnly' => 'Полезно только для личного прокси',
			'pages.settings.chain.quick.unblocker.notForPublic' => 'Не подходит для публичных прокси',
			'pages.settings.chain.quick.unblocker.slower' => 'Прокси становится немного медленнее',
			'pages.settings.chain.title' => 'Цепь',
			'pages.settings.chain.subtitle' => 'Дополнительная защита и обход блокировок',
			'pages.settings.chain.needProfile' => 'Сначала добавьте профиль, чтобы использовать цепочку',
			'pages.settings.chain.finalIp' => 'Конечный IP',
			'pages.settings.chain.levels.app.title' => 'Приложение',
			'pages.settings.chain.levels.app.msg' => 'Точка входа: трафик Вашего приложения попадает в цепочку в этом месте и проходит через следующие слои для подготовки к финальному обходу',
			'pages.settings.chain.levels.extraSecurity.title' => 'Дополнительная безопасность',
			'pages.settings.chain.levels.extraSecurity.msg' => 'Добавляет дополнительный уровень защиты для обеспечения конфиденциальности Ваших данных, даже если Ваш основной профиль не заслуживает доверия',
			'pages.settings.chain.levels.mainProfile.title' => 'Основной профиль',
			'pages.settings.chain.levels.unblocker.title' => 'Обход блокировок',
			'pages.settings.chain.levels.unblocker.msg' => 'Помогает обходить сетевые ограничения. Если помощник подключается, Ваш основной профиль может продолжать работать, даже если он заблокирован в данный момент.',
			'pages.settings.chain.levels.filtering.title' => 'Фильтрация',
			'pages.settings.chain.levels.filtering.msg' => 'Финальный выход: Ваш трафик проходит через активные слои, то есть «Дополнительная безопасность», «Основной профиль» или «Обход блокировок». После применения их эффектов он направляется в обход фильтрации локальной сети.',
			'pages.settings.chain.warp.missingConfig' => 'Отсутствует конфигурация WARP',
			'pages.settings.chain.warp.licenseKey' => 'Лицензионный ключ',
			'pages.settings.chain.warp.tunnel' => 'Туннель',
			'pages.settings.chain.warp.cleanIp' => 'Чистый IP',
			'pages.settings.chain.warp.port' => 'Порт',
			'pages.settings.chain.warp.noise.count' => 'Количество шума',
			'pages.settings.chain.warp.noise.mode' => 'Режим шума',
			'pages.settings.chain.warp.noise.size' => 'Размер шума',
			'pages.settings.chain.warp.noise.delay' => 'Задержка шума',
			'pages.settings.chain.warp.noise.modes.standard' => 'Стандартный',
			'pages.settings.chain.warp.noise.modes.random' => 'Случайный',
			'pages.settings.chain.warp.noise.modes.quic' => 'QUIC (HTTPS)',
			'pages.settings.chain.warp.noise.modes.quicMimic' => 'Рукопожатие QUIC',
			'pages.settings.chain.warp.noise.modes.dns' => 'DNS (google.com)',
			'pages.settings.chain.warp.noise.modes.dnsCloudflare' => 'DNS (cloudflare.com)',
			'pages.settings.chain.warp.noise.modes.sip' => 'SIP (VoIP-звонок)',
			'pages.settings.chain.warp.noise.modes.stun' => 'STUN (видеозвонок)',
			'pages.settings.chain.warp.noise.title' => 'Шум WireGuard',
			'pages.settings.chain.warp.endpoint' => 'Точка подключения',
			'pages.settings.chain.warp.endpointSources.profile' => 'Назначенная Cloudflare',
			'pages.settings.chain.warp.endpointSources.scan' => 'Сканирование',
			'pages.settings.chain.warp.endpointSources.custom' => 'Вручную',
			'pages.settings.chain.warp.customServer' => 'Адрес',
			'pages.settings.chain.warp.mtu' => 'MTU',
			'pages.settings.chain.warp.customized' => 'Настроено',
			'pages.settings.chain.warp.scanner.title' => 'Сканер',
			'pages.settings.chain.warp.scanner.searchNoise' => 'Шум поиска',
			'pages.settings.chain.warp.scanner.maxRtt' => 'Макс. RTT (мс)',
			'pages.settings.chain.warp.scanner.timeout' => 'Тайм-аут проверки (мс)',
			'pages.settings.chain.warp.scanner.count' => 'Адресов для проверки',
			'pages.settings.chain.warp.scanner.concurrency' => 'Параллельных проверок',
			'pages.settings.chain.warp.scanner.ports' => 'Порты',
			'pages.settings.chain.warp.scanner.cidrs' => 'Диапазоны',
			'pages.settings.chain.warp.masque.title' => 'MASQUE',
			'pages.settings.chain.warp.masque.vhttp' => 'Версия HTTP',
			'pages.settings.chain.warp.masque.serverName' => 'Имя сервера',
			'pages.settings.chain.warp.masque.useIpv6' => 'Предпочитать IPv6',
			'pages.settings.chain.warp.masque.udpTimeout' => 'Тайм-аут UDP (с)',
			'pages.settings.chain.warp.masque.keepalive' => 'Keepalive UDP (с)',
			'pages.settings.chain.warp.masque.packetSize' => 'Начальный размер пакета',
			'pages.settings.chain.warp.masque.reconnectDelay' => 'Задержка переподключения (с)',
			'pages.settings.chain.warp.masque.tlsInsecure' => 'Пропустить проверку TLS',
			'pages.settings.chain.warp.masque.fragment' => 'Фрагментировать TLS',
			'pages.settings.chain.warp.masque.fragmentDelay' => 'Резервная задержка фрагментации (мс)',
			'pages.settings.chain.warp.masque.recordFragment' => 'Фрагментировать записи TLS',
			'pages.settings.chain.warp.masque.ech' => 'Encrypted Client Hello',
			'pages.settings.chain.warp.masque.echConfig' => 'Конфигурация ECH',
			'pages.settings.chain.warp.masque.echQueryServerName' => 'Имя запроса ECH',
			'pages.settings.chain.warp.awg.title' => 'AmneziaWG',
			'pages.settings.chain.warp.awg.jc' => 'Мусорные пакеты',
			'pages.settings.chain.warp.awg.jmin' => 'Мин. размер мусора',
			'pages.settings.chain.warp.awg.jmax' => 'Макс. размер мусора',
			'pages.settings.chain.psiphon.selectServerRegion' => 'Выберите регион сервера',
			'pages.settings.chain.psiphon.regions.auto' => _root.common.auto,
			'pages.settings.chain.psiphon.regions.at' => 'Австрия (at)',
			'pages.settings.chain.psiphon.regions.au' => 'Австралия (au)',
			'pages.settings.chain.psiphon.regions.be' => 'Бельгия (be)',
			'pages.settings.chain.psiphon.regions.bg' => 'Болгария (bg)',
			'pages.settings.chain.psiphon.regions.ca' => 'Канада (ca)',
			'pages.settings.chain.psiphon.regions.ch' => 'Швейцария (ch)',
			'pages.settings.chain.psiphon.regions.cz' => 'Чехия (cz)',
			'pages.settings.chain.psiphon.regions.de' => 'Германия (de)',
			'pages.settings.chain.psiphon.regions.dk' => 'Дания (dk)',
			'pages.settings.chain.psiphon.regions.ee' => 'Эстония (ee)',
			'pages.settings.chain.psiphon.regions.es' => 'Испания (es)',
			'pages.settings.chain.psiphon.regions.fi' => 'Финляндия (fi)',
			'pages.settings.chain.psiphon.regions.fr' => 'Франция (fr)',
			'pages.settings.chain.psiphon.regions.gb' => 'Великобритания (gb)',
			'pages.settings.chain.psiphon.regions.hr' => 'Хорватия (hr)',
			'pages.settings.chain.psiphon.regions.hu' => 'Венгрия (hu)',
			'pages.settings.chain.psiphon.regions.ie' => 'Ирландия (ie)',
			'pages.settings.chain.psiphon.regions.kIn' => 'Индия (in)',
			'pages.settings.chain.psiphon.regions.it' => 'Италия (it)',
			'pages.settings.chain.psiphon.regions.jp' => 'Япония (jp)',
			'pages.settings.chain.psiphon.regions.lv' => 'Латвия (lv)',
			'pages.settings.chain.psiphon.regions.nl' => 'Нидерланды (nl)',
			'pages.settings.chain.psiphon.regions.no' => 'Норвегия (no)',
			'pages.settings.chain.psiphon.regions.pl' => 'Польша (pl)',
			'pages.settings.chain.psiphon.regions.pt' => 'Португалия (pt)',
			'pages.settings.chain.psiphon.regions.ro' => 'Румыния (ro)',
			'pages.settings.chain.psiphon.regions.rs' => 'Сербия (rs)',
			'pages.settings.chain.psiphon.regions.se' => 'Швеция (se)',
			'pages.settings.chain.psiphon.regions.sg' => 'Сингапур (sg)',
			'pages.settings.chain.psiphon.regions.sk' => 'Словакия (sk)',
			'pages.settings.chain.psiphon.regions.us' => 'США (us)',
			'pages.settings.chain.profile.selectProfile' => 'Выберите профиль',
			'pages.settings.chain.profile.conduitPairingId' => 'ID сопряжения Conduit',
			'components.stats.connection' => 'Соединение',
			'components.stats.traffic' => 'Трафик',
			'components.stats.trafficLive' => 'Текущий трафик',
			'components.stats.trafficTotal' => 'Общий трафик',
			'components.stats.uplink' => 'Отправка',
			'components.stats.downlink' => 'Прием',
			'components.stats.speed' => 'Скорость',
			'components.stats.totalTransferred' => 'Всего передано',
			'components.subscriptionInfo.upload' => 'Отправлено',
			'components.subscriptionInfo.download' => 'Получено',
			'components.subscriptionInfo.total' => 'Всего трафика',
			'components.subscriptionInfo.expireDate' => 'Дата окончания',
			'components.subscriptionInfo.expired' => 'Истек',
			'components.subscriptionInfo.noTraffic' => 'Квота исчерпана',
			'components.subscriptionInfo.remainingDuration' => ({required num days}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(days, one: 'Остался ${days} день', other: 'Осталось ${days} дня', few: 'Осталось ${days} дня', many: 'Осталось ${days} дней', ), 
			'components.subscriptionInfo.remainingUnlimited' => 'Безлимитно',
			'components.subscriptionInfo.remainingTrafficSemanticLabel' => ({required Object consumed, required Object total}) => 'израсходовано ${consumed} из ${total} трафика',
			'components.subscriptionInfo.remainingTraffic' => 'Оставшийся трафик',
			'components.subscriptionInfo.openWebPage' => 'Открыть веб-страницу',
			'components.subscriptionInfo.support' => 'Поддержка',
			'components.subscriptionInfo.openLinkTitle' => 'Открыть эту ссылку?',
			'components.subscriptionInfo.openLinkAction' => 'Открыть',
			'dialogs.sortProfiles.title' => 'Сортировка',
			'dialogs.sortProfiles.sort.name' => 'По алфавиту',
			'dialogs.sortProfiles.sort.lastUpdate' => 'По последнему обновлению',
			'dialogs.sortProfiles.direction.newestFirst' => 'Сначала новые',
			'dialogs.sortProfiles.direction.oldestFirst' => 'Сначала старые',
			'dialogs.warpLicense.title' => 'Соглашение о WARP от Cloudflare',
			'dialogs.warpLicense.description' => ({required InlineSpanBuilder tos, required InlineSpanBuilder privacy}) => TextSpan(children: [ const TextSpan(text: 'Cloudflare WARP - это бесплатный провайдер WireGuard VPN. Включая эту опцию, Вы соглашаетесь с '), tos('Условиями обслуживания'), const TextSpan(text: ' и '), privacy('Политикой конфиденциальности'), const TextSpan(text: ' Cloudflare WARP.'), ]), 
			'dialogs.psiphonLicense.title' => 'Лицензионное соглашение Psiphon',
			'dialogs.psiphonLicense.description' => ({required InlineSpanBuilder tos, required InlineSpanBuilder privacy}) => TextSpan(children: [ const TextSpan(text: 'Используя Psiphon, Вы соглашаетесь с '), tos('Условиями обслуживания'), const TextSpan(text: ' и подтверждаете '), privacy('Политику конфиденциальности'), const TextSpan(text: '. Внимательно прочитайте их перед продолжением.'), ]), 
			'dialogs.newVersion.title' => 'Доступно обновление',
			'dialogs.newVersion.msg' => 'Новая версия ${_root.common.appTitle} доступна. Обновить сейчас?',
			'dialogs.newVersion.currentVersion' => 'Текущая версия',
			'dialogs.newVersion.newVersion' => 'Новая версия',
			'dialogs.newVersion.changelog' => 'Что нового',
			'dialogs.newVersion.updateNow' => 'Обновить сейчас',
			'dialogs.newVersion.downloading' => 'Загрузка…',
			'dialogs.newVersion.installing' => 'Запуск установщика…',
			'dialogs.newVersion.allowInstall' => 'Разрешите Hiddify устанавливать приложения в открывшихся настройках и попробуйте снова.',
			'dialogs.newVersion.failed' => 'Не удалось установить обновление.',
			'dialogs.newVersion.openPage' => 'Открыть страницу релиза',
			'dialogs.newVersion.tryAgain' => 'Повторить',
			'dialogs.confirmation.settings.import.msg' => 'Это перезапишет все параметры конфигурации импортированными значениями. Продолжить?',
			'dialogs.confirmation.profile.delete.title' => 'Удалить профиль',
			'dialogs.confirmation.profile.delete.msg' => 'Удалить этот профиль? Это действие нельзя отменить.',
			'dialogs.confirmation.appList.import.msg' => 'Это заменит Ваши приложения «В обход» и «Только прокси». Продолжить?',
			'dialogs.confirmation.routeRule.delete.title' => 'Удалить правило',
			'dialogs.confirmation.routeRule.delete.msg' => ({required Object rulename}) => 'Удалить правило «${rulename}»? Это действие нельзя отменить.',
			'dialogs.confirmation.addProfileByDeepLinkWarning.title' => 'Добавить профиль?',
			'dialogs.confirmation.addProfileByDeepLinkWarning.message' => ({required Object host}) => 'Внешняя ссылка от «${host}» хочет добавить новый профиль. Импортировать?',
			'dialogs.confirmation.importRouteRuleByDeepLinkWarning.title' => 'Импортировать правило маршрутизации?',
			'dialogs.confirmation.importRouteRuleByDeepLinkWarning.message' => 'Правила маршрутизации определяют, куда идет Ваш трафик.\nИмпортируйте их только из источника, которому доверяете.',
			'dialogs.adminBgService.vpnNeedsAdmin.title' => 'Нужны права администратора',
			'dialogs.adminBgService.vpnNeedsAdmin.vpnMode' => 'Режим VPN',
			'dialogs.adminBgService.vpnNeedsAdmin.allApps' => 'Все приложения',
			'dialogs.adminBgService.vpnNeedsAdmin.recommended' => 'Рекомендуется',
			'dialogs.adminBgService.vpnNeedsAdmin.systemProxyMode' => 'Системный прокси',
			'dialogs.adminBgService.vpnNeedsAdmin.someApps' => 'Браузеры и большинство приложений',
			'dialogs.adminBgService.vpnNeedsAdmin.switched' => 'Включён режим системного прокси. Его можно изменить в настройках.',
			'dialogs.adminBgService.vpnNeedsAdmin.waitingTitle' => 'Ожидание прав администратора',
			'dialogs.adminBgService.vpnNeedsAdmin.waitingMsg' => 'Hiddify ждёт, пока Вы разрешите режим VPN.',
			'dialogs.adminBgService.vpnNeedsAdmin.waitingWhere' => 'В открывшемся окне:',
			'dialogs.adminBgService.vpnNeedsAdmin.waitingWindows' => 'Нажмите «Да».',
			'dialogs.adminBgService.vpnNeedsAdmin.waitingMac' => 'Введите пароль от Mac и подтвердите.',
			'dialogs.adminBgService.vpnNeedsAdmin.waitingLinux' => 'Введите пароль и подтвердите.',
			'dialogs.adminBgService.vpnNeedsAdmin.back' => 'Назад',
			'dialogs.adminBgService.vpnNeedsAdmin.needsAdmin' => 'Нужны права администратора, один раз',
			'dialogs.adminBgService.vpnNeedsAdmin.needsAdminAppImage' => 'Нужны права администратора при каждом запуске',
			'dialogs.adminBgService.vpnNeedsAdmin.noAdmin' => 'Права администратора не нужны',
			'dialogs.adminBgService.vpnNeedsAdmin.someAppsExcept' => 'Telegram и несколько приложений не охвачены',
			'dialogs.adminBgService.vpnNeedsAdmin.useVpn' => 'Использовать режим VPN',
			'dialogs.adminBgService.vpnNeedsAdmin.useSystemProxy' => 'Использовать системный прокси',
			'dialogs.adminBgService.vpnNeedsAdmin.helpTooltip' => 'Что это?',
			'dialogs.adminBgService.vpnNeedsAdmin.helpWhatTitle' => 'Как это работает',
			'dialogs.adminBgService.vpnNeedsAdmin.helpProsTitle' => 'Плюсы',
			'dialogs.adminBgService.vpnNeedsAdmin.helpConsTitle' => 'Что учесть',
			'dialogs.adminBgService.vpnNeedsAdmin.helpVpn.what' => 'Hiddify добавляет на компьютер виртуальную сеть, и интернет-трафик каждого приложения идёт через неё сам: браузеры, Telegram, игры, обновления и всё остальное. Ничего не нужно настраивать в каждом приложении.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpVpn.pros.0' => 'Все приложения идут через Hiddify без настроек в каждом из них.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpVpn.pros.1' => 'Работают и приложения, которые игнорируют настройки прокси, например Telegram и игры.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpVpn.pros.2' => 'Запросы имён (DNS) тоже идут через Hiddify, поэтому открываются и сайты, заблокированные таким способом.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpVpn.cons.0' => 'В первый раз компьютер запросит права администратора, чтобы установить фоновую службу Hiddify. После этого подключение идёт без запросов.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpVpn.cons.1' => 'Отключите другие VPN-приложения, пока пользуетесь этим: два сразу мешают друг другу.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpSystemProxy.what' => 'Hiddify меняет настройку прокси на Вашем компьютере. Приложения, которые её учитывают, например веб-браузеры, отправляют трафик через Hiddify; остальные подключаются напрямую, как будто Hiddify выключен.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpSystemProxy.pros.0' => 'Права администратора не нужны.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpSystemProxy.pros.1' => 'Быстро включается и выключается, а при отключении Hiddify возвращает настройку на место.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpSystemProxy.pros.2' => 'Работает рядом с другими сетевыми инструментами на Вашем компьютере.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpSystemProxy.cons.0' => 'Приложения, которые игнорируют системный прокси, например Telegram, многие игры и некоторые средства обновления, не защищены.',
			'dialogs.adminBgService.vpnNeedsAdmin.helpSystemProxy.cons.1' => 'Если они перестанут работать, выберите режим VPN.',
			'dialogs.adminBgService.proxyNeedsAdmin.title' => 'Рекомендуются права администратора',
			'dialogs.adminBgService.proxyNeedsAdmin.msg' => 'Некоторые настройки этого профиля лучше работают с правами администратора. Можно запустить с правами администратора или продолжить без них и отключить эти настройки для этого подключения.',
			'dialogs.adminBgService.proxyNeedsAdmin.seeConfigs' => 'Показать конфигурации',
			'dialogs.adminBgService.proxyNeedsAdmin.hideConfigs' => 'Скрыть конфигурации',
			'dialogs.adminBgService.proxyNeedsAdmin.neverAskAgain' => 'Больше не спрашивать для этого профиля',
			'dialogs.adminBgService.proxyNeedsAdmin.runAsAdmin' => 'Запустить от имени администратора',
			'dialogs.adminBgService.proxyNeedsAdmin.continueWithoutAdmin' => 'Продолжить без прав администратора',
			'dialogs.adminBgService.proxyNeedsAdmin.elevationFailedTitle' => 'Не удалось получить права администратора',
			'dialogs.adminBgService.proxyNeedsAdmin.elevationFailedMsg' => 'Запрос прав администратора отклонён или завершился ошибкой. Попробуйте ещё раз или продолжите без прав администратора для этого подключения.',
			'dialogs.adminBgService.proxyNeedsAdmin.tryAgain' => 'Попробовать ещё раз',
			'dialogs.experimentalNotice.title' => 'Используются экспериментальные функции',
			'dialogs.experimentalNotice.msg' => 'Вы включили некоторые экспериментальные функции, которые могут повлиять на качество соединения и вызвать непредвиденные ошибки. Вы всегда можете изменить или сбросить эти параметры в Настройках.',
			'dialogs.experimentalNotice.disable' => 'Больше не показывать',
			'dialogs.noActiveProfile.title' => 'Выберите профиль',
			'dialogs.noActiveProfile.msg' => 'Начнем. Добавьте профиль подключения с данными Вашего VPN-сервера.\n\nЕще нет сервера? Не проблема. Руководство ниже покажет, как бесплатно его настроить.',
			'dialogs.noActiveProfile.helpBtn.label' => 'Покажите, как',
			'dialogs.noActiveProfile.helpBtn.url' => 'https://hiddify.com/manager/',
			'dialogs.unknownDomainsWarning.title' => 'Сначала проверьте эту ссылку',
			'dialogs.unknownDomainsWarning.cannotVerify' => 'Эта ссылка не проверена',
			'dialogs.unknownDomainsWarning.avoidIfUnsure' => 'Если Вы не уверены, не платите и не передавайте конфиденциальные данные',
			'dialogs.unknownDomainsWarning.ownResponsibility' => 'Вы продолжаете на свой страх и риск',
			'dialogs.unknownDomainsWarning.open' => 'Открыть',
			'dialogs.unknownDomainsWarning.openIn' => ({required Object seconds}) => 'Открыть (${seconds})',
			'dialogs.proxyInfo.fullTag' => 'Полный тег',
			'dialogs.proxyInfo.type' => 'Тип',
			'dialogs.proxyInfo.status' => 'Статус',
			'dialogs.proxyInfo.testTime' => 'Время теста',
			'dialogs.proxyInfo.testDelay' => 'Задержка теста',
			'dialogs.proxyInfo.isSelected' => 'Выбран',
			'dialogs.proxyInfo.isGroup' => 'Группа',
			'dialogs.proxyInfo.isSecure' => 'Защищено',
			'dialogs.proxyInfo.port' => 'Порт',
			'dialogs.proxyInfo.host' => 'Хост',
			'dialogs.proxyInfo.ip' => 'IP',
			'dialogs.proxyInfo.countryCode' => 'Код страны',
			'dialogs.proxyInfo.region' => 'Регион',
			'dialogs.proxyInfo.city' => 'Город',
			'dialogs.proxyInfo.asn' => 'ASN',
			'dialogs.proxyInfo.organization' => 'Организация',
			'dialogs.proxyInfo.location' => 'Местоположение',
			'dialogs.proxyInfo.postalCode' => 'Почтовый индекс',
			'dialogs.proxyInfo.download' => 'Получено',
			'dialogs.proxyInfo.upload' => 'Отправлено',
			'dialogs.proxyInfo.ping' => 'Пинг',
			'dialogs.proxyInfo.speed' => 'Скорость',
			'dialogs.proxyInfo.server' => 'Сервер',
			'dialogs.proxyInfo.country' => 'Страна',
			'dialogs.proxyInfo.tapToTest' => 'Нажмите для проверки',
			'dialogs.proxyInfo.error' => 'Почему не удалось',
			'dialogs.proxyInfo.realityRejected' => 'Сервер не принял приложение: скорее всего, ссылка устарела (изменились ключ, short id или имя сервера). Получите ссылку заново у провайдера и проверьте, что дата и время на устройстве верны.',
			'dialogs.proxyInfo.keepLoaded' => 'Закрепить прокси',
			'dialogs.proxyInfo.keepLoadedBody' => 'Он остаётся загруженным и проверенным наряду с самыми быстрыми, каким бы ни был его пинг.',
			'dialogs.windowClosing.askEachTime' => 'Спрашивать каждый раз',
			'dialogs.windowClosing.alertMessage' => 'Скрыть или выйти из приложения?',
			'dialogs.windowClosing.remember' => 'Запомнить мой выбор',
			'dialogs.qrCode.copyFullLink' => 'Копировать полную ссылку',
			'dialogs.qrCode.copied' => 'Скопировано',
			'dialogs.qrCode.lanLine' => 'SOCKS5 · только в этой сети',
			'dialogs.qrCode.noLocalNetwork' => 'Локальная сеть не найдена',
			'dialogs.qrCode.ip' => 'IP',
			'dialogs.qrCode.port' => 'Порт',
			'dialogs.qrCode.username' => 'Имя пользователя',
			'dialogs.qrCode.password' => 'Пароль',
			'dialogs.qrCode.showPassword' => 'Показать пароль',
			'dialogs.qrCode.hidePassword' => 'Скрыть пароль',
			'dialogs.qrScanner.notFound' => 'На этом изображении нет QR-кода',
			'dialogs.crashReport.recommended' => 'Рекомендуется',
			'dialogs.crashReport.email' => 'Почта',
			'dialogs.crashReport.localOnly' => 'Только локально',
			'dialogs.crashReport.localOnlyMsg' => 'Ничего не отправляется: сохраните, посмотрите или отправьте сами позже.',
			'dialogs.crashReport.scrubSecrets' => 'Удаляем IP, домены и ключи',
			'dialogs.crashReport.encryptingLogs' => 'Шифруем логи',
			'dialogs.crashReport.notEncrypted' => 'Логи не зашифрованы',
			'dialogs.crashReport.title' => 'В прошлый раз Hiddify вылетел',
			'dialogs.crashReport.msg' => 'Отправить отчёт разработчикам, чтобы это исправили? Версия приложения, Ваша система и настройки без паролей остаются читаемыми. Детали сбоя, логи и Ваша конфигурация, из которой удалены серверы, ключи и пароли, зашифрованы, поэтому открыть их может только команда Hiddify.',
			'dialogs.crashReport.sendHiddify' => 'Отправить в Hiddify',
			'dialogs.crashReport.sendHiddifyMsg' => 'Приложение само отправит отчёт',
			'dialogs.crashReport.sent' => 'Отчёт отправлен. Спасибо!',
			'dialogs.crashReport.sendFailed' => 'Не удалось отправить отчёт. Попробуйте отправить его по Email или в Telegram.',
			'dialogs.crashReport.subject' => 'Отчёт о сбое Hiddify',
			'dialogs.crashReport.problemTitle' => 'Сообщить о проблеме',
			'dialogs.crashReport.problemMsg' => 'Расскажите разработчикам, что пошло не так. Версия приложения, Ваша система и настройки без паролей остаются читаемыми. Логи, состояние приложения и подключения, а также Ваша конфигурация, из которой удалены серверы, ключи и пароли, зашифрованы, поэтому открыть их может только команда Hiddify.',
			'dialogs.crashReport.description' => 'Что произошло? (необязательно)',
			'dialogs.crashReport.descriptionHint' => 'Что Вы сделали, чего ожидали, что увидели вместо этого',
			'dialogs.crashReport.problemSubject' => 'Отчёт о проблеме Hiddify',
			'dialogs.crashReport.back' => 'Назад',
			'dialogs.crashReport.chooseHow' => 'Как Вы хотите отправить его?',
			'dialogs.crashReport.steps.preparing' => 'Сбор логов и настроек…',
			'dialogs.crashReport.steps.prepareFailed' => 'Не удалось подготовить отчёт. Вернитесь назад и попробуйте снова.',
			'dialogs.crashReport.steps.uploading' => 'Загрузка…',
			'dialogs.crashReport.steps.save' => 'Сохранить отчёт',
			'dialogs.crashReport.steps.saveDesktopMsg' => 'Выберите, где его сохранить',
			'dialogs.crashReport.steps.saveMobileMsg' => 'В меню выберите «Сохранить в Файлы» или «Загрузки»',
			'dialogs.crashReport.steps.openBot' => 'Откройте бота поддержки и нажмите «Start»',
			'dialogs.crashReport.steps.openBotButton' => 'Открыть бота',
			'dialogs.crashReport.steps.openMail' => 'Откройте почтовое приложение',
			'dialogs.crashReport.steps.openMailMsg' => ({required Object address}) => 'Новое письмо на ${address} с заполненной темой',
			'dialogs.crashReport.steps.openMailButton' => 'Открыть почту',
			'dialogs.crashReport.steps.attachSend' => 'Прикрепите отчёт к новому письму и отправьте его',
			'dialogs.crashReport.steps.openGithub' => 'Открыть новый тикет о проблеме на GitHub',
			'dialogs.crashReport.steps.openGithubMsg' => 'Войдите в GitHub. Ваше описание, платформа, версия и система уже заполнены.',
			'dialogs.crashReport.steps.openGithubButton' => 'Открыть GitHub',
			'dialogs.crashReport.steps.dropInIssue' => 'Прикрепите отчёт и нажмите «Create»',
			'dialogs.crashReport.steps.telegramPrivate' => 'Приватно: отчёт видит только команда поддержки Hiddify.',
			'dialogs.crashReport.steps.emailPrivate' => 'Приватно: отчёт читает только команда Hiddify.',
			'dialogs.crashReport.steps.attachInChat' => 'Прикрепите отчёт в чате с ботом и отправьте его',
			'dialogs.crashReport.steps.attachHow' => 'Перетащите файл или используйте скрепку',
			'dialogs.crashReport.steps.dropInIssueHow' => 'Перетащите файл в «Additional Context» или нажмите на полосу под этим полем',
			'dialogs.crashReport.steps.ready' => 'Отчёт готов',
			'dialogs.crashReport.steps.saveUnencryptedCopy' => 'Сохранить незашифрованную копию',
			'dialogs.crashReport.trace.offerTitle' => 'Поймать проблему с поличным',
			'dialogs.crashReport.trace.offerMsg' => 'Включите подробные логи, повторите проблему ещё раз и отправьте отчёт. Так мы найдём причину гораздо быстрее.',
			'dialogs.crashReport.trace.step1' => ({required Object minutes}) => 'Подробные логи включатся на ${minutes} минут',
			'dialogs.crashReport.trace.step1Msg' => 'Потом они выключатся сами',
			'dialogs.crashReport.trace.step2' => 'Подключитесь снова и повторите проблему',
			'dialogs.crashReport.trace.step2Msg' => 'Сделайте в точности то же, что и в тот раз',
			'dialogs.crashReport.trace.step2Connected' => 'Hiddify сам переподключится, чтобы начать запись. Теперь повторите то, что не работало.',
			'dialogs.crashReport.trace.step3' => 'Вернитесь сюда и отправьте отчёт',
			'dialogs.crashReport.trace.step3Msg' => 'Снова откройте «Сообщить о проблеме» и опишите, что Вы увидели',
			'dialogs.crashReport.trace.privacy' => ({required Object minutes}) => 'IP, домены и ключи удаляются до того, как что-либо покинет Ваше устройство. Через ${minutes} минут логи вернутся в обычный режим.',
			'dialogs.crashReport.trace.start' => 'Включить подробные логи',
			'dialogs.crashReport.trace.skip' => 'Пропустить',
			'dialogs.crashReport.trace.gotIt' => 'Понятно',
			'dialogs.crashReport.trace.connect' => 'Подключить',
			'dialogs.crashReport.trace.onTitle' => 'Подробные логи включены',
			'dialogs.crashReport.trace.onMsg' => 'Повторите проблему. Вернитесь сюда, когда увидите её.',
			'dialogs.crashReport.trace.bannerTitle' => ({required Object time}) => 'Подробные логи · осталось ${time}',
			'dialogs.crashReport.trace.bannerMsg' => 'Опишите, что произошло, и нажмите «Продолжить»',
			'dialogs.crashReport.trace.stop' => 'Остановить',
			'dialogs.crashReport.trace.ended' => 'Подробные логи выключены. Отправьте отчёт через «Сообщить о проблеме».',
			'dialogs.keepTop.title' => 'Большая подписка',
			'dialogs.keepTop.subtitle' => ({required Object count}) => 'Прокси: ${count} · если запускать все, расходуются батарея, трафик и память',
			'dialogs.keepTop.hint' => 'Включить их все снова можно в любой момент, в конце списка прокси.',
			'dialogs.keepTop.keeping' => ({required Object keep}) => 'Работают ${keep} самых быстрых, остальные на паузе',
			'dialogs.keepTop.all' => ({required Object count}) => 'Работают все ${count}',
			'dialogs.keepTop.keep' => ({required Object keep}) => 'Оставить ${keep} самых быстрых',
			'dialogs.keepTop.useAll' => ({required Object count}) => 'Использовать все ${count}',
			'dialogs.keepTop.howMany' => 'Сколько оставить',
			'dialogs.keepTop.pickByHand' => 'Выбрать прокси самому',
			'dialogs.keepTop.region' => 'Регион',
			'dialogs.keepTop.anyRegion' => 'Любой регион',
			'dialogs.keepTop.keepAnswering' => 'Оставить рабочие',
			'dialogs.keepTop.keepingAnswering' => 'Работают только рабочие',
			'dialogs.keepTop.answering' => 'Рабочие',
			'dialogs.keepTop.everyOne' => 'Все',
			'dialogs.keepTop.quick' => 'Быстрый тест',
			'dialogs.keepTop.quickHint' => 'Останавливается, как только найдены самые быстрые',
			'dialogs.keepTop.quickHelp' => 'Что это делает?',
			'dialogs.keepTop.quickFirst' => 'Сначала проверяются самые быстрые с прошлого раза',
			'dialogs.keepTop.quickStop' => 'Проверка останавливается, когда остальные раньше были медленнее',
			'dialogs.keepTop.quickNew' => 'Новые прокси и те, которые не проверялись сутки, проверяются всегда',
			'dialogs.keepTags.title' => 'Выбор прокси',
			'dialogs.keepTags.hint' => 'Только они работают при каждом подключении.',
			'dialogs.keepTags.search' => 'Поиск',
			'dialogs.keepTags.all' => 'Выбрать все',
			'dialogs.keepTags.none' => 'Очистить',
			'dialogs.keepTags.run' => ({required Object n}) => 'Использовать эти (${n})',
			'dialogs.keepTags.sort' => 'Сортировка',
			'dialogs.keepTags.sortProfile' => 'Порядок профиля',
			'dialogs.keepTags.sortPing' => 'Пинг',
			'dialogs.keepTags.sortDownload' => 'Загрузка',
			'dialogs.keepTags.sortUpload' => 'Отдача',
			'dialogs.keepTags.selectFastest' => ({required Object n}) => '${n} самых быстрых',
			'dialogs.keepTags.statusChosen' => 'Выбранные',
			'dialogs.keepTags.statusAnswering' => 'Отвечают',
			'dialogs.keepTags.statusPaused' => 'Спят',
			'dialogs.keepTags.paused' => ({required Object n}) => '${n} прокси спят: у них нет пинга, и их нельзя проверить, пока они не проснутся.',
			'dialogs.keepTags.wake' => 'Разбудить все для теста',
			'dialogs.keepTags.offline' => 'Подключитесь, чтобы увидеть пинг и проверить их.',
			'dialogs.keepTags.offlineTitle' => 'Нет подключения',
			'dialogs.keepTags.shown' => ({required Object n}) => 'Показано: ${n}',
			'dialogs.keepTags.noMatch' => 'Нет подходящих прокси',
			'dialogs.keepTags.chosenHint' => 'Нажмите на прокси выше, чтобы выбрать его',
			'dialogs.keepTags.allShown' => 'Все они в списке выше',
			'dialogs.keepTags.notShown' => 'Не показаны:',
			'dialogs.keepTags.protocol' => 'Протокол',
			'dialogs.keepTags.country' => 'Страна',
			'dialogs.keepTags.anyProtocol' => 'Любой протокол',
			'dialogs.keepTags.anyCountry' => 'Любая страна',
			'dialogs.keepTags.otherCountries' => 'Другие',
			'dialogs.localProxy.steps.0' => 'Откройте настройки прокси в приложении',
			'dialogs.localProxy.steps.1' => 'Выберите SOCKS5 или HTTP',
			'dialogs.localProxy.steps.2' => 'Введите значения ниже · нажмите, чтобы скопировать',
			'dialogs.localProxy.steps.3' => 'Не отключайте Hiddify',
			'dialogs.localProxy.hint' => 'Режим прокси · как пользоваться',
			'dialogs.localProxy.setPassword' => 'Задать пароль',
			'dialogs.localProxy.removePassword' => 'Убрать пароль',
			'dialogs.localProxy.manual' => 'Вручную',
			'dialogs.localProxy.dontShowAgain' => 'Больше не показывать',
			'dialogs.localProxy.thisDevice' => 'Это устройство',
			'dialogs.localProxy.otherDevices' => 'Другие устройства',
			'dialogs.localProxy.server' => 'Сервер',
			'dialogs.localProxy.noPassword' => 'Пароль не задан',
			'dialogs.localProxy.turnOnSharing' => 'Включить общий доступ',
			'dialogs.localProxy.copyLink' => 'Копировать ссылку',
			'dialogs.localProxy.telegramLink' => 'Ссылка для Telegram',
			'dialogs.localProxy.fullLink' => 'Полная ссылка',
			'dialogs.localProxy.portRange' => 'Укажите порт от 1024 до 65535',
			'dialogs.localProxy.passwordTooShort' => 'Не меньше 4 символов',
			'dialogs.localProxy.edit' => 'Изменить',
			'dialogs.dbNewerThanApp.title' => 'Сохранённые данные из более новой версии',
			'dialogs.dbNewerThanApp.msg' => 'Ваши профили и настройки сохранены более новой версией Hiddify, и эта старая версия не может их прочитать. Установите последнюю версию, чтобы сохранить их, или удалите их, чтобы использовать эту версию.',
			'dialogs.dbNewerThanApp.deleteData' => 'Стереть данные',
			'dialogs.dbNewerThanApp.deleteConfirm' => 'Сохранённые данные будут стёрты. Ваши подписки и локальные профили по возможности добавятся снова; всё остальное, сохранённое более новой версией, будет потеряно.',
			'dialogs.dbNewerThanApp.downloadLatest' => 'Скачать последнюю версию',
			'dialogs.dbBroken.title' => 'Не удаётся открыть сохранённые данные',
			'dialogs.dbBroken.msg' => 'Hiddify не смог открыть сохранённые профили. Сотрите сохранённые данные, чтобы начать заново: Ваши подписки и локальные профили по возможности добавятся снова, а настройки сохранятся.',
			'dialogs.dbBroken.wipeData' => 'Стереть данные',
			'dialogs.dbBroken.wipeConfirm' => 'Сохранённые данные будут стёрты, и Hiddify начнёт заново. Профили, которые ещё можно прочитать, добавятся снова; остальные восстановить нельзя.',
			'dialogs.dbBroken.copyError' => 'Копировать ошибку',
			'dialogs.telegramChannel.title' => 'Hiddify в Telegram',
			'dialogs.telegramChannel.msg' => 'Подпишитесь на официальный канал Hiddify: новости, новые версии и советы, как оставаться на связи.',
			'dialogs.telegramChannel.join' => 'Подписаться',
			'connection.tapToConnect' => 'Нажмите для подключения',
			'connection.connect' => 'Подключить',
			'connection.connecting' => 'Подключение…',
			'connection.waiting' => 'В поисках свободы…',
			'connection.noAvailableProxies' => 'Сбой подключения',
			'connection.hotReloading' => 'Применение изменений…',
			'connection.connected' => 'Подключено',
			'connection.disconnect' => 'Отключить',
			'connection.disconnecting' => 'Отключение…',
			'connection.failed' => 'Не удалось подключиться',
			'connection.slow' => 'Это занимает больше времени, чем обычно…',
			'connection.tapToRetry' => 'Нажмите, чтобы повторить',
			'connection.errorDetails' => 'Подробности ошибки',
			'connection.reconnect' => 'Переподключить',
			'connection.reconnectMsg' => 'Переподключение для применения изменений…',
			'connection.health.title' => 'Проверка подключения',
			'connection.health.allGood' => 'Трафик проходит',
			'connection.health.pickDead' => 'Выбранный прокси не отвечает',
			'connection.health.hopPending' => ({required Object chain}) => '${chain}: подключение…',
			'connection.health.hopFailed' => ({required Object chain}) => '${chain}: не удалось подключиться',
			'connection.health.coreTesting' => 'Проверка серверов…',
			'connection.health.coreNone' => 'Ни один сервер не отвечает',
			'connection.health.fastest' => 'Самый быстрый сервер',
			'connection.health.yourServer' => 'Выбранный прокси',
			'connection.health.notResponding' => 'Не отвечает',
			'connection.health.testing' => 'Проверка…',
			'connection.health.useFastest' => 'Переключиться на самый быстрый',
			'connection.health.hopReady' => 'Подключено',
			'connection.health.hopConnecting' => 'Подключение…',
			'connection.health.hopBroken' => 'Не удалось подключиться',
			'connection.health.hopNoReply' => 'Подключено, но не отвечает',
			'connection.health.hopBlocked' => 'Ждёт ответа выбранного прокси',
			'connection.health.retry' => 'Проверить снова',
			'connection.health.change' => 'Изменить',
			'connection.health.turnOff' => 'Выключить',
			'errors.unexpected' => 'Непредвиденная ошибка',
			'errors.connection.unexpected' => 'Непредвиденная ошибка подключения',
			'errors.connection.timeout' => 'Тайм-аут подключения',
			'errors.connection.badResponse' => 'Неверный ответ сервера',
			'errors.connection.connectionError' => 'Ошибка подключения',
			'errors.connection.badCertificate' => 'Недействительный сертификат',
			'errors.profiles.unexpected' => 'Непредвиденная ошибка',
			'errors.profiles.notFound' => 'Профиль не найден',
			'errors.profiles.invalidConfig' => 'Неверная конфигурация',
			'errors.profiles.invalidUrl' => 'Неверный URL',
			'errors.profiles.canceledByUser' => 'Отменено пользователем',
			'errors.profiles.content.empty.title' => 'Подписка пуста',
			'errors.profiles.content.empty.why' => 'Сервер VPN-провайдера ничего не прислал по этой ссылке.',
			'errors.profiles.content.html.title' => 'Ссылка открыла веб-страницу',
			'errors.profiles.content.html.why' => 'Сервер VPN-провайдера прислал веб-страницу, а не подписку. Возможно, ссылка неверна или страница просит войти в аккаунт.',
			'errors.profiles.content.unreadable.title' => 'В подписке не найдено серверов',
			'errors.profiles.content.unreadable.why' => 'Hiddify не удалось прочитать ни одного сервера в полученных данных.',
			'errors.profiles.content.tips.0' => 'Получите ссылку у VPN-провайдера заново и скопируйте её целиком',
			'errors.profiles.content.tips.1' => 'Возможно, ссылка предназначена для другого приложения: попросите у VPN-провайдера ссылку для Hiddify',
			'errors.profiles.content.received' => 'Полученные данные',
			'errors.profiles.content.headers' => 'Заголовки',
			'errors.profiles.content.body' => 'Содержимое',
			'errors.profiles.content.noHeaders' => 'Заголовков нет: содержимое вставлено или открыто из файла',
			'errors.profiles.content.truncated' => ({required Object shown, required Object total}) => 'Первые ${shown} из ${total} байт',
			'errors.profiles.content.copy' => 'Скопировать полученные данные',
			'errors.profiles.content.reason' => 'Причина',
			'errors.download.details' => 'Подробности',
			'errors.download.errorCode' => 'Код ошибки',
			'errors.download.technicalDetails' => 'Технические подробности',
			'errors.download.whatToTry' => 'Что можно попробовать',
			'errors.download.copyDetails' => 'Скопировать подробности',
			'errors.download.side.provider' => 'Сервер VPN-провайдера',
			'errors.download.side.subscription' => 'Ваша подписка',
			'errors.download.side.network' => 'Ваше соединение',
			'errors.download.side.unknown' => 'Причина неизвестна',
			'errors.download.path.title' => 'Где остановилось',
			'errors.download.path.device' => 'Ваше устройство',
			'errors.download.path.internet' => 'Интернет',
			'errors.download.path.provider' => 'VPN-провайдер',
			'errors.download.serverError.title' => 'У сервера VPN-провайдера проблема',
			_ => null,
		} ?? switch (path) {
			'errors.download.serverError.why' => ({required Object code}) => 'Сервер Вашего VPN-провайдера ответил ошибкой (код ${code}). С Вашим устройством и приложением всё в порядке.',
			'errors.download.serverError.tips.0' => 'Повторите попытку через несколько минут',
			'errors.download.serverError.tips.1' => 'Если это повторяется, обратитесь к своему VPN-провайдеру',
			'errors.download.notFound.title' => 'Подписка не найдена',
			'errors.download.notFound.why' => 'По этой ссылке нет подписки.',
			'errors.download.notFound.tips.0' => 'Проверьте, что Вы скопировали ссылку целиком',
			'errors.download.notFound.tips.1' => 'Попросите у VPN-провайдера новую ссылку: возможно, подписку удалили',
			'errors.download.denied.title' => 'VPN-провайдер отклонил эту ссылку',
			'errors.download.denied.why' => 'Сервер VPN-провайдера не принял эту подписку.',
			'errors.download.denied.tips.0' => 'Возможно, подписка истекла, отключена или в ней закончился трафик',
			'errors.download.denied.tips.1' => 'Обратитесь к VPN-провайдеру, чтобы проверить или продлить её',
			'errors.download.tooManyRequests.title' => 'Слишком много попыток',
			'errors.download.tooManyRequests.why' => 'Сервер VPN-провайдера получает от Вас слишком много запросов.',
			'errors.download.tooManyRequests.tips.0' => 'Подождите несколько минут и повторите попытку',
			'errors.download.badStatus.title' => 'Сервер ответил ошибкой',
			'errors.download.badStatus.why' => ({required Object code}) => 'Сервер VPN-провайдера ответил неожиданной ошибкой (код ${code}).',
			'errors.download.badStatus.tips.0' => 'Проверьте ссылку',
			'errors.download.badStatus.tips.1' => 'Обратитесь к своему VPN-провайдеру',
			'errors.download.tooLarge.title' => 'Подписка слишком большая',
			'errors.download.tooLarge.why' => 'Сервер прислал больше данных, чем приложение может прочитать.',
			'errors.download.tooLarge.tips.0' => 'Убедитесь, что это ссылка на подписку',
			'errors.download.tooLarge.tips.1' => 'Свяжитесь с вашим VPN-провайдером',
			'errors.download.noInternet.title' => 'Нет подключения к интернету',
			'errors.download.noInternet.why' => 'Ваше устройство не подключено к интернету.',
			'errors.download.noInternet.tips.0' => 'Проверьте Wi-Fi или мобильный интернет',
			'errors.download.noInternet.tips.1' => 'Убедитесь, что режим полёта выключен',
			'errors.download.dns.title' => 'Адрес сервера не найден',
			'errors.download.dns.why' => 'Не удалось найти имя сервера.',
			'errors.download.dns.tips.0' => 'Проверьте ссылку на опечатки',
			'errors.download.dns.tips.1' => 'Ваша сеть может блокировать этот адрес: попробуйте другую сеть, например мобильный интернет вместо Wi-Fi',
			'errors.download.dns.tips.2' => 'Попросите у вашего VPN-провайдера другую ссылку',
			'errors.download.certificate.title' => 'Сертификат сервера не заслуживает доверия',
			'errors.download.certificate.why' => 'Сертификат безопасности сервера недействителен, или что-то в вашей сети перехватывает соединение.',
			'errors.download.certificate.tips.0' => 'Проверьте, что на устройстве верные дата и время',
			'errors.download.certificate.tips.1' => 'Попробуйте другую сеть',
			'errors.download.certificate.tips.2' => 'Свяжитесь с вашим VPN-провайдером',
			'errors.download.reset.title' => 'Соединение разорвано: возможна блокировка',
			'errors.download.reset.why' => 'Соединение с сервером было разорвано при установке. Обычно это значит, что ваша сеть или интернет-провайдер блокирует этот сервер.',
			'errors.download.reset.tips.0' => 'Ваша сеть может блокировать этот адрес: попробуйте другую сеть, например мобильный интернет вместо Wi-Fi',
			'errors.download.reset.tips.1' => 'Попросите у вашего VPN-провайдера другую ссылку',
			'errors.download.tls.title' => 'Не удалось установить защищённое соединение',
			'errors.download.tls.why' => 'Не удалось установить защищённое соединение с сервером. Возможно, ваша сеть его блокирует.',
			'errors.download.tls.tips.0' => 'Попробуйте другую сеть',
			'errors.download.tls.tips.1' => 'Попросите у вашего VPN-провайдера другую ссылку',
			'errors.download.refused.title' => 'Сервер отклонил соединение',
			'errors.download.refused.why' => 'Сервер не принимает соединения. Возможно, он не работает или ссылка неверна.',
			'errors.download.refused.tips.0' => 'Повторите попытку позже',
			'errors.download.refused.tips.1' => 'Проверьте ссылку',
			'errors.download.refused.tips.2' => 'Свяжитесь с вашим VPN-провайдером',
			'errors.download.timeout.title' => 'Сервер не ответил',
			'errors.download.timeout.why' => 'Сервер не ответил вовремя. Возможно, он не работает или ваша сеть его блокирует.',
			'errors.download.timeout.tips.0' => 'Повторите попытку',
			'errors.download.timeout.tips.1' => 'Ваша сеть может блокировать этот адрес: попробуйте другую сеть, например мобильный интернет вместо Wi-Fi',
			'errors.download.timeout.tips.2' => 'Свяжитесь с вашим VPN-провайдером',
			'errors.download.unknown.title' => 'Не удалось загрузить подписку',
			'errors.download.unknown.why' => 'Что-то пошло не так при загрузке подписки.',
			'errors.download.unknown.tips.0' => 'Проверьте подключение к интернету и ссылку, затем повторите попытку',
			'errors.download.unknown.tips.1' => 'Если не получается, скопируйте подробности и отправьте их вашему VPN-провайдеру',
			'errors.connectivity.unexpected' => 'Непредвиденный сбой',
			'errors.connectivity.missingVpnPermission' => 'Отсутствует разрешение на VPN',
			'errors.connectivity.missingNotificationPermission' => 'Отсутствует разрешение на уведомления',
			'errors.connectivity.core' => 'Ошибка ядра',
			'errors.singbox.serviceNotRunning' => 'Служба не запущена',
			'errors.singbox.missingPrivilege' => 'Отсутствуют права',
			'errors.singbox.missingPrivilegeMsg' => 'Режим VPN не может запуститься. Перезапустите приложение от имени администратора или измените режим службы.',
			'errors.singbox.tunAddressInUse' => 'Другой VPN активен',
			'errors.singbox.tunAddressInUseMsg' => 'Режим VPN не может запуститься. Отключите другой VPN или измените режим службы.',
			'errors.singbox.invalidConfigOptions' => 'Неверные параметры конфигурации',
			'errors.singbox.invalidConfig' => 'Неверная конфигурация',
			'errors.singbox.missingConfig' => 'Конфигурация этого профиля отсутствует. Обновите профиль или добавьте его снова.',
			'errors.warp.missingLicense' => 'Отсутствует лицензия WARP',
			'errors.warp.missingLicenseMsg' => 'Этот профиль использует WARP. Примите лицензию WARP, чтобы продолжить.',
			'errors.psiphon.missingLicense' => 'Требуется лицензия Psiphon',
			'errors.psiphon.missingLicenseMsg' => 'Этот профиль использует Psiphon. Примите лицензию Psiphon, чтобы продолжить.',
			_ => null,
		};
	}
}

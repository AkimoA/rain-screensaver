//
//  RainOptions.swift
//  rain
//
//  User options (stored with ScreenSaverDefaults) and the Options sheet.
//
//  Strings are translated in code rather than in a string catalog: the saver
//  runs inside Apple's legacyScreenSaver host, and a built-in table is the most
//  dependable way to follow the user's language there.
//

import AppKit
import ScreenSaver
import os

enum RainOptions {
    private static let showClockKey = "ShowClock"
    private static let sceneKey = "Scene"
    private static let heavyRainKey = "HeavyRain"

    private static var defaults: ScreenSaverDefaults? {
        let id = Bundle(for: RainView.self).bundleIdentifier ?? "Rain"
        let d = ScreenSaverDefaults(forModuleWithName: id)
        d?.register(defaults: [showClockKey: false, sceneKey: RainScene.street.rawValue, heavyRainKey: false])
        return d
    }

    static var showClock: Bool {
        get { defaults?.bool(forKey: showClockKey) ?? false }
        set {
            guard let d = defaults else { return }
            d.set(newValue, forKey: showClockKey)
            d.synchronize()
        }
    }

    static var heavyRain: Bool {
        get { defaults?.bool(forKey: heavyRainKey) ?? false }
        set {
            guard let d = defaults else { return }
            d.set(newValue, forKey: heavyRainKey)
            d.synchronize()
        }
    }

    static var scene: RainScene {
        get { RainScene(rawValue: defaults?.string(forKey: sceneKey) ?? "") ?? .street }
        set {
            guard let d = defaults else { return }
            d.set(newValue.rawValue, forKey: sceneKey)
            d.synchronize()
        }
    }
}

// MARK: - Localisation

enum RainStrings {
    /// [language: (show clock, done, scene, heavy rain)] — every language macOS can be set to.
    private static let table: [String: (String, String, String, String)] = [
        "en": ("Show clock", "Done", "Scene", "Heavy rain"),
        "ar": ("إظهار الساعة", "تم", "المشهد", "مطر غزير"),
        "bg": ("Показвай часовник", "Готово", "Сцена", "Силен дъжд"),
        "bn": ("ঘড়ি দেখান", "সম্পন্ন", "দৃশ্য", "ভারী বৃষ্টি"),
        "ca": ("Mostra el rellotge", "Fet", "Escena", "Pluja intensa"),
        "cs": ("Zobrazovat hodiny", "Hotovo", "Scéna", "Silný déšť"),
        "da": ("Vis ur", "Færdig", "Scene", "Kraftig regn"),
        "de": ("Uhr anzeigen", "Fertig", "Szene", "Starker Regen"),
        "el": ("Εμφάνιση ρολογιού", "Τέλος", "Σκηνή", "Έντονη βροχή"),
        "es": ("Mostrar reloj", "OK", "Escena", "Lluvia intensa"),
        "et": ("Kuva kell", "Valmis", "Stseen", "Tugev vihm"),
        "fi": ("Näytä kello", "Valmis", "Näkymä", "Rankkasade"),
        "fr": ("Afficher l’horloge", "OK", "Scène", "Pluie intense"),
        "gu": ("ઘડિયાળ બતાવો", "થઈ ગયું", "દૃશ્ય", "ભારે વરસાદ"),
        "he": ("הצגת שעון", "סיום", "סצנה", "גשם כבד"),
        "hi": ("घड़ी दिखाएँ", "पूर्ण", "दृश्य", "तेज़ बारिश"),
        "hr": ("Prikaži sat", "Gotovo", "Scena", "Jaka kiša"),
        "hu": ("Óra megjelenítése", "Kész", "Jelenet", "Erős eső"),
        "id": ("Tampilkan jam", "Selesai", "Adegan", "Hujan lebat"),
        "it": ("Mostra orologio", "Fine", "Scena", "Pioggia intensa"),
        "ja": ("時計を表示", "完了", "シーン", "強い雨"),
        "kk": ("Сағатты көрсету", "Дайын", "Көрініс", "Нөсер жаңбыр"),
        "kn": ("ಗಡಿಯಾರ ತೋರಿಸಿ", "ಮುಗಿದಿದೆ", "ದೃಶ್ಯ", "ಭಾರೀ ಮಳೆ"),
        "ko": ("시계 표시", "완료", "장면", "강한 비"),
        "lt": ("Rodyti laikrodį", "Atlikta", "Scena", "Smarkus lietus"),
        "lv": ("Rādīt pulksteni", "Gatavs", "Aina", "Stiprs lietus"),
        "ml": ("ക്ലോക്ക് കാണിക്കുക", "പൂർത്തിയായി", "ദൃശ്യം", "കനത്ത മഴ"),
        "mr": ("घड्याळ दाखवा", "पूर्ण झाले", "दृश्य", "मुसळधार पाऊस"),
        "ms": ("Tunjukkan jam", "Selesai", "Adegan", "Hujan lebat"),
        "nb": ("Vis klokke", "Ferdig", "Scene", "Kraftig regn"),
        "nl": ("Toon klok", "Gereed", "Scène", "Hevige regen"),
        "or": ("ଘଣ୍ଟା ଦେଖାନ୍ତୁ", "ହୋଇଗଲା", "ଦୃଶ୍ୟ", "ପ୍ରବଳ ବର୍ଷା"),
        "pa": ("ਘੜੀ ਦਿਖਾਓ", "ਹੋ ਗਿਆ", "ਦ੍ਰਿਸ਼", "ਭਾਰੀ ਮੀਂਹ"),
        "pl": ("Wyświetlaj zegar", "Gotowe", "Scena", "Intensywny deszcz"),
        "pt": ("Mostrar relógio", "OK", "Cena", "Chuva intensa"),
        "ro": ("Afișează ceasul", "Gata", "Scenă", "Ploaie torențială"),
        "ru": ("Показывать часы", "Готово", "Сцена", "Сильный дождь"),
        "sk": ("Zobrazovať hodiny", "Hotovo", "Scéna", "Silný dážď"),
        "sl": ("Prikaži uro", "Končano", "Prizor", "Močan dež"),
        "sr": ("Прикажи сат", "Готово", "Сцена", "Јака киша"),
        "sv": ("Visa klocka", "Klar", "Scen", "Kraftigt regn"),
        "ta": ("கடிகாரத்தைக் காட்டு", "முடிந்தது", "காட்சி", "கனமழை"),
        "te": ("గడియారం చూపించు", "పూర్తయింది", "దృశ్యం", "భారీ వర్షం"),
        "th": ("แสดงนาฬิกา", "เสร็จสิ้น", "ฉาก", "ฝนตกหนัก"),
        "tr": ("Saati göster", "Bitti", "Sahne", "Şiddetli yağmur"),
        "uk": ("Показувати годинник", "Готово", "Сцена", "Сильний дощ"),
        "ur": ("گھڑی دکھائیں", "ہو گیا", "منظر", "تیز بارش"),
        "vi": ("Hiển thị đồng hồ", "Xong", "Cảnh", "Mưa lớn"),
        "zh-Hans": ("显示时钟", "完成", "场景", "大雨"),
        "zh-Hant": ("顯示時鐘", "完成", "場景", "大雨"),
    ]

    private static var entry: (String, String, String, String) {
        for id in Locale.preferredLanguages {
            let locale = Locale(identifier: id)
            let language = locale.language.languageCode?.identifier ?? id
            if language == "zh" {
                let script = locale.language.script?.identifier
                let region = locale.region?.identifier
                let traditional = script == "Hant" || (script == nil && ["TW", "HK", "MO"].contains(region ?? ""))
                return table[traditional ? "zh-Hant" : "zh-Hans"]!
            }
            if language == "no" || language == "nn" { return table["nb"]! }
            if let e = table[language] { return e }
        }
        return table["en"]!
    }

    /// [language: (Street, River, Skyscrapers, Landing, Airport)] — "Tokyo" stays the same everywhere.
    private static let sceneNames: [String: (String, String, String, String, String)] = [
        "ar": ("الشارع", "النهر", "ناطحات السحاب", "الهبوط", "المطار"),
        "bg": ("Улица", "Река", "Небостъргачи", "Кацане", "Летище"),
        "bn": ("রাস্তা", "নদী", "গগনচুম্বী", "অবতরণ", "বিমানবন্দর"),
        "ca": ("Carrer", "Riu", "Gratacels", "Aterratge", "Aeroport"),
        "cs": ("Ulice", "Řeka", "Mrakodrapy", "Přistání", "Letiště"),
        "da": ("Gade", "Flod", "Skyskrabere", "Landing", "Lufthavn"),
        "de": ("Straße", "Fluss", "Wolkenkratzer", "Landung", "Flughafen"),
        "el": ("Δρόμος", "Ποτάμι", "Ουρανοξύστες", "Προσγείωση", "Αεροδρόμιο"),
        "en": ("Street", "River", "Skyscrapers", "Landing", "Airport"),
        "es": ("Calle", "Río", "Rascacielos", "Aterrizaje", "Aeropuerto"),
        "et": ("Tänav", "Jõgi", "Pilvelõhkujad", "Maandumine", "Lennujaam"),
        "fi": ("Katu", "Joki", "Pilvenpiirtäjät", "Laskeutuminen", "Lentokenttä"),
        "fr": ("Rue", "Rivière", "Gratte-ciel", "Atterrissage", "Aéroport"),
        "gu": ("શેરી", "નદી", "ગગનચુંબી ઇમારતો", "ઉતરાણ", "હવાઈ મથક"),
        "he": ("רחוב", "נהר", "גורדי שחקים", "נחיתה", "שדה תעופה"),
        "hi": ("सड़क", "नदी", "गगनचुंबी इमारतें", "लैंडिंग", "हवाई अड्डा"),
        "hr": ("Ulica", "Rijeka", "Neboderi", "Slijetanje", "Zračna luka"),
        "hu": ("Utca", "Folyó", "Felhőkarcolók", "Leszállás", "Repülőtér"),
        "id": ("Jalan", "Sungai", "Gedung pencakar langit", "Pendaratan", "Bandara"),
        "it": ("Strada", "Fiume", "Grattacieli", "Atterraggio", "Aeroporto"),
        "ja": ("通り", "川", "高層ビル", "着陸", "空港"),
        "kk": ("Көше", "Өзен", "Зәулім ғимараттар", "Қону", "Әуежай"),
        "kn": ("ರಸ್ತೆ", "ನದಿ", "ಗಗನಚುಂಬಿ ಕಟ್ಟಡಗಳು", "ಇಳಿಯುವಿಕೆ", "ವಿಮಾನ ನಿಲ್ದಾಣ"),
        "ko": ("거리", "강", "고층 빌딩", "착륙", "공항"),
        "lt": ("Gatvė", "Upė", "Dangoraižiai", "Nusileidimas", "Oro uostas"),
        "lv": ("Iela", "Upe", "Debesskrāpji", "Nolaišanās", "Lidosta"),
        "ml": ("തെരുവ്", "നദി", "അംബരചുംബികൾ", "ലാൻഡിംഗ്", "വിമാനത്താവളം"),
        "mr": ("रस्ता", "नदी", "गगनचुंबी इमारती", "लँडिंग", "विमानतळ"),
        "ms": ("Jalan", "Sungai", "Pencakar langit", "Pendaratan", "Lapangan terbang"),
        "nb": ("Gate", "Elv", "Skyskrapere", "Landing", "Flyplass"),
        "nl": ("Straat", "Rivier", "Wolkenkrabbers", "Landing", "Luchthaven"),
        "or": ("ରାସ୍ତା", "ନଦୀ", "ଗଗନଚୁମ୍ବୀ ଅଟ୍ଟାଳିକା", "ଅବତରଣ", "ବିମାନବନ୍ଦର"),
        "pa": ("ਗਲੀ", "ਨਦੀ", "ਗਗਨਚੁੰਬੀ ਇਮਾਰਤਾਂ", "ਲੈਂਡਿੰਗ", "ਹਵਾਈ ਅੱਡਾ"),
        "pl": ("Ulica", "Rzeka", "Wieżowce", "Lądowanie", "Lotnisko"),
        "pt": ("Rua", "Rio", "Arranha-céus", "Pouso", "Aeroporto"),
        "ro": ("Stradă", "Râu", "Zgârie-nori", "Aterizare", "Aeroport"),
        "ru": ("Улица", "Река", "Небоскрёбы", "Посадка", "Аэропорт"),
        "sk": ("Ulica", "Rieka", "Mrakodrapy", "Pristátie", "Letisko"),
        "sl": ("Ulica", "Reka", "Nebotičniki", "Pristanek", "Letališče"),
        "sr": ("Улица", "Река", "Небодери", "Слетање", "Аеродром"),
        "sv": ("Gata", "Flod", "Skyskrapor", "Landning", "Flygplats"),
        "ta": ("தெரு", "நதி", "வானளாவிகள்", "தரையிறக்கம்", "விமான நிலையம்"),
        "te": ("వీధి", "నది", "ఆకాశహర్మ్యాలు", "ల్యాండింగ్", "విమానాశ్రయం"),
        "th": ("ถนน", "แม่น้ำ", "ตึกระฟ้า", "การลงจอด", "สนามบิน"),
        "tr": ("Sokak", "Nehir", "Gökdelenler", "İniş", "Havalimanı"),
        "uk": ("Вулиця", "Річка", "Хмарочоси", "Посадка", "Аеропорт"),
        "ur": ("گلی", "دریا", "فلک بوس عمارتیں", "لینڈنگ", "ہوائی اڈہ"),
        "vi": ("Đường phố", "Dòng sông", "Nhà chọc trời", "Hạ cánh", "Sân bay"),
        "zh-Hans": ("街道", "河流", "摩天大楼", "着陆", "机场"),
        "zh-Hant": ("街道", "河流", "摩天大樓", "降落", "機場"),
    ]

    /// The best match for the user's languages (Chinese script by region, Norwegian → Bokmål).
    private static func lookup<T>(_ t: [String: T]) -> T {
        for id in Locale.preferredLanguages {
            let locale = Locale(identifier: id)
            let language = locale.language.languageCode?.identifier ?? id
            if language == "zh" {
                let script = locale.language.script?.identifier
                let region = locale.region?.identifier
                let traditional = script == "Hant" || (script == nil && ["TW", "HK", "MO"].contains(region ?? ""))
                if let e = t[traditional ? "zh-Hant" : "zh-Hans"] { return e }
            }
            if language == "no" || language == "nn", let e = t["nb"] { return e }
            if let e = t[language] { return e }
        }
        return t["en"]!
    }

    static var street: String { lookup(sceneNames).0 }
    static var river: String { lookup(sceneNames).1 }
    static var towers: String { lookup(sceneNames).2 }
    static var landing: String { lookup(sceneNames).3 }
    static var airport: String { lookup(sceneNames).4 }

    static var showClock: String { entry.0 }
    static var done: String { entry.1 }
    static var scene: String { entry.2 }
    static var heavyRain: String { entry.3 }
}

/// Diagnostics: `log stream --predicate 'subsystem == "com.mariuszostrowski.Rain"' --level debug`
let rainLog = Logger(subsystem: "com.mariuszostrowski.Rain", category: "options")

// MARK: - Options sheet

final class RainOptionsSheet: NSObject {

    let window: NSWindow
    private let toggle = NSSwitch()
    private let heavyToggle = NSSwitch()
    private let scenes = NSPopUpButton(frame: .zero, pullsDown: false)
    var onClockChange: (Bool) -> Void = { _ in }
    var onSceneChange: (RainScene) -> Void = { _ in }
    var onHeavyRainChange: (Bool) -> Void = { _ in }

    /// A new sheet is made for every request (see `RainView.configureSheet`); the window is
    /// never released on close, so the host can't end up holding a dead one.
    override init() {
        window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 340, height: 160),
                          styleMask: [.titled], backing: .buffered, defer: false)
        window.isReleasedWhenClosed = false
        super.init()

        scenes.addItems(withTitles: RainScene.allCases.map(\.title))
        scenes.selectItem(at: RainScene.allCases.firstIndex(of: RainOptions.scene) ?? 0)
        scenes.target = self
        scenes.action = #selector(sceneChosen(_:))

        toggle.state = RainOptions.showClock ? .on : .off
        toggle.target = self
        toggle.action = #selector(toggled(_:))

        func row(_ title: String, _ control: NSView) -> NSStackView {
            let label = NSTextField(labelWithString: title)
            label.setContentHuggingPriority(.defaultHigh, for: .horizontal)
            let r = NSStackView(views: [label, NSView(), control])
            r.orientation = .horizontal
            r.distribution = .fill
            r.alignment = .centerY
            return r
        }
        let sceneRow = row(RainStrings.scene, scenes)
        let clockRow = row(RainStrings.showClock, toggle)
        heavyToggle.state = RainOptions.heavyRain ? .on : .off
        heavyToggle.target = self
        heavyToggle.action = #selector(heavyToggled(_:))
        let heavyRow = row(RainStrings.heavyRain, heavyToggle)

        let done = NSButton(title: RainStrings.done, target: self, action: #selector(close(_:)))
        done.bezelStyle = .push
        done.keyEquivalent = "\r"
        let buttons = NSStackView(views: [NSView(), done])
        buttons.orientation = .horizontal

        // header: name and version, the project page, then a hairline above the options
        let version = Bundle(for: RainView.self).object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
        let title = NSTextField(labelWithString: version.isEmpty ? "Rain" : "Rain \(version)")
        title.font = .systemFont(ofSize: 20, weight: .semibold)

        let link = NSButton(title: "", target: self, action: #selector(openProjectPage(_:)))
        link.isBordered = false
        link.attributedTitle = NSAttributedString(string: Self.projectURL.host.map { $0 + Self.projectURL.path } ?? "", attributes: [
            .font: NSFont.systemFont(ofSize: 12),
            .foregroundColor: NSColor.linkColor,
        ])
        link.toolTip = Self.projectURL.absoluteString

        let separator = NSBox()
        separator.boxType = .separator

        let stack = NSStackView(views: [title, link, separator, sceneRow, heavyRow, clockRow, buttons])
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 20
        stack.setCustomSpacing(2, after: title)
        stack.setCustomSpacing(14, after: link)
        stack.setCustomSpacing(16, after: separator)
        stack.edgeInsets = NSEdgeInsets(top: 20, left: 20, bottom: 20, right: 20)
        stack.translatesAutoresizingMaskIntoConstraints = false
        for v in [separator, sceneRow, heavyRow, clockRow, buttons] {
            v.translatesAutoresizingMaskIntoConstraints = false
            v.widthAnchor.constraint(equalTo: stack.widthAnchor, constant: -40).isActive = true
        }

        let content = NSView()
        content.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: content.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: content.trailingAnchor),
            stack.topAnchor.constraint(equalTo: content.topAnchor),
            stack.bottomAnchor.constraint(equalTo: content.bottomAnchor),
            content.widthAnchor.constraint(greaterThanOrEqualToConstant: 340),
        ])
        window.contentView = content
        content.layoutSubtreeIfNeeded()
        let size = content.fittingSize
        window.setContentSize(NSSize(width: max(size.width, 340), height: max(size.height, 150)))
    }

    private static let projectURL = URL(string: "https://github.com/mariuszostrowski/rain")!

    @objc private func openProjectPage(_ sender: Any?) {
        NSWorkspace.shared.open(Self.projectURL)
    }

    /// Shows the stored settings (they may have changed since the sheet was last open).
    func refresh() {
        toggle.state = RainOptions.showClock ? .on : .off
        heavyToggle.state = RainOptions.heavyRain ? .on : .off
        scenes.selectItem(at: RainScene.allCases.firstIndex(of: RainOptions.scene) ?? 0)
    }

    @objc private func heavyToggled(_ sender: NSSwitch) {
        let on = sender.state == .on
        RainOptions.heavyRain = on
        onHeavyRainChange(on)
    }

    @objc private func toggled(_ sender: NSSwitch) {
        let on = sender.state == .on
        RainOptions.showClock = on
        onClockChange(on)
    }

    @objc private func sceneChosen(_ sender: NSPopUpButton) {
        let i = max(0, sender.indexOfSelectedItem)
        let scene = RainScene.allCases[min(i, RainScene.allCases.count - 1)]
        RainOptions.scene = scene
        onSceneChange(scene)
    }

    @objc private func close(_ sender: Any?) {
        dismiss()
    }

    /// Ends the sheet however it was presented, and takes it off screen.
    ///
    /// In the screen saver host the sheet is often not attached to any window we can see
    /// (`sheetParent` is nil): it was begun as an application-modal sheet. Taking it off
    /// screen without ending it leaves System Settings believing it is still open, and the
    /// Options button then does nothing until System Settings is restarted.
    func dismiss() {
        if let parent = window.sheetParent {
            parent.endSheet(window)
        } else if let parent = NSApp.windows.first(where: { $0.attachedSheet === window }) {
            parent.endSheet(window)
        } else if window.isSheet || window.isVisible {
            // the legacy application-modal sheet; called by selector to keep the deprecated API out of sight
            NSApp.perform(NSSelectorFromString("endSheet:"), with: window)
        }
        window.orderOut(nil)
        rainLog.debug("options sheet dismissed")
    }
}

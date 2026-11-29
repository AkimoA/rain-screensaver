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

enum RainOptions {
    private static let showClockKey = "ShowClock"
    private static let sceneKey = "Scene"

    private static var defaults: ScreenSaverDefaults? {
        let id = Bundle(for: RainView.self).bundleIdentifier ?? "Rain"
        let d = ScreenSaverDefaults(forModuleWithName: id)
        d?.register(defaults: [showClockKey: false, sceneKey: RainScene.street.rawValue])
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
    /// [language: (show clock, done, scene)] — every language macOS can be set to.
    private static let table: [String: (String, String, String)] = [
        "en": ("Show clock", "Done", "Scene"),
        "ar": ("إظهار الساعة", "تم", "المشهد"),
        "bg": ("Показвай часовник", "Готово", "Сцена"),
        "bn": ("ঘড়ি দেখান", "সম্পন্ন", "দৃশ্য"),
        "ca": ("Mostra el rellotge", "Fet", "Escena"),
        "cs": ("Zobrazovat hodiny", "Hotovo", "Scéna"),
        "da": ("Vis ur", "Færdig", "Scene"),
        "de": ("Uhr anzeigen", "Fertig", "Szene"),
        "el": ("Εμφάνιση ρολογιού", "Τέλος", "Σκηνή"),
        "es": ("Mostrar reloj", "OK", "Escena"),
        "et": ("Kuva kell", "Valmis", "Stseen"),
        "fi": ("Näytä kello", "Valmis", "Näkymä"),
        "fr": ("Afficher l’horloge", "OK", "Scène"),
        "gu": ("ઘડિયાળ બતાવો", "થઈ ગયું", "દૃશ્ય"),
        "he": ("הצגת שעון", "סיום", "סצנה"),
        "hi": ("घड़ी दिखाएँ", "पूर्ण", "दृश्य"),
        "hr": ("Prikaži sat", "Gotovo", "Scena"),
        "hu": ("Óra megjelenítése", "Kész", "Jelenet"),
        "id": ("Tampilkan jam", "Selesai", "Adegan"),
        "it": ("Mostra orologio", "Fine", "Scena"),
        "ja": ("時計を表示", "完了", "シーン"),
        "kk": ("Сағатты көрсету", "Дайын", "Көрініс"),
        "kn": ("ಗಡಿಯಾರ ತೋರಿಸಿ", "ಮುಗಿದಿದೆ", "ದೃಶ್ಯ"),
        "ko": ("시계 표시", "완료", "장면"),
        "lt": ("Rodyti laikrodį", "Atlikta", "Scena"),
        "lv": ("Rādīt pulksteni", "Gatavs", "Aina"),
        "ml": ("ക്ലോക്ക് കാണിക്കുക", "പൂർത്തിയായി", "ദൃശ്യം"),
        "mr": ("घड्याळ दाखवा", "पूर्ण झाले", "दृश्य"),
        "ms": ("Tunjukkan jam", "Selesai", "Adegan"),
        "nb": ("Vis klokke", "Ferdig", "Scene"),
        "nl": ("Toon klok", "Gereed", "Scène"),
        "or": ("ଘଣ୍ଟା ଦେଖାନ୍ତୁ", "ହୋଇଗଲା", "ଦୃଶ୍ୟ"),
        "pa": ("ਘੜੀ ਦਿਖਾਓ", "ਹੋ ਗਿਆ", "ਦ੍ਰਿਸ਼"),
        "pl": ("Wyświetlaj zegar", "Gotowe", "Scena"),
        "pt": ("Mostrar relógio", "OK", "Cena"),
        "ro": ("Afișează ceasul", "Gata", "Scenă"),
        "ru": ("Показывать часы", "Готово", "Сцена"),
        "sk": ("Zobrazovať hodiny", "Hotovo", "Scéna"),
        "sl": ("Prikaži uro", "Končano", "Prizor"),
        "sr": ("Прикажи сат", "Готово", "Сцена"),
        "sv": ("Visa klocka", "Klar", "Scen"),
        "ta": ("கடிகாரத்தைக் காட்டு", "முடிந்தது", "காட்சி"),
        "te": ("గడియారం చూపించు", "పూర్తయింది", "దృశ్యం"),
        "th": ("แสดงนาฬิกา", "เสร็จสิ้น", "ฉาก"),
        "tr": ("Saati göster", "Bitti", "Sahne"),
        "uk": ("Показувати годинник", "Готово", "Сцена"),
        "ur": ("گھڑی دکھائیں", "ہو گیا", "منظر"),
        "vi": ("Hiển thị đồng hồ", "Xong", "Cảnh"),
        "zh-Hans": ("显示时钟", "完成", "场景"),
        "zh-Hant": ("顯示時鐘", "完成", "場景"),
    ]

    private static var entry: (String, String, String) {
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

    static var showClock: String { entry.0 }
    static var done: String { entry.1 }
    static var scene: String { entry.2 }
}

// MARK: - Options sheet

final class RainOptionsSheet: NSObject {

    let window: NSWindow
    private let toggle = NSSwitch()
    private let scenes = NSPopUpButton(frame: .zero, pullsDown: false)
    var onClockChange: (Bool) -> Void = { _ in }
    var onSceneChange: (RainScene) -> Void = { _ in }

    /// One sheet per process, reused every time System Settings asks for it:
    /// the screen saver host does not cope with a fresh window on each request.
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

        let stack = NSStackView(views: [title, link, separator, sceneRow, clockRow, buttons])
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 20
        stack.setCustomSpacing(2, after: title)
        stack.setCustomSpacing(14, after: link)
        stack.setCustomSpacing(16, after: separator)
        stack.edgeInsets = NSEdgeInsets(top: 20, left: 20, bottom: 20, right: 20)
        stack.translatesAutoresizingMaskIntoConstraints = false
        for v in [separator, sceneRow, clockRow, buttons] {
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
        scenes.selectItem(at: RainScene.allCases.firstIndex(of: RainOptions.scene) ?? 0)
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
        if let parent = window.sheetParent {
            parent.endSheet(window)
        } else {
            window.orderOut(nil)
        }
    }
}

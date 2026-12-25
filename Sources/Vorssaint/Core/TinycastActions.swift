// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

/// Tinycast's URL paths double as stable Command Bar identifiers across app variants.
enum TinycastAction: String, CaseIterable {
    case search = "search"
    case files = "command/search-files"
    case clipboard = "command/clipboard-history"
    case emoji = "command/search-emoji"
    case snippets = "command/search-snippets"
    case menus = "command/search-menu-items"
    case windows = "command/switch-windows"
    case quicklinks = "command/search-quicklinks"
    case notes = "command/show-notes"
    case searchNotes = "command/search-notes"
    case createNote = "command/create-note"
    case calendar = "command/my-schedule"
    case quickAI = "command/ai-chat"
    case chat = "command/ai-chat-window"
    case dictionary = "command/define"
    case calculatorHistory = "command/calculator-history"
    case rooms = "command/switch-room"
    case importRaycast = "command/import-from-raycast"
    case appleShortcuts = "settings/apple-shortcuts"
    case permissions = "settings/permissions"
    case settings = "settings/general"

    static let rowPrefix = "action.tinycast."
    var rowID: String { Self.rowPrefix + rawValue }

    var symbolName: String {
        switch self {
        case .search: return "magnifyingglass"
        case .files: return "doc.text.magnifyingglass"
        case .clipboard: return "doc.on.clipboard"
        case .emoji: return "face.smiling"
        case .snippets: return "text.append"
        case .menus: return "menubar.rectangle"
        case .windows: return "macwindow.on.rectangle"
        case .quicklinks: return "link"
        case .notes: return "note.text"
        case .searchNotes: return "text.magnifyingglass"
        case .createNote: return "square.and.pencil"
        case .calendar: return "calendar"
        case .quickAI: return "sparkles"
        case .chat: return "bubble.left.and.text.bubble.right"
        case .dictionary: return "book.fill"
        case .calculatorHistory: return "plus.forwardslash.minus"
        case .rooms: return "rectangle.3.group"
        case .importRaycast: return "arrow.down.doc"
        case .appleShortcuts: return "square.2.layers.3d.top.filled"
        case .permissions: return "hand.raised"
        case .settings: return "gearshape"
        }
    }

    func title(_ language: AppLanguage) -> String {
        switch self {
        case .search: return Strings.localized(language).actionSearch
        case .files: return FeatureStrings.commandBar(language).filesTitle
        case .clipboard: return FeatureStrings.commandBar(language).sourceClipboard
        case .emoji: return FeatureStrings.commandBar(language).sourceEmoji
        case .snippets: return FeatureStrings.commandBar(language).sourceSnippets
        case .menus: return FeatureStrings.commandBar(language).sourceMenus
        case .windows: return FeatureStrings.commandBar(language).sourceWindows
        case .quicklinks: return TinycastStrings(language).quicklinks
        case .notes: return TinycastStrings(language).notes
        case .searchNotes: return TinycastStrings(language).searchNotes
        case .createNote: return TinycastStrings(language).createNote
        case .calendar: return FeatureStrings.notchCalendar(language).title
        case .quickAI: return TinycastStrings(language).quickAI
        case .chat: return TinycastStrings(language).chat
        case .dictionary: return TinycastStrings(language).dictionary
        case .calculatorHistory: return TinycastStrings(language).calculatorHistory
        case .rooms: return TinycastStrings(language).rooms
        case .importRaycast: return TinycastStrings(language).importRaycast
        case .appleShortcuts: return TinycastStrings(language).appleShortcuts
        case .permissions: return FeatureStrings.hub(language).tabPermissions
        case .settings: return Strings.localized(language).panelSettings
        }
    }
}

struct TinycastStrings {
    let toggle: String
    let unavailable: String
    let hint: String
    let failed: String

    fileprivate let quicklinks: String
    fileprivate let notes: String
    fileprivate let searchNotes: String
    fileprivate let createNote: String
    fileprivate let quickAI: String
    fileprivate let chat: String
    fileprivate let dictionary: String
    fileprivate let calculatorHistory: String
    fileprivate let rooms: String
    fileprivate let importRaycast: String
    fileprivate let appleShortcuts: String

    init(_ language: AppLanguage) {
        switch language {
        case .enUS:
            toggle = "Show Tinycast commands"
            unavailable = "Use a version of Vorssaint with Tinycast built in or install Tinycast Sonoma."
            hint = "Search for Tinycast in the Command Bar. It opens on demand and has its own settings and permissions."
            failed = "Couldn’t open Tinycast."
            quicklinks = "Search quicklinks"
            notes = "Notes"
            searchNotes = "Search notes"
            createNote = "New note"
            quickAI = "Quick AI"
            chat = "AI Chat"
            dictionary = "Look up a word"
            calculatorHistory = "Calculator history"
            rooms = "Switch window groups"
            importRaycast = "Import from Raycast"
            appleShortcuts = "Apple Shortcuts"
        case .nl:
            toggle = "Toon Tinycast-opdrachten"
            unavailable = "Gebruik een versie van Vorssaint met ingebouwde Tinycast of installeer Tinycast Sonoma."
            hint = "Zoek naar Tinycast in de opdrachtenbalk. Tinycast start op verzoek en heeft eigen instellingen en toegangsrechten."
            failed = "Kan Tinycast niet openen."
            quicklinks = "Snelkoppelingen zoeken"
            notes = "Notities"
            searchNotes = "Notities zoeken"
            createNote = "Nieuwe notitie"
            quickAI = "Snelle AI"
            chat = "AI-chat"
            dictionary = "Woord opzoeken"
            calculatorHistory = "Rekengeschiedenis"
            rooms = "Van venstergroep wisselen"
            importRaycast = "Importeren uit Raycast"
            appleShortcuts = "Opdrachten van Apple"
        case .ptBR:
            toggle = "Mostrar comandos do Tinycast"
            unavailable = "Use uma versão do Vorssaint com o Tinycast integrado ou instale o Tinycast Sonoma."
            hint = "Busque Tinycast na barra de comando. Ele abre sob demanda e tem ajustes e permissões próprios."
            failed = "Não foi possível abrir o Tinycast."
            quicklinks = "Buscar links rápidos"
            notes = "Notas"
            searchNotes = "Buscar notas"
            createNote = "Nova nota"
            quickAI = "IA rápida"
            chat = "Chat com IA"
            dictionary = "Consultar uma palavra"
            calculatorHistory = "Histórico da calculadora"
            rooms = "Alternar entre grupos de janelas"
            importRaycast = "Importar do Raycast"
            appleShortcuts = "Atalhos da Apple"
        case .tr:
            toggle = "Tinycast komutlarını göster"
            unavailable = "Tinycast içeren bir Vorssaint sürümü kullanın veya Tinycast Sonoma’yı yükleyin."
            hint = "Komut çubuğunda Tinycast’i arayın. Tinycast gerektiğinde açılır ve kendi ayarları ile izinlerini kullanır."
            failed = "Tinycast açılamadı."
            quicklinks = "Hızlı bağlantılarda ara"
            notes = "Notlar"
            searchNotes = "Notlarda ara"
            createNote = "Yeni not"
            quickAI = "Hızlı yapay zekâ"
            chat = "Yapay zekâ sohbeti"
            dictionary = "Sözlükte sözcük ara"
            calculatorHistory = "Hesap makinesi geçmişi"
            rooms = "Pencere grupları arasında geçiş yap"
            importRaycast = "Raycast’ten içe aktar"
            appleShortcuts = "Apple Kestirmeleri"
        case .ru:
            toggle = "Показывать команды Tinycast"
            unavailable = "Используйте версию Vorssaint со встроенным Tinycast или установите Tinycast Sonoma."
            hint = "Найдите Tinycast на командной панели. Он запускается по запросу и использует собственные настройки и разрешения."
            failed = "Не удалось открыть Tinycast."
            quicklinks = "Поиск быстрых ссылок"
            notes = "Заметки"
            searchNotes = "Поиск заметок"
            createNote = "Новая заметка"
            quickAI = "Быстрый ИИ"
            chat = "Чат с ИИ"
            dictionary = "Найти слово в словаре"
            calculatorHistory = "История вычислений"
            rooms = "Сменить группу окон"
            importRaycast = "Импорт из Raycast"
            appleShortcuts = "Быстрые команды Apple"
        case .es:
            toggle = "Mostrar comandos de Tinycast"
            unavailable = "Usa una versión de Vorssaint con Tinycast integrado o instala Tinycast Sonoma."
            hint = "Busca Tinycast en la barra de comandos. Se abre cuando lo necesitas y tiene sus propios ajustes y permisos."
            failed = "No se pudo abrir Tinycast."
            quicklinks = "Buscar enlaces rápidos"
            notes = "Notas"
            searchNotes = "Buscar notas"
            createNote = "Nueva nota"
            quickAI = "IA rápida"
            chat = "Chat con IA"
            dictionary = "Consultar una palabra"
            calculatorHistory = "Historial de la calculadora"
            rooms = "Cambiar de grupo de ventanas"
            importRaycast = "Importar de Raycast"
            appleShortcuts = "Atajos de Apple"
        case .ca:
            toggle = "Mostra les ordres del Tinycast"
            unavailable = "Fes servir una versió del Vorssaint amb el Tinycast integrat o instal·la el Tinycast Sonoma."
            hint = "Cerca el Tinycast a la barra d’ordres. S’obre quan el necessites i té configuració i permisos propis."
            failed = "No s’ha pogut obrir el Tinycast."
            quicklinks = "Cerca enllaços ràpids"
            notes = "Notes"
            searchNotes = "Cerca notes"
            createNote = "Nota nova"
            quickAI = "IA ràpida"
            chat = "Xat amb IA"
            dictionary = "Consulta una paraula"
            calculatorHistory = "Historial de la calculadora"
            rooms = "Canvia de grup de finestres"
            importRaycast = "Importa del Raycast"
            appleShortcuts = "Dreceres d’Apple"
        case .sk:
            toggle = "Zobraziť príkazy Tinycastu"
            unavailable = "Použite verziu Vorssaintu so zabudovaným Tinycastom alebo nainštalujte Tinycast Sonoma."
            hint = "Vyhľadajte Tinycast na príkazovej lište. Spustí sa na požiadanie a má vlastné nastavenia a povolenia."
            failed = "Tinycast sa nepodarilo otvoriť."
            quicklinks = "Vyhľadať rýchle odkazy"
            notes = "Poznámky"
            searchNotes = "Vyhľadať poznámky"
            createNote = "Nová poznámka"
            quickAI = "Rýchla AI"
            chat = "Chat s AI"
            dictionary = "Vyhľadať slovo v slovníku"
            calculatorHistory = "História kalkulačky"
            rooms = "Prepnúť skupinu okien"
            importRaycast = "Importovať z Raycastu"
            appleShortcuts = "Skratky Apple"
        case .cs:
            toggle = "Zobrazit příkazy Tinycastu"
            unavailable = "Použijte verzi Vorssaintu se zabudovaným Tinycastem nebo nainstalujte Tinycast Sonoma."
            hint = "Vyhledejte Tinycast na příkazové liště. Spouští se na vyžádání a má vlastní nastavení a oprávnění."
            failed = "Tinycast se nepodařilo otevřít."
            quicklinks = "Vyhledat rychlé odkazy"
            notes = "Poznámky"
            searchNotes = "Vyhledat poznámky"
            createNote = "Nová poznámka"
            quickAI = "Rychlá AI"
            chat = "Chat s AI"
            dictionary = "Vyhledat slovo ve slovníku"
            calculatorHistory = "Historie kalkulačky"
            rooms = "Přepnout skupinu oken"
            importRaycast = "Importovat z Raycastu"
            appleShortcuts = "Zkratky Apple"
        case .de:
            toggle = "Tinycast-Befehle anzeigen"
            unavailable = "Verwende eine Version von Vorssaint mit integriertem Tinycast oder installiere Tinycast Sonoma."
            hint = "Suche in der Befehlsleiste nach Tinycast. Es startet bei Bedarf und hat eigene Einstellungen und Berechtigungen."
            failed = "Tinycast konnte nicht geöffnet werden."
            quicklinks = "Schnelllinks durchsuchen"
            notes = "Notizen"
            searchNotes = "Notizen durchsuchen"
            createNote = "Neue Notiz"
            quickAI = "Schnelle KI"
            chat = "KI-Chat"
            dictionary = "Wort nachschlagen"
            calculatorHistory = "Rechenverlauf"
            rooms = "Fenstergruppe wechseln"
            importRaycast = "Aus Raycast importieren"
            appleShortcuts = "Apple-Kurzbefehle"
        case .fr:
            toggle = "Afficher les commandes de Tinycast"
            unavailable = "Utilisez une version de Vorssaint intégrant Tinycast ou installez Tinycast Sonoma."
            hint = "Recherchez Tinycast dans la barre de commande. Il se lance à la demande et possède ses propres réglages et autorisations."
            failed = "Impossible d’ouvrir Tinycast."
            quicklinks = "Rechercher des liens rapides"
            notes = "Notes"
            searchNotes = "Rechercher des notes"
            createNote = "Nouvelle note"
            quickAI = "IA rapide"
            chat = "Discussion avec l’IA"
            dictionary = "Chercher un mot dans le dictionnaire"
            calculatorHistory = "Historique de la calculatrice"
            rooms = "Changer de groupe de fenêtres"
            importRaycast = "Importer depuis Raycast"
            appleShortcuts = "Raccourcis Apple"
        case .it:
            toggle = "Mostra i comandi di Tinycast"
            unavailable = "Usa una versione di Vorssaint con Tinycast integrato o installa Tinycast Sonoma."
            hint = "Cerca Tinycast nella barra dei comandi. Si avvia su richiesta e ha impostazioni e permessi propri."
            failed = "Impossibile aprire Tinycast."
            quicklinks = "Cerca link rapidi"
            notes = "Note"
            searchNotes = "Cerca note"
            createNote = "Nuova nota"
            quickAI = "IA rapida"
            chat = "Chat con IA"
            dictionary = "Cerca una parola nel dizionario"
            calculatorHistory = "Cronologia della calcolatrice"
            rooms = "Cambia gruppo di finestre"
            importRaycast = "Importa da Raycast"
            appleShortcuts = "Comandi Rapidi di Apple"
        case .ja:
            toggle = "Tinycast のコマンドを表示"
            unavailable = "Tinycast 内蔵版の Vorssaint を使うか、Tinycast Sonoma をインストールしてください。"
            hint = "コマンドバーで Tinycast を検索してください。必要なときに起動し、独自の設定とアクセス権を使います。"
            failed = "Tinycast を開けませんでした。"
            quicklinks = "クイックリンクを検索"
            notes = "メモ"
            searchNotes = "メモを検索"
            createNote = "新規メモ"
            quickAI = "クイック AI"
            chat = "AI チャット"
            dictionary = "辞書で単語を調べる"
            calculatorHistory = "計算履歴"
            rooms = "ウインドウグループを切り替え"
            importRaycast = "Raycast から読み込む"
            appleShortcuts = "Apple のショートカット"
        case .ko:
            toggle = "Tinycast 명령 표시"
            unavailable = "Tinycast가 내장된 Vorssaint 버전을 사용하거나 Tinycast Sonoma를 설치하세요."
            hint = "명령 막대에서 Tinycast를 검색하세요. 필요할 때 실행되며 자체 설정과 권한을 사용합니다."
            failed = "Tinycast를 열 수 없습니다."
            quicklinks = "빠른 링크 검색"
            notes = "메모"
            searchNotes = "메모 검색"
            createNote = "새 메모"
            quickAI = "빠른 AI"
            chat = "AI 채팅"
            dictionary = "사전에서 단어 찾기"
            calculatorHistory = "계산 기록"
            rooms = "윈도우 그룹 전환"
            importRaycast = "Raycast에서 가져오기"
            appleShortcuts = "Apple 단축어"
        case .uk:
            toggle = "Показувати команди Tinycast"
            unavailable = "Скористайтеся версією Vorssaint із вбудованим Tinycast або встановіть Tinycast Sonoma."
            hint = "Знайдіть Tinycast на панелі команд. Він запускається за потреби й має власні параметри та дозволи."
            failed = "Не вдалося відкрити Tinycast."
            quicklinks = "Пошук швидких посилань"
            notes = "Нотатки"
            searchNotes = "Пошук нотаток"
            createNote = "Нова нотатка"
            quickAI = "Швидкий ШІ"
            chat = "Чат із ШІ"
            dictionary = "Знайти слово у словнику"
            calculatorHistory = "Історія обчислень"
            rooms = "Змінити групу вікон"
            importRaycast = "Імпортувати з Raycast"
            appleShortcuts = "Швидкі команди Apple"
        case .zhHans:
            toggle = "显示 Tinycast 命令"
            unavailable = "请使用内置 Tinycast 的 Vorssaint 版本，或安装 Tinycast Sonoma。"
            hint = "在命令栏中搜索 Tinycast。它会按需启动，设置和权限由 Tinycast 单独管理。"
            failed = "无法打开 Tinycast。"
            quicklinks = "搜索快捷链接"
            notes = "笔记"
            searchNotes = "搜索笔记"
            createNote = "新建笔记"
            quickAI = "快捷 AI"
            chat = "AI 聊天"
            dictionary = "查词典"
            calculatorHistory = "计算历史"
            rooms = "切换窗口组"
            importRaycast = "从 Raycast 导入"
            appleShortcuts = "Apple 快捷指令"
        case .zhTW:
            toggle = "顯示 Tinycast 指令"
            unavailable = "請使用內建 Tinycast 的 Vorssaint 版本，或安裝 Tinycast Sonoma。"
            hint = "在指令列中搜尋 Tinycast。它會在需要時啟動，並使用自己的設定和權限。"
            failed = "無法打開 Tinycast。"
            quicklinks = "搜尋快速連結"
            notes = "筆記"
            searchNotes = "搜尋筆記"
            createNote = "新增筆記"
            quickAI = "快速 AI"
            chat = "AI 聊天"
            dictionary = "查詢辭典"
            calculatorHistory = "計算記錄"
            rooms = "切換視窗群組"
            importRaycast = "從 Raycast 匯入"
            appleShortcuts = "Apple 捷徑"
        case .zhHK:
            toggle = "顯示 Tinycast 指令"
            unavailable = "請使用內置 Tinycast 的 Vorssaint 版本，或安裝 Tinycast Sonoma。"
            hint = "在指令列搜尋 Tinycast。它會在需要時啟動，並使用自己的設定和權限。"
            failed = "無法打開 Tinycast。"
            quicklinks = "搜尋快速連結"
            notes = "筆記"
            searchNotes = "搜尋筆記"
            createNote = "新增筆記"
            quickAI = "快速 AI"
            chat = "AI 聊天"
            dictionary = "查字典"
            calculatorHistory = "計算記錄"
            rooms = "切換視窗群組"
            importRaycast = "從 Raycast 輸入"
            appleShortcuts = "Apple 捷徑"
        }
    }
}

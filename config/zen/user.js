// Stili personalizzati e layout minimale
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
user_pref("zen.theme.content-element-separation", 0);
user_pref("zen.view.compact.enable-at-startup", true);
user_pref("zen.view.experimental-no-window-controls", true);
user_pref("zen.view.show-clear-tabs-button", false);
user_pref("zen.view.show-newtab-button-top", false);
user_pref("zen.glance.activation-modifiers", "alt");
user_pref("zen.developer-mode.unlocked", true);
user_pref("zen.developer-mode.show-callout", false);
user_pref("zen.welcome-screen.seen", true);

// Pulizia pulsanti e comportamento
user_pref("zen.urlbar.single-toolbar-show-copy-url", false);
user_pref("browser.translations.enable", false);
user_pref("zen.library.enabled", false);
user_pref("browser.download.autohideButton", false);

// Layout dichiarativo barra laterale e toolbar
user_pref("browser.uiCustomization.state", "{\"placements\":{\"widget-overflow-fixed-list\":[],\"unified-extensions-area\":[],\"nav-bar\":[\"back-button\",\"forward-button\",\"stop-reload-button\",\"customizableui-special-spring1\",\"vertical-spacer\",\"urlbar-container\",\"customizableui-special-spring2\",\"unified-extensions-button\"],\"toolbar-menubar\":[\"menubar-items\"],\"TabsToolbar\":[\"tabbrowser-tabs\",\"ai-window-toggle\",\"smartwindow-group-tabs-button\",\"zen-media-controls-toolbar\"],\"vertical-tabs\":[],\"PersonalToolbar\":[\"import-button\",\"personal-bookmarks\"],\"zen-sidebar-top-buttons\":[\"zen-toggle-compact-mode\"],\"zen-sidebar-foot-buttons\":[\"downloads-button\",\"zen-workspaces-button\",\"zen-create-new-button\"]},\"seen\":[\"ai-window-toggle\",\"smartwindow-group-tabs-button\",\"developer-button\",\"screenshot-button\"],\"dirtyAreaCache\":[\"nav-bar\",\"vertical-tabs\",\"zen-sidebar-foot-buttons\",\"TabsToolbar\",\"PersonalToolbar\",\"toolbar-menubar\",\"zen-sidebar-top-buttons\"],\"currentVersion\":28,\"newElementCount\":2}");

// Disabilita suggerimenti nella barra URL / nuova scheda
user_pref("browser.search.suggest.enabled", false);
user_pref("browser.urlbar.suggest.searches", false);
user_pref("browser.urlbar.suggest.topsites", false);
user_pref("browser.urlbar.suggest.recentsearches", false);
user_pref("browser.urlbar.suggest.trending", false);
user_pref("browser.urlbar.suggest.quicksuggest.sponsored", false);
user_pref("browser.urlbar.suggest.quicksuggest.nonsponsored", false);
user_pref("browser.urlbar.suggest.quickactions", false);
user_pref("browser.urlbar.suggest.engines", false);
user_pref("browser.urlbar.suggest.history", false);
user_pref("browser.urlbar.suggest.bookmark", false);
user_pref("browser.urlbar.suggest.openpage", false);
user_pref("browser.urlbar.maxRichResults", 0);

// Firefox Sync (user.js resta l'unica fonte di verità per le preferenze)
user_pref("services.sync.engine.prefs", false);
user_pref("services.sync.engine.bookmarks", true);
user_pref("services.sync.engine.history", true);
user_pref("services.sync.engine.tabs", true);
user_pref("services.sync.engine.addons", true);
user_pref("services.sync.engine.passwords", false);
user_pref("services.sync.engine.creditcards", false);
user_pref("services.sync.engine.addresses", false);

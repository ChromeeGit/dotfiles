pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: theme

// Font e sizing

readonly property string font: "SpaceMono Nerd Font Propo"
readonly property string iconFont: "SpaceMono Nerd Font Propo"

readonly property int fontSizeSm: 11    // section labels, percentages
readonly property int fontSizeMd: 13    // menu items, device names
readonly property int fontSizeLg: 18    // clock
readonly property int fontSizeIcon: 20  // top bar icons

readonly property int buttonWidth: 28
readonly property int buttonHeight: 26
readonly property int buttonRadius: 6
readonly property int popupRadius: 10

//Stato dei popup

property string activePopup: ""

function togglePopup(name) {
    activePopup = (activePopup === name) ? "" : name;
}

function closePopups() {
    activePopup = "";
}

// FileView e update colori

FileView {
    id: colorFile
    path: "/home/matteo/dotfiles/config/quickshell/colors.json"
    blockLoading: true
    watchChanges: true
    onFileChanged: colorFile.reload()
}

readonly property var raw: (function() {
    try {
        var txt = colorFile.text();
        if (!txt || txt.trim().length === 0) return {};
            var result = {};
        var lines = txt.split("\n");
            for (var i = 0; i < lines.length; i++) {
            var line = lines[i].trim();
            if (line.startsWith("#") || line === "") continue;
                var parts = line.split("=");
                if (parts.length >= 2) {
                    var key = parts[0].trim();
                    var val = parts.slice(1).join("=").trim().replace(/^["']|["']$/g, "");
                    result[key] = val;
                }
            }
            return result;
        } catch (e) {
            console.log("Theme Parse Error: " + e);
            return {};
        }
})()

// Colori Main

readonly property color background: raw.background || "#1c0705"
readonly property color on_background: raw.on_background || "#fcdbd6"
readonly property color surface: raw.surface || "#240b07"
readonly property color on_surface: raw.on_surface || "#fcdbd6"
readonly property color surface_variant: raw.surface_variant || "#38130d"
readonly property color on_surface_variant: raw.on_surface_variant || "#e7bdb6"

// Primari e secondari

readonly property color primary: raw.primary || "#ffb4a7"
readonly property color on_primary: raw.on_primary || "#680300"
readonly property color primary_container: raw.primary_container || "#ff553e"
readonly property color on_primary_container: raw.on_primary_container || "#000000"
readonly property color secondary: raw.secondary || "#ffb4a7"
readonly property color on_secondary: raw.on_secondary || "#670501"
readonly property color secondary_container: raw.secondary_container || "#881f13"
readonly property color on_secondary_container: raw.on_secondary_container || "#ffd7d0"

// Terziari e surface container

readonly property color tertiary: raw.tertiary || "#a0c9ff"
readonly property color on_tertiary: raw.on_tertiary || "#00325a"
readonly property color tertiary_container: raw.tertiary_container || "#3794ed"
readonly property color on_tertiary_container: raw.on_tertiary_container || "#000000"
readonly property color surface_container_lowest: raw.surface_container_lowest || "#190a08"
readonly property color surface_container_low: raw.surface_container_low || "#291714"
readonly property color surface_container: raw.surface_container || "#592217"
readonly property color surface_container_high: raw.surface_container_high || "#382522"
readonly property color surface_container_highest: raw.surface_container_highest || "#44302c"

// Outline e utility

readonly property color outline: raw.outline || "#d56b5a"
readonly property color outline_variant: raw.outline_variant || "#5d3f3a"
readonly property color shadow: raw.shadow || "#000000"
readonly property color scrim: raw.scrim || "#000000"
readonly property color error: raw.error || "#ffb4ab"
readonly property color on_error: raw.on_error || "#690005"
readonly property color error_container: raw.error_container || "#93000a"
readonly property color on_error_container: raw.on_error_container || "#ffdad6"
readonly property color inverse_surface: raw.inverse_surface || "#fcdbd6"
readonly property color inverse_on_surface: raw.inverse_on_surface || "#402b28"
readonly property color inverse_primary: raw.inverse_primary || "#bf0a00"
}

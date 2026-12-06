import QtQuick
import app.chilpa.kit
import "native" as Native
Item {
    id: logic
    objectName: "nestSpineSources"
    property var backend: null
    property var album: null
    property string selectedImage: ""
    property string previewImage: ""
    property real cropX: 0
    property real cropWidth: 1
    property real cropY: 0
    property real cropHeight: 1
    property string notice: ""
    readonly property bool busy: archive.busy
    readonly property string error:backend ? backend.tr(archive.error):archive.error
    Native.SpineLibrary {
        id: archive
        onSaved: url => { if (logic.album) logic.backend.setSpine(logic.album,url); logic.notice = "Spine saved for this edition."; logic.selectedImage = "" }
    }
    // The host's own file dialog. QtQuick.Dialogs is not in every Chilpa build (the
    // Windows one leaves it out) and a missing import fails Nest's whole interface.
    readonly property var dialogs: typeof SystemDialogs !== "undefined" ? SystemDialogs : null
    readonly property bool canImport: dialogs !== null
    readonly property string asker: "app.chilpa.nest.spine." + Math.random().toString(36).slice(2)
    Connections { target: logic.dialogs; ignoreUnknownSignals: true; function onChosen(asker, path) { logic.chosen(asker, path) } }
    function chosen(from, path) { if (from !== asker) return; const url = archive.localFile(path); if (archive.previewLocal(url)) useImage(String(url), String(url), false) }
    function importImage() {
        if (!dialogs) return
        const tr = text => backend ? backend.tr(text) : text
        dialogs.pickFile(asker, tr("Choose a spine or back scan"),
            JSON.stringify([{name: tr("Images (*.png *.jpg *.jpeg *.webp)"), extensions: ["png", "jpg", "jpeg", "webp"]}]))
    }
    function useImage(url,preview,combined) { selectedImage = url; previewImage = preview; preset(combined ? "right" : "whole"); notice = "" }
    function preset(side) { cropX = side === "right" ? .935 : 0; cropWidth = side === "whole" ? 1 : .065; cropY = 0; cropHeight = 1 }
    function save() { if (album && selectedImage) archive.save(selectedImage,Qt.rect(cropX,cropY,cropWidth,cropHeight)) }
}

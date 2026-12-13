import QtQuick
import QtTest
import app.chilpa.kit
import "../qml"

TestCase {
    id: test
    name: "SpineSources"
    SpineSources { id: sources }
    SpineSources { id: other }
    function init() {
        SystemDialogs.reset()
        for (const logic of [sources, other]) { logic.selectedImage = ""; logic.previewImage = "" }
    }
    // The platform's own path to a file beside this test, as a system dialog gives it.
    function nativePath(name) {
        const path = decodeURIComponent(String(Qt.resolvedUrl(name)).replace(/^file:\/\//, ""))
        return Qt.platform.os === "windows" ? path.replace(/^\//, "").replace(/\//g, "\\") : path
    }
    function test_import_asks_the_host_dialog_for_images() {
        verify(sources.canImport)
        sources.importImage()
        compare(SystemDialogs.asks.length, 1)
        compare(SystemDialogs.asks[0].asker, sources.asker)
        compare(JSON.parse(SystemDialogs.asks[0].filters)[0].extensions.join(","), "png,jpg,jpeg,webp")
    }
    function test_a_chosen_system_path_becomes_the_selected_image() {
        const path = nativePath("fixture-spine.png")
        if (Qt.platform.os === "windows")
            verify(/^[A-Za-z]:\\/.test(path), path)
        SystemDialogs.chosen(sources.asker, path)
        verify(sources.selectedImage.startsWith("file:///"), sources.selectedImage)
        verify(sources.selectedImage.endsWith("/fixture-spine.png"), sources.selectedImage)
        compare(sources.previewImage, sources.selectedImage)
        compare(sources.error, "")
    }
    function test_an_answer_for_another_asker_is_ignored() {
        verify(sources.asker !== other.asker)
        SystemDialogs.chosen(other.asker, nativePath("fixture-spine.png"))
        compare(sources.selectedImage, "")
        verify(other.selectedImage !== "")
    }
}

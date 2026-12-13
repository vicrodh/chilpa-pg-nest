pragma Singleton
import QtQuick

// Stands in for the host's SystemDialogs: it records what was asked and the
// test answers through `chosen`, as the system dialog does.
QtObject {
    property var asks: []
    signal chosen(string asker, string path)
    function pickFile(asker, title, filters) { asks = asks.concat([{asker: asker, title: title, filters: filters}]) }
    function reset() { asks = [] }
}

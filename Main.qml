import QtQuick
import QtQuick.Shapes
import QtQuick.Window
import QtQml

Window {
    width: 640
    height: 480
    visible: true

    Rectangle {
        id: box
        anchors.fill: parent
        color: "lightblue"

        property int xOffset: 0

        property var points: [ Qt.point(0, height/2) ]

        Timer {
            interval: 50
            running: true
            repeat: true
            onTriggered: {
                var p = box.points.slice()

                // Lägg till ny punkt vid xOffset
                p.push(Qt.point(box.xOffset, Math.random() * box.height))

                // Öka xOffset varje frame
                box.xOffset += 3

                // Om grafen blivit bredare än containern → flytta allt åt vänster
                if (box.xOffset > parent.parent.width) {
                    for (var i = 0; i < p.length; i++) {
                        p[i].x -= 3
                    }
                    box.xOffset -= 3
                }

                // Begränsa antal punkter
                if (p.length > width / 3)
                    p.shift()

                box.points = p
            }

        }

        Shape {
            anchors.fill: parent
            antialiasing: true

            ShapePath {
                strokeColor: "red"
                strokeWidth: 3
                fillColor: "transparent"

                startX: 0
                startY: box.height / 2

                PathPolyline {
                    path: box.points

                }
            }
        }
    }
}
